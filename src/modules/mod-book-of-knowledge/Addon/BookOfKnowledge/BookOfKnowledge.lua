-- Book of Knowledge: the window of the mod-book-of-knowledge server module.
--
-- The addon sends ".bok ..." as a normal /say line (the server takes every line that starts with a dot, so nobody sees it).
-- The server answers with system messages that start with [BOK]; they are read here and hidden from the chat.
--   .bok sync           -> [BOK]1:STATE:strength:agility:stamina:intellect:spirit:armor (points)
--   .bok add <item id>  -> adds every scroll of that item in the bags
--   .bok all            -> adds every scroll and resistance item in the bags
--   .bok attune <1-5>   -> attunes an element
--   with every STATE    -> [BOK]1:ELEMENTS:attuned (0 none):fire:frost:nature:shadow:arcane
--   with every sync     -> [BOK]1:PAGES:element:item ID:item ID... one line per element, so new items need no new addon
--   with every STATE    -> [BOK]1:SPELLS:slots:next slot:given up:item ID,points,1 if empowered:... (several lines when long)
--   with every sync     -> [BOK]1:CLASS:class ID:Grimoire:Grimoires, then one [BOK]1:GRIMOIRE:item ID:spell ID:percent:name:text per Grimoire
--                          and [BOK]1:SPELLBOOK:item ID of the Grimoire:item ID per item that teaches a known spell; it counts as one
--   .bok empower <item ID>, .bok write <item ID>  -> casts, like attune
--   .bok release <item ID>, .bok give <item ID>   -> at once
--   .bok sync sets      -> sync, and before it [BOK]1:SET, PIECE and BONUS lines: all sets of the class. Asked once per session.
--   with every STATE    -> [BOK]1:SETS:set,bits of the slots in the book:...
--   .bok piece <item ID> -> a cast that destroys that set piece and writes it into the book
--   errors              -> [BOK]1:ERROR:text
--   add, all, attune, empower and write first get [BOK]1:CAST:seconds: a cast starts, the new STATE comes when it is finished
-- The client does not let addons send chat in combat, so the book can be read in combat but not changed.
-- Written so far: the Attributes, Elements, Class and Sets chapters.

local ADDON_NAME = ...

BINDING_HEADER_BOOKOFKNOWLEDGE = "Book of Knowledge"
BINDING_NAME_BOOKOFKNOWLEDGE_TOGGLE = "Open or close the book"

local PREFIX = "[BOK]1:"
local ANSWER_TIMEOUT = 4            -- seconds without an answer before the window says so

-- in the order of the server's STATE answer; scrolls = item IDs of ranks I to IV
local STATS = {
	{ name = "Strength",  scrolls = { 954, 2289, 4426, 10310 },  text = "Raises your attack power, and how much your shield blocks." },
	{ name = "Agility",   scrolls = { 3012, 1477, 4425, 10309 }, text = "Raises your critical strike chance, dodge and armor." },
	{ name = "Stamina",   scrolls = { 1180, 1711, 4422, 10307 }, text = "Raises your health." },
	{ name = "Intellect", scrolls = { 955, 2290, 4419, 10308 },  text = "Raises your mana and your spell critical strike chance." },
	{ name = "Spirit",    scrolls = { 1181, 1712, 4424, 10306 }, text = "Raises how fast you recover health and mana." },
	{ name = "Armor",     scrolls = { 3013, 1478, 4421, 10305 }, text = "Lowers the physical damage you take.", scroll = "Protection", perPoint = 8 },
}
-- scroll = the word in the item's name when it isn't the stat's; perPoint = how much one scroll gives (1 unless set)
local RANKS = { "I", "II", "III", "IV" }

-- in the order of the server's ELEMENTS answer; items comes from its PAGES answer
local ELEMENTS = {
	{ name = "Fire",   icon = 132847, items = {}, source = "Dropped by fire and lava elementals and infernals. Skinned from black and red dragonkin." },
	{ name = "Frost",  icon = 132852, items = {}, source = "Dropped by ice and water elementals and frost giants. Skinned from blue dragonkin." },
	{ name = "Nature", icon = 132848, items = {}, source = "Dropped by plants, venomous creatures, wind and rock elementals. Skinned from green dragonkin." },
	{ name = "Shadow", icon = 132851, items = {}, source = "Dropped by ghosts, necromancers and warlocks. Skinned from black dragonkin." },
	{ name = "Arcane", icon = 132849, items = {}, source = "Dropped by arcane elementals, Highborne ghosts and mana demons. Skinned from blue dragonkin." },
}

-- the Grimoires of the player's class, all from the server: { item, spell, percent, name, text, points, empowered }
local GRIMOIRES = {}
local classWord, classWords = "Grimoire", "Grimoires"      -- what the class calls them; the server says so
local GRIMOIRES_PER_WRITE = 3
local GRIMOIRE_ROWS = 18            -- two columns of 9 per page; more Grimoires get more pages

-- the sets, all from the server: { id, name, source, slots = { { slot, name, items } }, bonuses = { { pieces, spell, text } }, bits }
local SETS = {}
local setsLoaded = false            -- the list arrived this session
local SET_ROWS = 12                 -- sets per page
local PIECE_ROWS = 9

local CHAPTERS = {
	{ name = "Attributes", open = true, text = "All of these are always active." },
	{ name = "Elements", open = true, text = "Only the attuned element is active." },
	{ name = "Class", open = true, text = "" },
	{ name = "Sets", open = true, text = "Pieces are destroyed. Their set bonuses stay forever." },
	{ name = "Utility",  text = "Mana, health and other helpful pages will be collected here." },
}

local INK = { 0.17, 0.10, 0.05 }
local INK_SOFT = { 0.25, 0.15, 0.07 }
local GOLD = { 1.00, 0.84, 0.42 }

local FRAME_WIDTH, FRAME_HEIGHT = 1040, 612
local PAGE_WIDTH, PAGE_HEIGHT = 508, 450      -- the top 43 pixels of the page art are its dark edge, no parchment

local db
local points                        -- nil until the server answered
local resist                        -- points per element, nil until the server answered
local attuned = 0                   -- 0 = none, else the index in ELEMENTS
local chapter, selected = 1, 1
local selectedElement               -- nil = the attuned one
local slots, nextSlot, givenUp      -- nil until the server answered
local selectedGrimoire = 1
local grimoirePage = 1
local selectedSet = 1
local setPage = 1
local confirmPiece                  -- the item whose "Add" was clicked once
local confirmGiveUp                 -- the item whose "Give up one" was clicked once
local waitingSince
local castUntil                     -- a cast of ours is running until about then
local notice                        -- error text of the last request
local window

---------------------------------------------------------------------------------------------------- helpers


local function ItemCount(itemID)
	local get = (C_Item and C_Item.GetItemCount) or GetItemCount
	return (get and get(itemID)) or 0
end

local function ItemIcon(itemID)
	local get = (C_Item and C_Item.GetItemIconByID) or GetItemIcon
	return (get and get(itemID)) or "Interface\\Icons\\INV_Misc_QuestionMark"
end

local function StatScrollCount(stat)
	local count = 0
	for _, itemID in ipairs(stat.scrolls) do count = count + ItemCount(itemID) end
	return count
end

local function AllScrollCount()
	local count = 0
	for _, stat in ipairs(STATS) do count = count + StatScrollCount(stat) end
	for _, element in ipairs(ELEMENTS) do
		for _, itemID in ipairs(element.items) do count = count + ItemCount(itemID) end
	end
	for _, grimoire in ipairs(GRIMOIRES) do
		count = count + ItemCount(grimoire.item)
		for _, itemID in ipairs(grimoire.books or {}) do count = count + ItemCount(itemID) end
	end
	return count
end

-- the empowered items and the spare teaching items for one spell
local function GrimoireCount(grimoire)
	local count = ItemCount(grimoire.item)
	for _, itemID in ipairs(grimoire.books or {}) do count = count + ItemCount(itemID) end
	return count
end

-- without the one that is worn: the server never takes that
local function BagCount(itemID)
	local equipped = (C_Item and C_Item.IsEquippedItem) or IsEquippedItem
	local count = ItemCount(itemID)
	if count > 0 and equipped and equipped(itemID) then count = count - 1 end
	return count
end

local function HasSlot(set, slot)
	return math.floor(set.bits / 2 ^ slot) % 2 == 1
end

local function PieceCount(set)
	local count = 0
	for _, piece in ipairs(set.slots) do
		if HasSlot(set, piece.slot) then count = count + 1 end
	end
	return count
end

-- the first version of a missing piece that is in the bags
local function PieceInBags(set, piece)
	if HasSlot(set, piece.slot) then return end
	for _, itemID in ipairs(piece.items) do
		if BagCount(itemID) > 0 then return itemID end
	end
end

local function SpellIcon(spellID)
	local get = (C_Spell and C_Spell.GetSpellTexture) or GetSpellTexture
	return (get and get(spellID)) or "Interface\\Icons\\INV_Misc_QuestionMark"
end

local function EmpoweredCount()
	local count = 0
	for _, grimoire in ipairs(GRIMOIRES) do
		if grimoire.empowered then count = count + 1 end
	end
	return count
end

local function ElementItemCount(element)
	local count = 0
	for _, itemID in ipairs(element.items) do count = count + ItemCount(itemID) end
	return count
end

local function ItemName(itemID)
	local get = (C_Item and C_Item.GetItemNameByID) or GetItemInfo
	return (get and get(itemID)) or "..."
end

local function Amount(index)
	return "+" .. points[index] * (STATS[index].perPoint or 1)
end

-- the client's own art when it has it, a plain color otherwise
local function SetArt(texture, atlas, r, g, b, a)
	if C_Texture and C_Texture.GetAtlasInfo and C_Texture.GetAtlasInfo(atlas) then
		texture:SetAtlas(atlas)
	else
		texture:SetColorTexture(r, g, b, a or 1)
	end
end

local function Label(parent, size, color, justify)
	local text = parent:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	local path = text:GetFont()
	if path then text:SetFont(path, size, "") end
	text:SetTextColor(color[1], color[2], color[3])
	text:SetShadowOffset(0, 0)
	text:SetJustifyH(justify or "LEFT")
	text:SetSpacing(3)
	return text
end

-- writes the text and makes it smaller when it is wider than its place
local function SetFitText(label, text, size, width)
	local path = label:GetFont()
	label:SetText(text)
	if not path then return end
	label:SetFont(path, size, "")
	while size > 10 and label:GetStringWidth() > width do
		size = size - 1
		label:SetFont(path, size, "")
	end
end

local function Button(parent, width, height, onClick)
	local button = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
	button:SetSize(width, height)
	button:SetScript("OnClick", onClick)
	return button
end

---------------------------------------------------------------------------------------------------- server

local Refresh

-- must be called from a click or key press: the client only lets addons speak then
local function Send(request)
	if InCombatLockdown() then
		notice = "Not possible in combat."
		return
	end
	notice = nil
	castUntil = nil
	local send = (C_ChatInfo and C_ChatInfo.SendChatMessage) or SendChatMessage
	if send and pcall(send, ".bok " .. request, "SAY") then
		waitingSince = GetTime()
	else
		notice = "The request could not be sent."
	end
end

local function IsOurs(msg)
	if issecretvalue and issecretvalue(msg) then return false end
	return type(msg) == "string" and msg:sub(1, #PREFIX) == PREFIX
end

local readingSet

local function ReadAnswer(msg)
	waitingSince = nil
	local kind, rest = msg:sub(#PREFIX + 1):match("^(%u+):(.*)$")
	if kind == "CAST" then
		castUntil = GetTime() + (tonumber(rest) or 0) + 2    -- a little more: hits push the cast back
	elseif kind == "STATE" or kind == "ERROR" then
		castUntil = nil
	end
	if kind == "STATE" then
		local values = {}
		for value in rest:gmatch("%d+") do values[#values + 1] = tonumber(value) end
		if #values == #STATS then
			points = values
			notice = nil
		else
			notice = "The server sent data this version of the addon doesn't know."
		end
	elseif kind == "ELEMENTS" then
		local values = {}
		for value in rest:gmatch("%d+") do values[#values + 1] = tonumber(value) end
		if #values == #ELEMENTS + 1 then
			attuned = table.remove(values, 1)
			resist = values
		else
			notice = "The server sent data this version of the addon doesn't know."
		end
	elseif kind == "PAGES" then
		local values = {}
		for value in rest:gmatch("%d+") do values[#values + 1] = tonumber(value) end
		local element = ELEMENTS[table.remove(values, 1) or 0]
		if element then element.items = values end
	elseif kind == "CLASS" then
		GRIMOIRES = {}
		local one, many = rest:match("^%d+:([^:]+):([^:]+)$")
		if one then classWord, classWords = one, many end
	elseif kind == "SPELLBOOK" then
		local page, item = rest:match("^(%d+):(%d+)$")
		for _, grimoire in ipairs(GRIMOIRES) do
			if grimoire.item == tonumber(page) then
				grimoire.books = grimoire.books or {}
				grimoire.books[#grimoire.books + 1] = tonumber(item)
			end
		end
	elseif kind == "GRIMOIRE" then
		local item, spell, percent, name, text = rest:match("^(%d+):(%d+):(%d+):([^:]+):(.*)$")
		if item then
			GRIMOIRES[#GRIMOIRES + 1] = { item = tonumber(item), spell = tonumber(spell), percent = tonumber(percent), name = name, text = text, points = 0 }
		end
	elseif kind == "SPELLS" then
		local count, following, spare, entries = rest:match("^(%d+):([^:]*):(%d+)(.*)$")
		if count then
			slots, nextSlot, givenUp = tonumber(count), following, tonumber(spare)
			for item, amount, active in entries:gmatch(":(%d+),(%d+),(%d)") do
				for _, grimoire in ipairs(GRIMOIRES) do
					if grimoire.item == tonumber(item) then
						grimoire.points = tonumber(amount)
						grimoire.empowered = active == "1"
					end
				end
			end
		end
	elseif kind == "SET" then
		local id, name, source = rest:match("^(%d+):([^:]*):(.*)$")
		id = tonumber(id)
		if id then
			local set
			for _, other in ipairs(SETS) do
				if other.id == id then set = other end
			end
			if not set then
				set = { id = id, bits = 0 }
				SETS[#SETS + 1] = set
			end
			set.name, set.source, set.slots, set.bonuses = name, source, {}, {}
			readingSet = set
		end
		return
	elseif kind == "PIECE" then
		local id, slot, name, items = rest:match("^(%d+):(%d+):([^:]*)(.*)$")
		if readingSet and readingSet.id == tonumber(id) then
			local piece = { slot = tonumber(slot), name = name, items = {} }
			for item in items:gmatch("%d+") do piece.items[#piece.items + 1] = tonumber(item) end
			readingSet.slots[#readingSet.slots + 1] = piece
		end
		return
	elseif kind == "BONUS" then
		local id, pieces, spell, text = rest:match("^(%d+):(%d+):(%d+):(.*)$")
		if readingSet and readingSet.id == tonumber(id) then
			readingSet.bonuses[#readingSet.bonuses + 1] = { pieces = tonumber(pieces), spell = tonumber(spell), text = text }
		end
		return
	elseif kind == "SETS" then
		setsLoaded = true
		for id, bits in rest:gmatch("(%d+),(%d+)") do
			for _, set in ipairs(SETS) do
				if set.id == tonumber(id) then set.bits = tonumber(bits) end
			end
		end
	elseif kind == "ERROR" then
		notice = rest
	end
	confirmPiece = nil
	confirmGiveUp = nil
	Refresh()
end

local function HideAnswer(_, _, msg)
	return IsOurs(msg)
end

---------------------------------------------------------------------------------------------------- window

local function CreateTab(parent, index)
	local tab = CreateFrame("Button", nil, parent)
	tab:SetSize(180, 36)
	tab:SetPoint("TOPLEFT", parent, "TOPLEFT", 78 + (index - 1) * 186, -30)
	tab.art = tab:CreateTexture(nil, "BACKGROUND")
	tab.art:SetAllPoints()
	tab.label = Label(tab, 15, GOLD, "CENTER")
	tab.label:SetPoint("CENTER")
	tab:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
	tab:SetScript("OnClick", function()
		chapter = index
		notice = nil
		confirmPiece = nil
		confirmGiveUp = nil
		Refresh()
	end)
	return tab
end

local function CreateStatRow(page, index)
	local row = CreateFrame("Button", nil, page)
	row:SetSize(PAGE_WIDTH - 76, 50)
	row:SetPoint("TOPLEFT", page, "TOPLEFT", 40, -113 - (index - 1) * 53)

	row.chosen = row:CreateTexture(nil, "BACKGROUND")
	row.chosen:SetAllPoints()
	row.chosen:SetColorTexture(1, 0.93, 0.70, 0.45)

	row.line = row:CreateTexture(nil, "BORDER")
	row.line:SetColorTexture(INK_SOFT[1], INK_SOFT[2], INK_SOFT[3], 0.35)
	row.line:SetPoint("TOPLEFT", 0, 1)
	row.line:SetPoint("TOPRIGHT", 0, 1)
	row.line:SetHeight(1)

	row.icon = row:CreateTexture(nil, "ARTWORK")
	row.icon:SetSize(36, 36)
	row.icon:SetPoint("LEFT", 10, 0)
	row.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
	row.border = row:CreateTexture(nil, "OVERLAY")
	row.border:SetTexture("Interface\\Buttons\\UI-Quickslot2")
	row.border:SetSize(59, 59)
	row.border:SetPoint("CENTER", row.icon, "CENTER")

	row.name = Label(row, 17, INK)
	row.name:SetPoint("TOPLEFT", row.icon, "TOPRIGHT", 14, 1)
	row.sub = Label(row, 13, INK_SOFT)
	row.sub:SetPoint("BOTTOMLEFT", row.icon, "BOTTOMRIGHT", 14, 0)
	row.value = Label(row, 22, INK, "RIGHT")
	row.value:SetPoint("RIGHT", -12, 0)

	row:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
	row:SetScript("OnClick", function()
		if chapter == 2 then selectedElement = index else selected = index end
		notice = nil
		Refresh()
	end)
	return row
end

local function CreateGrimoireRow(page, index)
	local perColumn = GRIMOIRE_ROWS / 2
	local column = index > perColumn and 1 or 0
	local row = CreateFrame("Button", nil, page)
	row:SetSize(212, 34)
	row:SetPoint("TOPLEFT", page, "TOPLEFT", 40 + column * 218, -113 - (index - 1 - column * perColumn) * 36)

	row.chosen = row:CreateTexture(nil, "BACKGROUND")
	row.chosen:SetAllPoints()
	row.chosen:SetColorTexture(1, 0.93, 0.70, 0.45)
	-- a dark red bar marks the empowered spells
	row.mark = row:CreateTexture(nil, "BORDER")
	row.mark:SetColorTexture(0.55, 0.08, 0.05, 0.9)
	row.mark:SetPoint("LEFT", 0, 0)
	row.mark:SetSize(3, 30)

	row.icon = row:CreateTexture(nil, "ARTWORK")
	row.icon:SetSize(26, 26)
	row.icon:SetPoint("LEFT", 7, 0)
	row.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
	row.name = Label(row, 14, INK)
	row.name:SetPoint("LEFT", row.icon, "RIGHT", 8, 0)
	-- under the name, so a long name and a big number never meet; Refresh moves the name up when there is a value
	row.value = Label(row, 13, INK)
	row.value:SetPoint("LEFT", row.icon, "RIGHT", 8, -8)

	row:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
	row:SetScript("OnClick", function()
		selectedGrimoire = (grimoirePage - 1) * GRIMOIRE_ROWS + index
		notice = nil
		confirmGiveUp = nil
		Refresh()
	end)
	return row
end

local function CreateSetRow(page, index)
	local row = CreateFrame("Button", nil, page)
	row:SetSize(430, 26)
	row:SetPoint("TOPLEFT", page, "TOPLEFT", 40, -113 - (index - 1) * 27)

	row.chosen = row:CreateTexture(nil, "BACKGROUND")
	row.chosen:SetAllPoints()
	row.chosen:SetColorTexture(1, 0.93, 0.70, 0.45)
	-- a dark red bar marks the sets that give at least one bonus
	row.mark = row:CreateTexture(nil, "BORDER")
	row.mark:SetColorTexture(0.55, 0.08, 0.05, 0.9)
	row.mark:SetPoint("LEFT", 0, 0)
	row.mark:SetSize(3, 22)

	row.name = Label(row, 15, INK)
	row.name:SetPoint("LEFT", 12, 0)
	row.value = Label(row, 15, INK, "RIGHT")
	row.value:SetPoint("RIGHT", -6, 0)

	row:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
	row:SetScript("OnClick", function()
		selectedSet = (setPage - 1) * SET_ROWS + index
		notice = nil
		confirmPiece = nil
		Refresh()
	end)
	return row
end

local function CreatePieceRow(page, index)
	local row = CreateFrame("Frame", nil, page)
	row:SetSize(PAGE_WIDTH - 86, 18)
	row:SetPoint("TOPLEFT", page, "TOPLEFT", 44, -124 - (index - 1) * 19)
	row:EnableMouse(true)
	row:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		GameTooltip:SetItemByID(row.itemID)
		GameTooltip:Show()
	end)
	row:SetScript("OnLeave", function() GameTooltip:Hide() end)

	row.icon = row:CreateTexture(nil, "ARTWORK")
	row.icon:SetSize(17, 17)
	row.icon:SetPoint("LEFT", 0, 0)
	row.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
	row.name = Label(row, 14, INK)
	row.name:SetPoint("LEFT", row.icon, "RIGHT", 8, 0)
	row.state = Label(row, 13, INK_SOFT, "RIGHT")
	row.state:SetPoint("RIGHT", -6, 0)
	row.add = Button(row, 120, 18, function()
		if confirmPiece == row.itemID then
			confirmPiece = nil
			Send("piece " .. row.itemID)
		else
			confirmPiece = row.itemID
		end
		Refresh()
	end)
	row.add:SetPoint("RIGHT", -2, 0)
	return row
end

local function CreateBagRow(page, index)
	local row = CreateFrame("Frame", nil, page)
	row:SetSize(PAGE_WIDTH - 86, 44)
	row:SetPoint("TOPLEFT", page, "TOPLEFT", 46, -224 - (index - 1) * 46)

	-- hovering the scroll shows its real tooltip
	row.hover = CreateFrame("Frame", nil, row)
	row.hover:SetPoint("TOPLEFT")
	row.hover:SetPoint("BOTTOMRIGHT", -110, 0)
	row.hover:EnableMouse(true)
	row.hover:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		GameTooltip:SetItemByID(row.itemID)
		GameTooltip:Show()
	end)
	row.hover:SetScript("OnLeave", function() GameTooltip:Hide() end)

	row.icon = row:CreateTexture(nil, "ARTWORK")
	row.icon:SetSize(30, 30)
	row.icon:SetPoint("LEFT", 4, 0)
	row.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
	-- the count sits on the icon like on every item button; a name too long for the space before the button takes a second line
	row.count = row:CreateFontString(nil, "OVERLAY", "NumberFontNormal")
	row.count:SetPoint("BOTTOMRIGHT", row.icon, "BOTTOMRIGHT", 1, 0)
	row.name = Label(row, 15, INK)
	row.name:SetPoint("LEFT", row.icon, "RIGHT", 10, 0)
	row.name:SetWidth(PAGE_WIDTH - 86 - 44 - 106)
	row.add = Button(row, 96, 26, function()
		Send("add " .. row.itemID)
		Refresh()
	end)
	row.add:SetPoint("RIGHT", -2, 0)
	return row
end

local function CreatePage(parent, atlas, x)
	local page = CreateFrame("Frame", nil, parent)
	page:SetSize(PAGE_WIDTH, PAGE_HEIGHT)
	page:SetPoint("TOPLEFT", parent, "TOPLEFT", x, -72)
	page.art = page:CreateTexture(nil, "BACKGROUND")
	page.art:SetAllPoints()
	SetArt(page.art, atlas, 0.88, 0.78, 0.58)
	page.title = Label(page, 24, INK)
	page.title:SetPoint("TOPLEFT", 44, -56)
	page.text = Label(page, 15, INK_SOFT)
	page.text:SetPoint("TOPLEFT", 44, -87)
	page.text:SetWidth(PAGE_WIDTH - 90)
	return page
end

local function CreateWindow()
	local frame = CreateFrame("Frame", "BookOfKnowledgeFrame", UIParent, "PortraitFrameTemplate")
	frame:SetSize(FRAME_WIDTH, FRAME_HEIGHT)
	frame:SetFrameStrata("HIGH")
	frame:SetToplevel(true)
	frame:SetClampedToScreen(true)
	frame:EnableMouse(true)
	frame:SetMovable(true)
	frame:RegisterForDrag("LeftButton")
	frame:SetScript("OnDragStart", frame.StartMoving)
	frame:SetScript("OnDragStop", function(self)
		self:StopMovingOrSizing()
		local point, _, relativePoint, x, y = self:GetPoint()
		db.point, db.relativePoint, db.x, db.y = point, relativePoint, x, y
	end)
	frame:SetPoint(db.point or "CENTER", UIParent, db.relativePoint or "CENTER", db.x or 0, db.y or 0)
	tinsert(UISpecialFrames, "BookOfKnowledgeFrame")    -- Escape closes it

	local title = (frame.TitleContainer and frame.TitleContainer.TitleText) or frame.TitleText
	if title then title:SetText("Book of Knowledge") end
	local portrait = (frame.PortraitContainer and frame.PortraitContainer.portrait) or frame.portrait
	if portrait then
		if SetPortraitToTexture then
			SetPortraitToTexture(portrait, "Interface\\Icons\\INV_Misc_Book_09")
		else
			portrait:SetTexture("Interface\\Icons\\INV_Misc_Book_09")
		end
	end

	frame.tabs = {}
	for index = 1, #CHAPTERS do frame.tabs[index] = CreateTab(frame, index) end

	frame.left = CreatePage(frame, "spellbook-Page-Left-C60", 12)
	frame.right = CreatePage(frame, "spellbook-Page-Right-C60", 12 + PAGE_WIDTH)

	frame.rows = {}
	for index = 1, #STATS do frame.rows[index] = CreateStatRow(frame.left, index) end

	frame.grimoireRows = {}
	for index = 1, GRIMOIRE_ROWS do frame.grimoireRows[index] = CreateGrimoireRow(frame.left, index) end

	frame.setRows = {}
	for index = 1, SET_ROWS do frame.setRows[index] = CreateSetRow(frame.left, index) end
	frame.pieceRows = {}
	for index = 1, PIECE_ROWS do frame.pieceRows[index] = CreatePieceRow(frame.right, index) end
	frame.right.bonuses = Label(frame.right, 13, INK)
	frame.right.bonuses:SetWidth(PAGE_WIDTH - 90)

	-- turns the pages of the Class and Sets chapters; only shown when one page isn't enough
	local function TurnPage(step)
		if chapter == 4 then
			setPage = setPage + step
			selectedSet = (setPage - 1) * SET_ROWS + 1
			confirmPiece = nil
		else
			grimoirePage = grimoirePage + step
			selectedGrimoire = (grimoirePage - 1) * GRIMOIRE_ROWS + 1
		end
		notice = nil
		confirmGiveUp = nil
		Refresh()
	end
	frame.nextPage = Button(frame.left, 28, 24, function() TurnPage(1) end)
	frame.nextPage:SetPoint("TOPRIGHT", -36, -52)
	frame.nextPage:SetText(">")
	frame.pageText = Label(frame.left, 14, INK_SOFT, "CENTER")
	frame.pageText:SetPoint("RIGHT", frame.nextPage, "LEFT", -6, 0)
	frame.pageText:SetWidth(80)
	frame.previousPage = Button(frame.left, 28, 24, function() TurnPage(-1) end)
	frame.previousPage:SetPoint("RIGHT", frame.pageText, "LEFT", -6, 0)
	frame.previousPage:SetText("<")

	frame.right.big = Label(frame.right, 34, INK, "RIGHT")
	frame.right.big:SetPoint("TOPRIGHT", -46, -50)
	frame.right.from = Label(frame.right, 15, INK_SOFT)
	frame.right.from:SetPoint("TOPLEFT", frame.right.text, "BOTTOMLEFT", 0, -10)
	frame.right.from:SetWidth(PAGE_WIDTH - 90)
	frame.right.bagTitle = Label(frame.right, 18, INK)
	frame.right.bagTitle:SetPoint("TOPLEFT", 44, -198)
	frame.right.bagEmpty = Label(frame.right, 15, INK_SOFT)
	frame.right.bagEmpty:SetPoint("TOPLEFT", 44, -230)
	frame.attune = Button(frame.right, 190, 28, function()
		local grimoire = GRIMOIRES[selectedGrimoire]
		if chapter ~= 3 then
			Send("attune " .. (selectedElement or 1))
		elseif grimoire then
			Send((grimoire.empowered and "release " or "empower ") .. grimoire.item)
		end
		Refresh()
	end)
	frame.attune:SetPoint("TOPLEFT", 42, -161)
	frame.bagRows = {}
	for index = 1, #RANKS do frame.bagRows[index] = CreateBagRow(frame.right, index) end

	-- the Class chapter: 3 unwanted Grimoires become 1 of the player's choice
	frame.right.tradeTitle = Label(frame.right, 18, INK)
	frame.right.tradeTitle:SetPoint("TOPLEFT", 44, -320)
	frame.right.tradeText = Label(frame.right, 15, INK_SOFT)
	frame.right.tradeText:SetPoint("TOPLEFT", 44, -344)
	frame.right.tradeText:SetWidth(PAGE_WIDTH - 90)
	frame.giveUp = Button(frame.right, 190, 28, function()
		local grimoire = GRIMOIRES[selectedGrimoire]
		if not grimoire then return end
		if confirmGiveUp == grimoire.item then
			confirmGiveUp = nil
			Send("give " .. grimoire.item)
		else
			confirmGiveUp = grimoire.item
		end
		Refresh()
	end)
	frame.giveUp:SetPoint("TOPLEFT", 42, -402)
	frame.write = Button(frame.right, 190, 28, function()
		local grimoire = GRIMOIRES[selectedGrimoire]
		if grimoire then Send("write " .. grimoire.item) end
		Refresh()
	end)
	frame.write:SetPoint("LEFT", frame.giveUp, "RIGHT", 14, 0)

	frame.total = Label(frame, 20, GOLD)
	frame.total:SetPoint("BOTTOMLEFT", 30, 44)
	frame.status = Label(frame, 14, { 0.95, 0.89, 0.78 })
	frame.status:SetPoint("BOTTOMLEFT", 30, 22)
	frame.addAll = Button(frame, 230, 32, function()
		Send("all")
		Refresh()
	end)
	frame.addAll:SetPoint("BOTTOMRIGHT", -30, 28)

	-- says so when the server stays silent
	frame:SetScript("OnUpdate", function()
		if waitingSince and GetTime() - waitingSince > ANSWER_TIMEOUT then
			waitingSince = nil
			notice = "The server did not answer. Is mod-book-of-knowledge built and running?"
			Refresh()
		end
		if castUntil and GetTime() > castUntil then
			castUntil = nil
			Refresh()
		end
	end)

	frame:Hide()
	return frame
end

function Refresh()
	if not window or not window:IsShown() then return end

	local current = CHAPTERS[chapter]
	local writable = points ~= nil and not InCombatLockdown() and not castUntil

	for index, tab in ipairs(window.tabs) do
		local on = index == chapter
		SetArt(tab.art, on and "Legacy-Challenge-Left-Sub-Tab-selected" or "Legacy-Challenge-Left-Sub-Tab", on and 0.45 or 0.2, on and 0.3 or 0.13, 0.08)
		tab.label:SetText(CHAPTERS[index].name)
		tab.label:SetAlpha((on or CHAPTERS[index].open) and 1 or 0.6)
	end

	local left, right = window.left, window.right
	left.title:SetText(current.name)
	left.text:SetText(current.text)

	if chapter == 3 then
		local className = UnitClass("player")
		left.title:SetText(className or current.name)
		if not slots then
			left.text:SetText("")
		elseif #GRIMOIRES == 0 then
			left.text:SetText("There is nothing for your class here yet.")
		else
			left.text:SetText(EmpoweredCount() .. " of " .. slots .. " empowered. Next slot at " .. nextSlot .. ".")
		end
	end

	if chapter == 2 and not selectedElement then selectedElement = attuned > 0 and attuned or 1 end

	for index, row in ipairs(window.rows) do
		local stat = chapter == 1 and STATS[index]
		local element = chapter == 2 and ELEMENTS[index]
		row:SetShown((stat or element) and true or false)
		if stat then
			local inBags = StatScrollCount(stat)
			row.icon:SetTexture(ItemIcon(stat.scrolls[1]))
			row.name:SetText(stat.name)
			row.sub:SetText(inBags > 0 and (inBags .. " in your bags") or "Scrolls I to IV")
			row.value:SetText(points and Amount(index) or "-")
			row.value:SetAlpha(1)
			row.chosen:SetShown(index == selected)
		elseif element then
			local inBags = ElementItemCount(element)
			local active = index == attuned
			row.icon:SetTexture(element.icon)
			row.name:SetText(element.name)
			row.sub:SetText((active and "Attuned" or "Not attuned") .. (inBags > 0 and (", " .. inBags .. " in your bags") or ""))
			row.value:SetText(resist and ("+" .. resist[index]) or "-")
			row.value:SetAlpha(active and 1 or 0.5)
			row.chosen:SetShown(index == selectedElement)
		end
	end

	local pages = math.max(1, math.ceil(#GRIMOIRES / GRIMOIRE_ROWS))
	if grimoirePage > pages then grimoirePage = pages end
	local setPages = math.max(1, math.ceil(#SETS / SET_ROWS))
	if setPage > setPages then setPage = setPages end
	local shownPage, shownPages = 1, 1
	if chapter == 3 then shownPage, shownPages = grimoirePage, pages end
	if chapter == 4 then shownPage, shownPages = setPage, setPages end
	local manyPages = shownPages > 1
	window.previousPage:SetShown(manyPages)
	window.previousPage:SetEnabled(shownPage > 1)
	window.nextPage:SetShown(manyPages)
	window.nextPage:SetEnabled(shownPage < shownPages)
	window.pageText:SetText(manyPages and ("Page " .. shownPage .. " of " .. shownPages) or "")

	local firstGrimoire = (grimoirePage - 1) * GRIMOIRE_ROWS
	for index, row in ipairs(window.grimoireRows) do
		local grimoire = chapter == 3 and GRIMOIRES[firstGrimoire + index]
		row:SetShown(grimoire and true or false)
		if grimoire then
			local alpha = grimoire.empowered and 1 or (grimoire.points > 0 and 0.75 or 0.5)
			row.icon:SetTexture(SpellIcon(grimoire.spell))
			row.icon:SetAlpha(alpha)
			row.name:SetText(grimoire.name)
			row.name:SetAlpha(alpha)
			local value = grimoire.points > 0 and ("+" .. grimoire.points * grimoire.percent .. "%") or (GrimoireCount(grimoire) > 0 and "in bags") or ""
			row.value:SetText(value)
			row.value:SetAlpha(alpha)
			row.name:ClearAllPoints()
			row.name:SetPoint("LEFT", row.icon, "RIGHT", 8, value ~= "" and 7 or 0)
			row.mark:SetShown(grimoire.empowered and true or false)
			row.chosen:SetShown(firstGrimoire + index == selectedGrimoire)
		end
	end

	-- which set bonuses count already, and from which set: the same bonus of another set adds nothing
	local bonusFrom = {}
	for _, set in ipairs(SETS) do
		local count = PieceCount(set)
		for _, bonus in ipairs(set.bonuses) do
			if bonus.pieces <= count and not bonusFrom[bonus.spell] then bonusFrom[bonus.spell] = set end
		end
	end

	local firstSet = (setPage - 1) * SET_ROWS
	for index, row in ipairs(window.setRows) do
		local set = chapter == 4 and SETS[firstSet + index]
		row:SetShown(set and true or false)
		if set then
			local count, inBags = PieceCount(set), 0
			for _, piece in ipairs(set.slots) do
				if PieceInBags(set, piece) then inBags = inBags + 1 end
			end
			row.name:SetText(set.name)
			row.name:SetAlpha((count > 0 or inBags > 0) and 1 or 0.6)
			row.value:SetText((inBags > 0 and (inBags .. " in bags    ") or "") .. count .. "/" .. #set.slots)
			row.value:SetAlpha((count > 0 or inBags > 0) and 1 or 0.6)
			row.mark:SetShown(set.bonuses[1] ~= nil and count >= set.bonuses[1].pieces)
			row.chosen:SetShown(firstSet + index == selectedSet)
		end
	end

	local set = chapter == 4 and SETS[selectedSet]
	for index, row in ipairs(window.pieceRows) do
		local piece = set and set.slots[index]
		row:SetShown(piece and true or false)
		if piece then
			local owned = HasSlot(set, piece.slot)
			local bagItem = PieceInBags(set, piece)
			row.itemID = bagItem or piece.items[1]
			row.icon:SetTexture(ItemIcon(row.itemID))
			row.icon:SetAlpha((owned or bagItem) and 1 or 0.5)
			SetFitText(row.name, piece.name, 14, PAGE_WIDTH - 86 - 25 - 130)
			row.name:SetAlpha((owned or bagItem) and 1 or 0.6)
			row.state:SetText(owned and "In your book" or "")
			row.add:SetShown(bagItem and true or false)
			row.add:SetText(confirmPiece and confirmPiece == bagItem and "Destroy it?" or "Add")
			row.add:SetEnabled(writable and not waitingSince)
		end
	end
	window.right.bonuses:SetText("")

	local shownBagRows = 0
	local moreItems = false
	local function AddBagRow(itemID, name, count)
		if shownBagRows == #window.bagRows then
			moreItems = true
			return
		end
		shownBagRows = shownBagRows + 1
		local row = window.bagRows[shownBagRows]
		row.itemID = itemID
		row.icon:SetTexture(ItemIcon(itemID))
		row.name:SetText(name)
		row.count:SetText(count > 1 and count or "")
		row.add:SetText(count > 1 and "Add all" or "Add")
		row.add:SetEnabled(writable and not waitingSince)
	end

	local grimoire = chapter == 3 and GRIMOIRES[selectedGrimoire]
	window.attune:SetShown(chapter == 2 or (grimoire and true or false))
	window.giveUp:SetShown(grimoire and true or false)
	window.write:SetShown(grimoire and true or false)
	right.tradeTitle:SetText(grimoire and "Trade" or "")
	right.tradeText:SetText("")
	if chapter == 1 then
		local stat = STATS[selected]
		local scrollName = stat.scroll or stat.name
		SetFitText(right.title, stat.name, 24, PAGE_WIDTH - 90)
		right.big:SetText(points and Amount(selected) or "")
		right.text:SetText(stat.text)
		right.from:SetText("Every Scroll of " .. scrollName .. " adds " .. (stat.perPoint or 1) .. " " .. stat.name .. ", whatever its rank. It stays when you die.")
		right.bagTitle:SetText("In your bags")
		for rank, itemID in ipairs(stat.scrolls) do
			local count = ItemCount(itemID)
			if count > 0 then
				AddBagRow(itemID, "Scroll of " .. scrollName .. (rank > 1 and (" " .. RANKS[rank]) or ""), count)
			end
		end
		right.bagEmpty:SetText(shownBagRows == 0 and ("No Scrolls of " .. scrollName .. " right now.") or "")
	elseif chapter == 2 then
		local element = ELEMENTS[selectedElement]
		local active = selectedElement == attuned
		SetFitText(right.title, element.name .. " Resistance", 24, PAGE_WIDTH - 90)
		right.big:SetText(resist and ("+" .. resist[selectedElement]) or "")
		right.text:SetText("Lowers the " .. element.name:lower() .. " damage you take.")
		right.from:SetText(element.source)
		window.attune:SetText(active and "Attuned" or ("Attune to " .. element.name))
		window.attune:SetEnabled(resist ~= nil and writable and not active and not waitingSince)
		right.bagTitle:SetText("In your bags")
		for _, itemID in ipairs(element.items) do
			local count = ItemCount(itemID)
			if count > 0 then AddBagRow(itemID, ItemName(itemID), count) end
		end
		if moreItems then right.bagTitle:SetText("In your bags (some not shown)") end
		right.bagEmpty:SetText(shownBagRows == 0 and "Nothing for this element right now." or "")
	elseif grimoire then
		local ready = slots ~= nil and writable and not waitingSince
		local full = EmpoweredCount() >= (slots or 0)
		right.big:SetText("+" .. grimoire.points * grimoire.percent .. "%")
		SetFitText(right.title, grimoire.name, 24, PAGE_WIDTH - 100 - right.big:GetStringWidth())
		right.text:SetText(grimoire.text)
		right.from:SetText(grimoire.percent .. "% per " .. classWord .. ", active only while empowered.")
		window.attune:SetText((grimoire.empowered and "Free this slot") or (grimoire.points > 0 and full and "No free slot") or "Empower")
		window.attune:SetEnabled(ready and (grimoire.empowered or (grimoire.points > 0 and not full)) or false)
		right.bagTitle:SetText("In your bags")
		local count = ItemCount(grimoire.item)
		if count > 0 then AddBagRow(grimoire.item, classWord .. " of Empowered " .. grimoire.name, count) end
		for _, itemID in ipairs(grimoire.books or {}) do
			if ItemCount(itemID) > 0 then AddBagRow(itemID, ItemName(itemID), ItemCount(itemID)) end
		end
		right.bagEmpty:SetText(GrimoireCount(grimoire) == 0 and ("No " .. classWords .. " for this right now.") or "")
		right.tradeText:SetText("Give up 3 " .. classWords .. " you don't want, from any pages, to write 1 of your choice. Given up: " .. (givenUp or 0) .. ".")
		window.giveUp:SetText(confirmGiveUp == grimoire.item and "Click again to confirm" or "Give up one of these")
		window.giveUp:SetEnabled(ready and grimoire.points > 0)
		window.write:SetText("Write one of these")
		window.write:SetEnabled(ready and (givenUp or 0) >= GRIMOIRES_PER_WRITE)
	elseif set then
		local count = PieceCount(set)
		SetFitText(right.title, set.name, 24, PAGE_WIDTH - 90)
		right.big:SetText("")
		right.text:SetText(count .. " of " .. #set.slots .. " pieces. " .. set.source)
		right.from:SetText("")
		right.bagTitle:SetText("")
		right.bagEmpty:SetText("")
		local lines = {}
		for _, bonus in ipairs(set.bonuses) do
			local line = "(" .. bonus.pieces .. ") " .. bonus.text
			local other = bonusFrom[bonus.spell]
			if other and other ~= set then line = line .. " |cff8c1a10(already active)|r" end
			lines[#lines + 1] = bonus.pieces <= count and line or ("|cff7a6040" .. line .. "|r")
		end
		right.bonuses:ClearAllPoints()
		right.bonuses:SetPoint("TOPLEFT", 44, -124 - #set.slots * 19 - 6)
		right.bonuses:SetText(table.concat(lines, "\n"))
	elseif chapter == 3 or chapter == 4 then
		right.title:SetText("")
		right.big:SetText("")
		right.text:SetText("")
		right.from:SetText("")
		right.bagTitle:SetText("")
		right.bagEmpty:SetText("")
	else
		right.title:SetText("Not written yet")
		right.big:SetText("")
		right.text:SetText("This chapter comes in a later step.")
		right.from:SetText("")
		right.bagTitle:SetText("")
		right.bagEmpty:SetText("")
	end
	for index, row in ipairs(window.bagRows) do row:SetShown(index <= shownBagRows) end

	local total = 0
	for _, value in ipairs(points or {}) do total = total + value end
	local totalText = points and (total .. " scrolls collected") or ""
	if chapter == 2 then
		local sum = 0
		for _, value in ipairs(resist or {}) do sum = sum + value end
		totalText = resist and (sum .. " resistance collected") or ""
	end
	if chapter == 3 then
		local sum = 0
		for _, entry in ipairs(GRIMOIRES) do sum = sum + entry.points end
		totalText = slots and (sum .. (sum == 1 and (" " .. classWord) or (" " .. classWords)) .. " collected") or ""
	end
	if chapter == 4 then
		local sum = 0
		for _, entry in ipairs(SETS) do sum = sum + PieceCount(entry) end
		totalText = setsLoaded and (sum .. (sum == 1 and " set piece" or " set pieces") .. " in your book") or ""
		if setsLoaded and #SETS == 0 then left.text:SetText("There are no sets for your class yet.") end
	end
	window.total:SetText(totalText)
	window.status:SetText(notice or (waitingSince and "Asking the server...") or (castUntil and "Stand still until the cast is finished.") or (InCombatLockdown() and "You can't change the book in combat.") or "")

	local all = AllScrollCount()
	window.addAll:SetText(all > 0 and ("Add everything (" .. all .. ")") or "Nothing to add in your bags")
	window.addAll:SetEnabled(writable and all > 0 and not waitingSince)
end

function BookOfKnowledge_Toggle()
	if not db then return end
	if not window then window = CreateWindow() end
	if window:IsShown() then
		window:Hide()
		return
	end
	notice = nil
	window:Show()
	if not InCombatLockdown() then Send(#SETS == 0 and "sync sets" or "sync") end
	Refresh()
end

SLASH_BOOKOFKNOWLEDGE1 = "/bok"
SLASH_BOOKOFKNOWLEDGE2 = "/bookofknowledge"
SlashCmdList.BOOKOFKNOWLEDGE = function(msg)
	if (msg or ""):lower():match("^%s*minimap%s*$") then
		db.minimap.hide = not db.minimap.hide
		LibStub("LibDBIcon-1.0"):Refresh("BookOfKnowledge", db.minimap)
		DEFAULT_CHAT_FRAME:AddMessage("|cffffd100Book of Knowledge:|r minimap button " .. (db.minimap.hide and "hidden. /bok minimap brings it back." or "shown."))
	else
		BookOfKnowledge_Toggle()
	end
end

-- the button on the minimap's ring; the library handles dragging it and saves its place in db.minimap
local function CreateMinimapButton()
	if type(db.minimap) ~= "table" then db.minimap = {} end
	local launcher = LibStub("LibDataBroker-1.1"):NewDataObject("BookOfKnowledge", {
		type = "launcher",
		text = "Book of Knowledge",
		icon = "Interface\\Icons\\INV_Misc_Book_09",
		OnClick = function()
			GameTooltip:Hide()
			BookOfKnowledge_Toggle()
		end,
		OnTooltipShow = function(tooltip)
			tooltip:SetText("Book of Knowledge")
			tooltip:AddLine("Click to open or close the book.", 1, 1, 1)
			tooltip:AddLine("Drag to move this button.", 1, 1, 1)
		end,
	})
	LibStub("LibDBIcon-1.0"):Register("BookOfKnowledge", launcher, db.minimap)
end

---------------------------------------------------------------------------------------------------- events

local events = CreateFrame("Frame")
events:RegisterEvent("ADDON_LOADED")
events:RegisterEvent("CHAT_MSG_SYSTEM")
events:RegisterEvent("BAG_UPDATE_DELAYED")
events:RegisterEvent("PLAYER_REGEN_DISABLED")
events:RegisterEvent("PLAYER_REGEN_ENABLED")
events:RegisterUnitEvent("UNIT_SPELLCAST_INTERRUPTED", "player")
events:SetScript("OnEvent", function(self, event, arg1)
	if event == "ADDON_LOADED" then
		if arg1 ~= ADDON_NAME then return end
		self:UnregisterEvent("ADDON_LOADED")
		BookOfKnowledgeDB = BookOfKnowledgeDB or {}
		db = BookOfKnowledgeDB
		local addFilter = ChatFrame_AddMessageEventFilter or (ChatFrameUtil and ChatFrameUtil.AddMessageEventFilter)
		if addFilter then addFilter("CHAT_MSG_SYSTEM", HideAnswer) end
		CreateMinimapButton()
	elseif event == "CHAT_MSG_SYSTEM" then
		if IsOurs(arg1) then ReadAnswer(arg1) end
	elseif event == "UNIT_SPELLCAST_INTERRUPTED" then
		if castUntil then
			castUntil = nil
			notice = "The cast was interrupted."
			Refresh()
		end
	else
		Refresh()
	end
end)

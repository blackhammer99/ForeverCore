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
--   errors              -> [BOK]1:ERROR:text
--   add, all and attune first get [BOK]1:CAST:seconds: a cast starts, the new STATE comes when it is finished
-- The client does not let addons send chat in combat, so the book can be read in combat but not changed.
-- Written so far: the Attributes and Elements chapters.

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

local CHAPTERS = {
	{ name = "Attributes", open = true, text = "All of these are always active." },
	{ name = "Elements", open = true, text = "Only the attuned element is active." },
	{ name = "Sets",     text = "Item set bonuses will be collected here, piece by piece." },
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
	elseif kind == "ERROR" then
		notice = rest
	end
	Refresh()
end

local function HideAnswer(_, _, msg)
	return IsOurs(msg)
end

---------------------------------------------------------------------------------------------------- window

local function CreateTab(parent, index)
	local tab = CreateFrame("Button", nil, parent)
	tab:SetSize(226, 36)
	tab:SetPoint("TOPLEFT", parent, "TOPLEFT", 78 + (index - 1) * 234, -30)
	tab.art = tab:CreateTexture(nil, "BACKGROUND")
	tab.art:SetAllPoints()
	tab.label = Label(tab, 15, GOLD, "CENTER")
	tab.label:SetPoint("CENTER")
	tab:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
	tab:SetScript("OnClick", function()
		chapter = index
		notice = nil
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
	row.name = Label(row, 15, INK)
	row.name:SetPoint("LEFT", row.icon, "RIGHT", 10, 0)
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
		Send("attune " .. (selectedElement or 1))
		Refresh()
	end)
	frame.attune:SetPoint("TOPLEFT", 42, -161)
	frame.bagRows = {}
	for index = 1, #RANKS do frame.bagRows[index] = CreateBagRow(frame.right, index) end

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
		row.name:SetText(name .. "  x" .. count)
		row.add:SetText(count > 1 and "Add all" or "Add")
		row.add:SetEnabled(writable and not waitingSince)
	end

	window.attune:SetShown(chapter == 2)
	if chapter == 1 then
		local stat = STATS[selected]
		local scrollName = stat.scroll or stat.name
		right.title:SetText(stat.name)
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
		right.title:SetText(element.name .. " Resistance")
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
	if not InCombatLockdown() then Send("sync") end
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

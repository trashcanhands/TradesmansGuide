local guideFrame = CreateFrame("Frame", "GuideFrame", UIParent, "ButtonFrameTemplate")
guideFrame:SetWidth(1050)
guideFrame:SetHeight(800)
guideFrame:SetPoint("TOPLEFT", UIParent, "TOPLEFT", 16, -16)
guideFrame:SetPortraitToAsset("Interface\\AddOns\\TradeGuide\\icon")
guideFrame:SetTitle("TRADESMAN'S GUIDE")
guideFrame.Inset:ClearAllPoints()
guideFrame.Inset:SetPoint("TOPLEFT", guideFrame, "TOPLEFT", 150, -60)
guideFrame.Inset:SetPoint("BOTTOMRIGHT", guideFrame, "BOTTOMRIGHT", -6, 5)

TradeGuideDB = TradeGuideDB or {}

if TradeGuideDB.point then
    guideFrame:ClearAllPoints()
    guideFrame:SetPoint(TradeGuideDB.point.point, UIParent, TradeGuideDB.point.relativePoint, TradeGuideDB.point.x, TradeGuideDB.point.y)
end

guideFrame:Hide()
guideFrame:SetMovable(true)
guideFrame:EnableMouse(true)
guideFrame:SetClampedToScreen(true)
guideFrame:SetToplevel(true)
guideFrame:SetScript("OnShow", function(self)
    self:Raise()
end)
guideFrame:RegisterForDrag("LeftButton")
guideFrame:SetScript("OnDragStart", function()
    guideFrame:StartMoving()
end)
guideFrame:SetScript("OnDragStop", function()
    guideFrame:StopMovingOrSizing()
    local point, _, relativePoint, x, y = guideFrame:GetPoint()
    TradeGuideDB.point = { point = point, relativePoint = relativePoint, x = x, y = y }
end)

local headerZoneHeight = 62
local headerZone = CreateFrame("Frame", "GuideHeaderZone", guideFrame.Inset)
headerZone:SetPoint("TOPLEFT", guideFrame.Inset, "TOPLEFT", 4, -4)
headerZone:SetPoint("TOPRIGHT", guideFrame.Inset, "TOPRIGHT", -24, -4)
headerZone:SetHeight(headerZoneHeight)

local headerZoneBg = headerZone:CreateTexture(nil, "BACKGROUND")
headerZoneBg:SetColorTexture(0, 0, 0, 0.3)
headerZoneBg:SetAllPoints(headerZone)

local contentFrame = CreateFrame("ScrollFrame", "ProfGuideScrollFrame", guideFrame, "ScrollFrameTemplate")
contentFrame:SetPoint("TOPLEFT", headerZone, "BOTTOMLEFT", 0, 0)
contentFrame:SetPoint("BOTTOMRIGHT", guideFrame.Inset, "BOTTOMRIGHT", -24, 4)
contentFrame.ScrollBar:SetHideIfUnscrollable(true)

local contentChild = CreateFrame("Frame", "ProfGuideScrollChild", contentFrame)
contentChild:SetWidth(850)
contentChild:SetHeight(500)
contentFrame:SetScrollChild(contentChild)

local headerFont = _G["CombatLogFont"] and "CombatLogFont" or "GameFontNormalLarge"
local headerText = headerZone:CreateFontString(nil, "OVERLAY", headerFont)
headerText:SetPoint("TOP", headerZone, "TOP", 0, -6)
headerText:SetText("")

-- Store all text lines
local textLines = {}

local craftTabBarHeight = 28
local craftTabBar = CreateFrame("Frame", nil, headerZone)
craftTabBar:SetPoint("TOPLEFT", headerZone, "TOPLEFT", 0, -30)
craftTabBar:SetPoint("TOPRIGHT", headerZone, "TOPRIGHT", 0, -30)
craftTabBar:SetHeight(craftTabBarHeight)
craftTabBar:SetFrameLevel(headerZone:GetFrameLevel() + 10)
craftTabBar:Hide()

local craftTabBarBg = craftTabBar:CreateTexture(nil, "BACKGROUND")
craftTabBarBg:SetColorTexture(0, 0, 0, 0.5)
craftTabBarBg:SetAllPoints(craftTabBar)

local craftTabBarEdge = craftTabBar:CreateTexture(nil, "ARTWORK")
craftTabBarEdge:SetColorTexture(1, 0.82, 0, 0.5)
craftTabBarEdge:SetHeight(2)
craftTabBarEdge:SetPoint("BOTTOMLEFT", craftTabBar, "BOTTOMLEFT", 0, 0)
craftTabBarEdge:SetPoint("BOTTOMRIGHT", craftTabBar, "BOTTOMRIGHT", 0, 0)

local CRAFT_TABS = { "Overview", "Leveling", "Trainers", "Vendors", "Notes" }
local craftTabButtons = {}
for idx, label in ipairs(CRAFT_TABS) do
    local btn = CreateFrame("Button", nil, craftTabBar, "UIPanelButtonTemplate")
    btn:SetWidth(110)
    btn:SetHeight(24)
    btn:SetPoint("LEFT", craftTabBar, "LEFT", 6 + (idx - 1) * 114, 0)
    btn:SetText(label)
    craftTabButtons[idx] = btn
end

local craftCardFrames = {}
local bracketPillButtons = {}

-- Function to clear content
local function ClearContent()
    for i, line in ipairs(textLines) do
        line:Hide()
    end
    textLines = {}
    for _, card in ipairs(craftCardFrames) do
        card:Hide()
    end
    for _, pill in ipairs(bracketPillButtons) do
        pill:Hide()
    end
end

-- Helper function to display maps (handles both single and multi-tile)
-- Fits the image to its real aspect ratio and centers it in the canvas
-- instead of stretching it to fill the frame (the map .blp files here are
-- a fixed 2:1 aspect, but the canvas is a slightly different 824x349).
local function DisplayMap(mapFrame, mapData)
    -- Clear existing textures
    if mapFrame.textures then
        for i, tex in ipairs(mapFrame.textures) do
            tex:Hide()
        end
    end
    mapFrame.textures = {}
    local canvas = mapFrame.canvas or mapFrame
    local canvasW, canvasH = canvas:GetWidth(), canvas:GetHeight()

    local function FitSize(aspect)
        local tileW, tileH
        if canvasW / canvasH > aspect then
            tileH = canvasH
            tileW = tileH * aspect
        else
            tileW = canvasW
            tileH = tileW / aspect
        end
        return tileW, tileH
    end

    -- Check if multi-tile (table) or single (string)
    if type(mapData) == "table" and mapData.path then
        local tileW, tileH = FitSize(mapData.aspect or 2.0)
        local tile = canvas:CreateTexture(nil, "ARTWORK")
        tile:ClearAllPoints()
        tile:SetWidth(tileW)
        tile:SetHeight(tileH)
        tile:SetPoint("CENTER", canvas, "CENTER", 0, 0)
        tile:SetTexture(mapData.path)
        if mapData.texCoord then
            tile:SetTexCoord(mapData.texCoord[1], mapData.texCoord[2], mapData.texCoord[3], mapData.texCoord[4])
        end
        tile:Show()
        table.insert(mapFrame.textures, tile)
    elseif type(mapData) == "table" then
        -- Multi-tile map (each tile assumed square unless mapData.aspect is given)
        local totalW, totalH = FitSize(mapData.aspect or #mapData)
        local tileWidth = totalW / #mapData
        local startX = -totalW / 2

        for i, tilePath in ipairs(mapData) do
            local tile = canvas:CreateTexture(nil, "ARTWORK")
            tile:ClearAllPoints()
            tile:SetWidth(tileWidth)
            tile:SetHeight(totalH)
            tile:SetPoint("LEFT", canvas, "CENTER", startX + tileWidth * (i - 1), 0)
            tile:SetTexture(tilePath)
            tile:Show()
            table.insert(mapFrame.textures, tile)
        end
    else
        -- Single tile map (plain texture path string)
        local tileW, tileH = FitSize(1.0)
        local tile = canvas:CreateTexture(nil, "ARTWORK")
        tile:ClearAllPoints()
        tile:SetWidth(tileW)
        tile:SetHeight(tileH)
        tile:SetPoint("CENTER", canvas, "CENTER", 0, 0)
        tile:SetTexture(mapData)
        tile:Show()
        table.insert(mapFrame.textures, tile)
    end
end

local function IsSeparatorLine(text)
    return type(text) == "string" and text:match("^%-%-+$") ~= nil
end

local function IsRawBlockLabel(text)
    return text == "TRAIN:" or text == "ACQUIRE:" or text == "QUEST:"
end

local function IsChipLabelLine(text)
    if type(text) ~= "string" then
        return false
    end
    return text:match("^WHERE") ~= nil
        or text:match("^Vendors:$") ~= nil
        or text:match("^Vendors %(.-%):$") ~= nil
        or text:match("^Quest Giver:$") ~= nil
        or text:match("^Quest Giver %(.-%):$") ~= nil
        or text:match("^%a+ Trainers:$") ~= nil
        or text:match("^%a+ Trainers %(.-%):$") ~= nil
end

local TIER_WORDS = { "Apprentice", "Journeyman", "Expert", "Artisan", "Master" }

local function ExtractTierWord(line)
    for _, tier in ipairs(TIER_WORDS) do
        if line:find("|cFF1EFF00%[" .. tier .. "%s", 1) then
            return tier
        end
    end
    local spec = line:match("|cFF1EFF00%[(.-) Specialization%]")
    if spec then
        return spec
    end
    return nil
end

local function RelabelTrainerLabels(lines)
    local out = {}
    local blockType = nil
    local tier = nil

    for idx, line in ipairs(lines) do
        local isStr = type(line) == "string"

        if isStr and line == "TRAIN:" then
            blockType = "TRAIN"
            tier = nil
        elseif isStr and line == "ACQUIRE:" then
            blockType = "ACQUIRE"
            tier = nil
        elseif isStr and line == "QUEST:" then
            blockType = "QUEST"
            tier = nil
        elseif isStr and IsSeparatorLine(line) then
            blockType = nil
            tier = nil
        end

        if blockType == "TRAIN" and not tier and isStr then
            tier = ExtractTierWord(line)
        end

        if isStr and blockType and line:match("^WHERE") then
            local baseLabel = nil
            if blockType == "TRAIN" and tier then
                baseLabel = tier .. " Trainers"
            elseif blockType == "ACQUIRE" then
                baseLabel = "Vendors"
            elseif blockType == "QUEST" then
                baseLabel = "Quest Giver"
            end

            if baseLabel then
                local suffix = line:match("^WHERE%s*(%(.-%))")
                if suffix then
                    out[idx] = baseLabel .. " " .. suffix .. ":"
                else
                    out[idx] = baseLabel .. ":"
                end
            else
                out[idx] = line
            end
        else
            out[idx] = line
        end
    end

    return out
end

local function HexToRGB(hex)
    local r = tonumber(hex:sub(1, 2), 16) / 255
    local g = tonumber(hex:sub(3, 4), 16) / 255
    local b = tonumber(hex:sub(5, 6), 16) / 255
    return r, g, b
end

local WHERE_CHIP_PATTERN = "^%s*|cFF(%x%x%x%x%x%x)%[%a%]|r%s*|cFF33FF99%[([^%]]-)%]|r%s*/%s*|cFF33FF99%[([^%]]-)%]|r%s*$"
local WHERE_CHIP_PATTERN_NOFACTION = "^%s*|cFF33FF99%[([^%]]-)%]|r%s*/%s*|cFF33FF99%[([^%]]-)%]|r%s*$"
local EMBEDDED_CHIP_WITH_FACTION = "|cFF(%x%x%x%x%x%x)%[%a%]|r%s*|cFF33FF99%[([^%]]-)%]|r%s*/%s*|cFF33FF99%[([^%]]-)%]|r"
local EMBEDDED_CHIP_NO_FACTION = "|cFF33FF99%[([^%]]-)%]|r%s*/%s*|cFF33FF99%[([^%]]-)%]|r"

local function ExtractEmbeddedChips(text)
    local chips = {}
    local changed = true
    while changed do
        changed = false
        local s, e, color, name, loc = text:find(EMBEDDED_CHIP_WITH_FACTION)
        if s then
            table.insert(chips, { color = color, name = name, loc = loc })
            text = text:sub(1, s - 1) .. text:sub(e + 1)
            changed = true
        else
            local s2, e2, name2, loc2 = text:find(EMBEDDED_CHIP_NO_FACTION)
            if s2 then
                table.insert(chips, { color = "FFD700", name = name2, loc = loc2 })
                text = text:sub(1, s2 - 1) .. text:sub(e2 + 1)
                changed = true
            end
        end
    end
    text = text:gsub("%(%s*%)", "")
    text = text:gsub("%s%s+", " ")
    text = text:gsub("%s+$", "")
    return text, chips
end

local BRACKET_BANNER_MARKERS = { "Levels:", "Fishing:", "Cooking:", "Fishing Quest", "Cooking Quest" }

local function IsLevelsBannerStart(contentTable, i)
    local a, b, c = contentTable[i], contentTable[i + 1], contentTable[i + 2]
    if not (IsSeparatorLine(a) and IsSeparatorLine(c)) then
        return false
    end
    if type(b) ~= "string" or IsSeparatorLine(b) or b == "" then
        return false
    end
    for _, marker in ipairs(BRACKET_BANNER_MARKERS) do
        if b:find(marker, 1, true) then
            return true
        end
    end
    return false
end

local function IsAnyBannerStart(contentTable, i)
    local a, b, c = contentTable[i], contentTable[i + 1], contentTable[i + 2]
    if not (IsSeparatorLine(a) and IsSeparatorLine(c)) then
        return false
    end
    if type(b) ~= "string" or IsSeparatorLine(b) or b == "" then
        return false
    end
    return true
end

local function ExtractRangeAfter(clean, marker)
    local idx = clean:find(marker, 1, true)
    if not idx then
        return nil
    end
    local rest = clean:sub(idx + #marker)
    local lo, hi = rest:match("(%d+)%s*%-%s*(%d+)")
    if lo and hi then
        return lo .. "-" .. hi
    end
    local single = rest:match("(%d+)")
    if single then
        return single
    end
    return nil
end

local function ExtractLevelsRangeLabel(bannerText)
    local clean = bannerText:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")

    local fishingRange = ExtractRangeAfter(clean, "Fishing:")
    local cookingRange = ExtractRangeAfter(clean, "Cooking:")

    if fishingRange and cookingRange then
        return "F " .. fishingRange .. " / C " .. cookingRange
    elseif fishingRange then
        return "Fishing " .. fishingRange
    elseif cookingRange then
        return "Cooking " .. cookingRange
    end

    if clean:find("Fishing Quest", 1, true) then
        return "Fishing Quest"
    end
    if clean:find("Cooking Quest", 1, true) then
        return "Cooking Quest"
    end

    local lo, hi = clean:match("(%d+)%s*%-%s*(%d+)")
    if lo and hi then
        return "Levels " .. lo .. "-" .. hi
    end
    local single = clean:match("(%d+)")
    if single then
        return "Level " .. single
    end
    return "Levels"
end

local function SplitLeadingInlineTrainerBlock(craftLines)
    local idx = 1
    local n = #craftLines
    while idx <= n do
        local line = craftLines[idx]
        if line == "TRAIN:" then
            break
        elseif line == "" or IsSeparatorLine(line) or (type(line) == "string" and line:find("VERIFIED", 1, true)) then
            idx = idx + 1
        else
            return nil, craftLines
        end
    end
    if idx > n or craftLines[idx] ~= "TRAIN:" then
        return nil, craftLines
    end

    local closeIdx = nil
    for j = idx + 1, n do
        if IsSeparatorLine(craftLines[j]) then
            closeIdx = j
            break
        end
    end
    if not closeIdx then
        return nil, craftLines
    end

    local trainerLines = {}
    for i = idx, closeIdx - 1 do
        table.insert(trainerLines, craftLines[i])
    end

    local rest = {}
    local r = closeIdx + 1
    while craftLines[r] == "" do
        r = r + 1
    end
    for i = r, n do
        table.insert(rest, craftLines[i])
    end

    return trainerLines, rest
end

local function ComputeCraftStructure(contentTable)
    local total = #contentTable
    local bannerStarts = {}
    for i = 1, total do
        if IsLevelsBannerStart(contentTable, i) then
            table.insert(bannerStarts, i)
        end
    end

    if #bannerStarts == 0 then
        return nil
    end

    local trainerBlockFor = {}
    for i = 1, total do
        if contentTable[i] == "TRAIN:" then
            local closeIdx = nil
            for j = i + 1, total do
                if IsSeparatorLine(contentTable[j]) then
                    closeIdx = j
                    break
                end
            end
            if closeIdx then
                local d = closeIdx + 1
                while contentTable[d] == "" do
                    d = d + 1
                end
                for _, b in ipairs(bannerStarts) do
                    if d == b then
                        trainerBlockFor[b] = { startIdx = i - 1, trainIdx = i, closeIdx = closeIdx }
                    end
                end
            end
        end
    end

    for _, b in ipairs(bannerStarts) do
        local tb = trainerBlockFor[b]
        if tb then
            local blocks = { { trainIdx = tb.trainIdx, closeIdx = tb.closeIdx } }
            local s = tb.startIdx
            while s >= 1 and IsSeparatorLine(contentTable[s]) do
                local j = s - 1
                while j >= 1 and contentTable[j] ~= "TRAIN:" and not IsSeparatorLine(contentTable[j]) do
                    j = j - 1
                end
                if j >= 2 and contentTable[j] == "TRAIN:" and IsSeparatorLine(contentTable[j - 1]) then
                    table.insert(blocks, 1, { trainIdx = j, closeIdx = s })
                    s = j - 1
                else
                    break
                end
            end
            tb.blocks = blocks
            tb.startIdx = s
        end
    end

    local overviewEnd
    if trainerBlockFor[bannerStarts[1]] then
        overviewEnd = trainerBlockFor[bannerStarts[1]].startIdx - 1
    else
        overviewEnd = bannerStarts[1] - 1
    end

    local back = overviewEnd
    while contentTable[back] == "" do
        back = back - 1
    end
    if back >= 3 and IsAnyBannerStart(contentTable, back - 2) then
        overviewEnd = back - 3
    end

    local overview = {}
    for i = 1, overviewEnd do
        table.insert(overview, contentTable[i])
    end

    local brackets = {}
    for k, b in ipairs(bannerStarts) do
        local tb = trainerBlockFor[b]
        local trainerLines = {}
        if tb then
            for bi, blk in ipairs(tb.blocks) do
                if bi > 1 then
                    table.insert(trainerLines, "")
                end
                for i = blk.trainIdx, blk.closeIdx - 1 do
                    table.insert(trainerLines, contentTable[i])
                end
            end
        end

        local craftStart = b + 3
        while contentTable[craftStart] == "" do
            craftStart = craftStart + 1
        end

        local nextBoundary = bannerStarts[k + 1]
        if nextBoundary and trainerBlockFor[nextBoundary] then
            nextBoundary = trainerBlockFor[nextBoundary].startIdx
        end
        local craftEnd = (nextBoundary or (total + 1)) - 1
        while craftEnd >= craftStart and (contentTable[craftEnd] == "" or IsSeparatorLine(contentTable[craftEnd])) do
            craftEnd = craftEnd - 1
        end

        local craftLines = {}
        for i = craftStart, craftEnd do
            table.insert(craftLines, contentTable[i])
        end

        if not tb then
            local inlineTrainer, rest = SplitLeadingInlineTrainerBlock(craftLines)
            if inlineTrainer then
                trainerLines = inlineTrainer
                craftLines = rest
            end
        end

        table.insert(brackets, {
            label = ExtractLevelsRangeLabel(contentTable[b + 1]),
            trainerLines = RelabelTrainerLabels(trainerLines),
            craftLines = RelabelTrainerLabels(craftLines),
        })
    end

    return { overview = overview, brackets = brackets }
end

local PLANS_CARD_PATTERN = "^|cFF1EFF00%[Plans: [^%]]+%]|r %(skill [%d%-]+%)$"

local function IsCardStartLine(l)
    return type(l) == "string" and (l:match("^Craft:") ~= nil or l:match(PLANS_CARD_PATTERN) ~= nil)
end

local function NormalizeCraftLines(lines)
    local out = {}
    for _, line in ipairs(lines) do
        if type(line) ~= "string" then
            table.insert(out, line)
        else
            local rest = line:match("^%s+(.*)$")
            if rest and (rest:match("^Craft:") or rest:match("^Requires:") or rest:match("^NOTE:")
                or rest:match("^Dropped by") or rest == "or" or rest:match("^then")
                or rest:match("^%[%d+%-%d+%]") or rest:match("^%[|cFF%x%x%x%x%x%x")) then
                line = rest
            end
            local range, craft = line:match("^%[(%d+%-%d+)%]%s+(Craft:.*)$")
            if range then
                table.insert(out, "[|cFF33FFFF" .. range .. "|r]")
                table.insert(out, craft)
            else
                table.insert(out, line)
            end
        end
    end
    return out
end

local function ParseLevelingBlocks(lines)
    lines = NormalizeCraftLines(lines)
    local blocks = {}
    local i = 1
    local n = #lines
    local pendingSubrange = nil
    local plainBuf = {}
    local plainChips = {}
    local plainNotes = {}
    local plainInNote = false

    local function flushPlain()
        while #plainBuf > 0 and plainBuf[#plainBuf] == "" do
            table.remove(plainBuf)
        end
        while #plainBuf > 0 and plainBuf[1] == "" do
            table.remove(plainBuf, 1)
        end
        if #plainBuf > 0 or #plainChips > 0 or #plainNotes > 0 then
            table.insert(blocks, {
                type = "plain",
                lines = plainBuf,
                chips = (#plainChips > 0) and plainChips or nil,
                notes = (#plainNotes > 0) and plainNotes or nil,
            })
        end
        plainBuf = {}
        plainChips = {}
        plainNotes = {}
        plainInNote = false
    end

    local function isStopLine(l)
        return l == nil or l == "" or l:match("^NOTE:") or IsCardStartLine(l)
            or l == "OR" or l == "or" or l:match("^then") or l:match("^%[|cFF%x%x%x%x%x%x")
    end

    while i <= n do
        local line = lines[i]
        if type(line) == "string" and line:match("^%[|cFF%x%x%x%x%x%x.-|r%]$") then
            pendingSubrange = line:match("^%[|cFF%x%x%x%x%x%x(.-)|r%]$")
            i = i + 1
        elseif IsCardStartLine(line) then
            flushPlain()
            local card = { type = "card", subrange = pendingSubrange, title = line }
            pendingSubrange = nil
            i = i + 1

            local function gatherField(text)
                local chips = {}
                while not isStopLine(lines[i]) do
                    local color, name, loc = lines[i]:match(WHERE_CHIP_PATTERN)
                    if color then
                        table.insert(chips, { color = color, name = name, loc = loc })
                    else
                        local name2, loc2 = lines[i]:match(WHERE_CHIP_PATTERN_NOFACTION)
                        if name2 then
                            table.insert(chips, { color = "FFD700", name = name2, loc = loc2 })
                        else
                            local cleaned, embedded = ExtractEmbeddedChips(lines[i])
                            for _, c in ipairs(embedded) do
                                table.insert(chips, c)
                            end
                            if cleaned ~= "" then
                                text = text .. " " .. cleaned
                            end
                        end
                    end
                    i = i + 1
                end
                return text, chips
            end

            if lines[i] and (lines[i]:match("^Requires:") or lines[i]:match("^Dropped by")) then
                local req, initChips = ExtractEmbeddedChips(lines[i])
                i = i + 1
                local reqChips
                req, reqChips = gatherField(req)
                for _, c in ipairs(initChips) do
                    table.insert(reqChips, c)
                end
                card.req = req
                if #reqChips > 0 then
                    card.chips = reqChips
                end
            end
            local function consumeNotes()
                while lines[i] and lines[i]:match("^NOTE:") do
                    local note, initChips = ExtractEmbeddedChips(lines[i])
                    i = i + 1
                    local noteChips
                    note, noteChips = gatherField(note)
                    for _, c in ipairs(initChips) do
                        table.insert(noteChips, c)
                    end
                    if #noteChips > 0 then
                        card.chips = card.chips or {}
                        for _, c in ipairs(noteChips) do
                            table.insert(card.chips, c)
                        end
                    end
                    card.note = card.note and (card.note .. "  " .. note) or note
                end
            end

            consumeNotes()
            while lines[i] == "" and type(lines[i + 1]) == "string" and lines[i + 1]:match("^NOTE:") do
                i = i + 1
                consumeNotes()
            end

            table.insert(blocks, card)
        else
            if type(line) ~= "string" then
                table.insert(plainBuf, line)
            elseif line == "TRAIN:" or line == "ACQUIRE:" or line == "QUEST:" or IsSeparatorLine(line) then
            else
                local targetBuf
                if line == "" then
                    targetBuf = plainBuf
                    plainInNote = false
                else
                    if line:match("^NOTE:") then
                        plainInNote = true
                    end
                    targetBuf = plainInNote and plainNotes or plainBuf
                end
                local color, name, loc = line:match(WHERE_CHIP_PATTERN)
                if color then
                    table.insert(plainChips, { color = color, name = name, loc = loc })
                else
                    local name2, loc2 = line:match(WHERE_CHIP_PATTERN_NOFACTION)
                    if name2 then
                        table.insert(plainChips, { color = "FFD700", name = name2, loc = loc2 })
                    else
                        local cleaned, embedded = ExtractEmbeddedChips(line)
                        for _, c in ipairs(embedded) do
                            table.insert(plainChips, c)
                        end
                        if cleaned ~= "" then
                            table.insert(targetBuf, cleaned)
                        elseif #embedded == 0 then
                            table.insert(targetBuf, line)
                        end
                    end
                end
            end
            i = i + 1
        end
    end
    flushPlain()
    return blocks
end

local function DisplayContent(contentTable, professionData, topOffset, leftMargin)
    ClearContent()

    -- Set header if it exists
    if professionData.headerText then
        headerText:SetText(professionData.headerText)
        headerText:Show()
    else
        headerText:Hide()
    end

    leftMargin = leftMargin or 10
    local contentWidth = 840 - leftMargin

    local yOffset = topOffset or -14
    local i = 1
    local total = #contentTable
    while i <= total do
        local text = contentTable[i]
        local nextLine = contentTable[i + 1]
        local afterNext = contentTable[i + 2]
        local isBanner = IsSeparatorLine(text) and IsSeparatorLine(afterNext)
            and type(nextLine) == "string" and nextLine ~= "" and not IsSeparatorLine(nextLine)

        if isBanner then
            local barHeight = 22
            yOffset = yOffset - 8

            local bar = contentChild:CreateTexture(nil, "BACKGROUND")
            bar:SetColorTexture(0, 0, 0, 0.45)
            bar:SetPoint("TOPLEFT", contentChild, "TOPLEFT", leftMargin, yOffset)
            bar:SetWidth(contentWidth)
            bar:SetHeight(barHeight)
            table.insert(textLines, bar)

            local topBorder = contentChild:CreateTexture(nil, "ARTWORK")
            topBorder:SetColorTexture(1, 0.82, 0, 0.7)
            topBorder:SetPoint("BOTTOMLEFT", bar, "TOPLEFT", 0, 0)
            topBorder:SetWidth(contentWidth)
            topBorder:SetHeight(2)
            table.insert(textLines, topBorder)

            local bottomBorder = contentChild:CreateTexture(nil, "ARTWORK")
            bottomBorder:SetColorTexture(1, 0.82, 0, 0.7)
            bottomBorder:SetPoint("TOPLEFT", bar, "BOTTOMLEFT", 0, 0)
            bottomBorder:SetWidth(contentWidth)
            bottomBorder:SetHeight(2)
            table.insert(textLines, bottomBorder)

            local label = contentChild:CreateFontString(nil, "OVERLAY", "GameFontNormal")
            label:SetPoint("LEFT", bar, "LEFT", 8, 0)
            label:SetText(nextLine)
            label:SetTextColor(1, 1, 1)
            label:Show()
            table.insert(textLines, label)

            yOffset = yOffset - barHeight - 6
            i = i + 3
        elseif IsSeparatorLine(text) then
            local rule = contentChild:CreateTexture(nil, "ARTWORK")
            rule:SetColorTexture(1, 0.82, 0, 0.6)
            rule:SetPoint("TOPLEFT", contentChild, "TOPLEFT", leftMargin, yOffset - 6)
            rule:SetWidth(contentWidth)
            rule:SetHeight(2)
            table.insert(textLines, rule)

            yOffset = yOffset - 13
            i = i + 1
        elseif IsRawBlockLabel(text) then
            i = i + 1
        elseif IsChipLabelLine(text) then
            yOffset = yOffset - 6

            local label = contentChild:CreateFontString(nil, "OVERLAY", "GameFontNormal")
            label:SetPoint("TOPLEFT", contentChild, "TOPLEFT", leftMargin, yOffset)
            label:SetWidth(contentWidth)
            label:SetJustifyH("LEFT")
            label:SetText(text)
            label:SetTextColor(1, 0.82, 0)
            label:Show()
            table.insert(textLines, label)

            local labelHeight = label:GetStringHeight()
            if labelHeight < 15 then
                labelHeight = 15
            end

            local labelWidth = label:GetStringWidth()
            if labelWidth > contentWidth then
                labelWidth = contentWidth
            end
            local labelRule = contentChild:CreateTexture(nil, "ARTWORK")
            labelRule:SetColorTexture(1, 0.82, 0, 0.6)
            labelRule:SetPoint("TOPLEFT", label, "BOTTOMLEFT", 0, -1)
            labelRule:SetWidth(labelWidth)
            labelRule:SetHeight(2)
            table.insert(textLines, labelRule)

            yOffset = yOffset - labelHeight - 5
            i = i + 1

            local chips = {}
            while i <= total do
                local candidate = contentTable[i]
                if candidate == "" then
                    i = i + 1
                else
                    local color, name, loc = candidate:match(WHERE_CHIP_PATTERN)
                    if color then
                        table.insert(chips, { color = color, name = name, loc = loc })
                        i = i + 1
                    else
                        break
                    end
                end
            end

            if #chips > 0 then
                local rowHeight = 22
                local gap = 6
                local xCursor = leftMargin
                local rowY = yOffset - 4
                local maxX = leftMargin + contentWidth

                for _, chip in ipairs(chips) do
                    local r, g, b = HexToRGB(chip.color)
                    local chipText = (chip.loc and chip.loc ~= "") and (chip.name .. "  -  " .. chip.loc) or chip.name

                    local textFS = contentChild:CreateFontString(nil, "OVERLAY", "GameFontNormal")
                    textFS:SetText(chipText)
                    textFS:SetTextColor(1, 1, 1)
                    local textWidth = textFS:GetStringWidth()
                    local chipWidth = textWidth + 16

                    if xCursor + chipWidth > maxX and xCursor > leftMargin then
                        xCursor = leftMargin
                        rowY = rowY - (rowHeight + 4)
                    end

                    local chipBg = contentChild:CreateTexture(nil, "BACKGROUND")
                    chipBg:SetColorTexture(0, 0, 0, 0.4)
                    chipBg:SetPoint("TOPLEFT", contentChild, "TOPLEFT", xCursor, rowY)
                    chipBg:SetWidth(chipWidth)
                    chipBg:SetHeight(rowHeight)
                    table.insert(textLines, chipBg)

                    local edgeTop = contentChild:CreateTexture(nil, "ARTWORK")
                    edgeTop:SetColorTexture(r, g, b, 0.9)
                    edgeTop:SetPoint("TOPLEFT", chipBg, "TOPLEFT", 0, 0)
                    edgeTop:SetWidth(chipWidth)
                    edgeTop:SetHeight(2)
                    table.insert(textLines, edgeTop)

                    local edgeBottom = contentChild:CreateTexture(nil, "ARTWORK")
                    edgeBottom:SetColorTexture(r, g, b, 0.9)
                    edgeBottom:SetPoint("BOTTOMLEFT", chipBg, "BOTTOMLEFT", 0, 0)
                    edgeBottom:SetWidth(chipWidth)
                    edgeBottom:SetHeight(2)
                    table.insert(textLines, edgeBottom)

                    local edgeLeft = contentChild:CreateTexture(nil, "ARTWORK")
                    edgeLeft:SetColorTexture(r, g, b, 0.9)
                    edgeLeft:SetPoint("TOPLEFT", chipBg, "TOPLEFT", 0, 0)
                    edgeLeft:SetWidth(2)
                    edgeLeft:SetHeight(rowHeight)
                    table.insert(textLines, edgeLeft)

                    local edgeRight = contentChild:CreateTexture(nil, "ARTWORK")
                    edgeRight:SetColorTexture(r, g, b, 0.9)
                    edgeRight:SetPoint("TOPRIGHT", chipBg, "TOPRIGHT", 0, 0)
                    edgeRight:SetWidth(2)
                    edgeRight:SetHeight(rowHeight)
                    table.insert(textLines, edgeRight)

                    textFS:ClearAllPoints()
                    textFS:SetPoint("CENTER", chipBg, "CENTER", 0, 0)
                    textFS:Show()
                    table.insert(textLines, textFS)

                    xCursor = xCursor + chipWidth + gap
                end

                yOffset = rowY - rowHeight - 6
            end
        else
            local line = contentChild:CreateFontString(nil, "OVERLAY", "GameFontNormal")
            line:SetPoint("TOPLEFT", contentChild, "TOPLEFT", leftMargin, yOffset)
            line:SetWidth(contentWidth)
            line:SetJustifyH("LEFT")
            line:SetText(text)
            line:SetTextColor(1, 1, 0.6)
            line:Show()

            table.insert(textLines, line)
            local lineHeight = line:GetStringHeight()
            local minHeight = 15
            if text == "" then
                minHeight = 24
            end
            if lineHeight < minHeight then
                lineHeight = minHeight
            end
            yOffset = yOffset - lineHeight
            i = i + 1
        end
    end

    contentChild:SetHeight(math.abs(yOffset) + 20)
    contentFrame:UpdateScrollChildRect()
end

local gatherGuides = {}

local function ParseGatheringTitle(title)
    if type(title) ~= "string" then
        return title, nil, nil
    end
    local label = title:match("%[(.-)%]")
    if not label then
        label = title:match("^(.-)%s*|c%x%x%x%x%x%x%x%x") or title
        label = label:gsub("%s+$", "")
        if label == "" then
            label = title
        end
    end
    local color, text = title:match("|c(%x%x%x%x%x%x%x%x)(.-)|r")
    return label, text, color
end

local function SplitDescLines(desc)
    local t = {}
    for line in (desc .. "\n"):gmatch("(.-)\n") do
        table.insert(t, line)
    end
    return t
end

local function StripNamedBlock(lines, markerPattern)
    local out = {}
    local skipping = false
    for _, line in ipairs(lines) do
        if not skipping and line:match(markerPattern) then
            skipping = true
        elseif skipping and line:match("^%-%-%-%-%-%-%-%-%-%-+$") then
            skipping = false
        elseif not skipping then
            table.insert(out, line)
        end
    end
    return out
end

local function ExtractNamedBlock(lines, markerPattern)
    local out = {}
    local capturing = false
    for _, line in ipairs(lines) do
        if not capturing and line:match(markerPattern) then
            capturing = true
        elseif capturing and line:match("^%-%-%-%-%-%-%-%-%-%-+$") then
            capturing = false
        elseif capturing then
            table.insert(out, line)
        end
    end
    while #out > 0 and out[#out] == "" do
        table.remove(out)
    end
    while #out > 0 and out[1] == "" do
        table.remove(out, 1)
    end
    return table.concat(out, "\n")
end

local function IsWhereChipLine(line)
    local color, name, loc = line:match(WHERE_CHIP_PATTERN)
    if color then
        return true
    end
    local name2, loc2 = line:match(WHERE_CHIP_PATTERN_NOFACTION)
    return name2 ~= nil
end

local function StripChipLines(lines)
    local out = {}
    local lastWasChip = false
    for _, line in ipairs(lines) do
        if IsWhereChipLine(line) then
            lastWasChip = true
        elseif line == "" and lastWasChip then
            -- drop the blank spacer line that separated faction groups
        else
            lastWasChip = false
            table.insert(out, line)
        end
    end
    return out
end

local function BuildGatheringNotes(desc)
    if type(desc) ~= "string" then
        return ""
    end
    local lines = SplitDescLines(desc)
    lines = StripNamedBlock(lines, "^Herb List:")
    lines = StripNamedBlock(lines, "^Ore List:")
    lines = StripNamedBlock(lines, "^Skin List:")
    lines = StripNamedBlock(lines, "^ZONE OPTIONS:")
    lines = StripNamedBlock(lines, "^ZONE:")
    lines = StripChipLines(lines)
    while #lines > 0 and (lines[#lines] == "" or lines[#lines]:match("^%-%-%-%-%-%-%-%-%-%-+$")) do
        table.remove(lines)
    end
    while #lines > 0 and (lines[1] == "" or lines[1]:match("^%-%-%-%-%-%-%-%-%-%-+$")) do
        table.remove(lines, 1)
    end
    return table.concat(lines, "\n")
end

local function ExtractGatheringZoneOptions(desc)
    if type(desc) ~= "string" then
        return ""
    end
    local lines = SplitDescLines(desc)
    local text = ExtractNamedBlock(lines, "^ZONE OPTIONS:")
    if text == "" then
        text = ExtractNamedBlock(lines, "^ZONE:")
    end
    return text
end

local function ExtractChipSegments(lines)
    local segments = {}
    local textBuf = {}

    local function flushText()
        while #textBuf > 0 and textBuf[#textBuf] == "" do
            table.remove(textBuf)
        end
        while #textBuf > 0 and textBuf[1] == "" do
            table.remove(textBuf, 1)
        end
        if #textBuf > 0 then
            table.insert(segments, { kind = "text", text = table.concat(textBuf, "\n") })
        end
        textBuf = {}
    end

    local currentChips = nil

    local function flushChips()
        if currentChips and #currentChips > 0 then
            table.insert(segments, { kind = "chips", chips = currentChips })
        end
        currentChips = nil
    end

    for _, line in ipairs(lines) do
        if line:match("^%-%-%-%-%-%-%-%-%-%-+$") then
            flushChips()
        else
            local color, name, loc = line:match(WHERE_CHIP_PATTERN)
            local isChip = color ~= nil
            if not isChip then
                local name2, loc2 = line:match(WHERE_CHIP_PATTERN_NOFACTION)
                if name2 then
                    isChip, color, name, loc = true, "FFD700", name2, loc2
                end
            end

            if isChip then
                if not currentChips then
                    flushText()
                    currentChips = {}
                end
                table.insert(currentChips, { color = color, name = name, loc = loc })
            elseif line == "" and currentChips then
                table.insert(currentChips, { blank = true })
            else
                flushChips()
                table.insert(textBuf, line)
            end
        end
    end
    flushChips()
    flushText()

    return segments
end

local function ExtractApprenticeChips(bracketOneDescription)
    if type(bracketOneDescription) ~= "string" then
        return {}
    end
    local lines = SplitDescLines(bracketOneDescription)
    local appText = ExtractNamedBlock(lines, "^TRAIN:.*Apprentice")
    local appLines = SplitDescLines(appText)
    local segs = ExtractChipSegments(appLines)
    local chips = {}
    for _, seg in ipairs(segs) do
        if seg.kind == "chips" then
            for _, c in ipairs(seg.chips) do
                table.insert(chips, c)
            end
        end
    end
    return chips
end

local function RenderPillRow(pool, items, activeIndex, x, y, width)
    for _, pill in ipairs(pool) do
        pill:Hide()
    end

    local gap = 6
    local curX = x
    local curY = y
    local usedRow = false

    for idx, item in ipairs(items) do
        local pill = pool[idx]
        if not pill then
            pill = CreateFrame("Button", nil, contentChild, "UIPanelButtonTemplate")
            pool[idx] = pill
        end

        pill:SetHeight(22)
        pill:SetText(item.label)
        local fs = pill:GetFontString()
        local textWidth = 60
        if fs then
            fs:SetWordWrap(false)
            textWidth = fs:GetStringWidth()
        end
        local pillWidth = math.min(width, math.max(60, textWidth + 24))
        pill:SetWidth(pillWidth)

        if usedRow and curX + pillWidth > x + width then
            curX = x
            curY = curY - 28
        end
        usedRow = true

        pill:ClearAllPoints()
        pill:SetPoint("TOPLEFT", contentChild, "TOPLEFT", curX, curY)
        pill:SetScript("OnClick", item.onClick)

        if idx == activeIndex then
            pill:LockHighlight()
        else
            pill:UnlockHighlight()
        end

        pill:Show()
        curX = curX + pillWidth + gap
    end

    return curY - 28
end

local function BuildMaterialCard(pool, index, x, y, width, matData, skillLabel)
    local card = pool[index]
    if not card then
        card = CreateFrame("Frame", nil, contentChild)

        local bg = card:CreateTexture(nil, "BACKGROUND")
        bg:SetColorTexture(1, 1, 1, 0.05)
        bg:SetAllPoints(card)

        local icon = card:CreateTexture(nil, "ARTWORK")
        icon:SetWidth(24)
        icon:SetHeight(24)
        icon:SetPoint("TOPLEFT", card, "TOPLEFT", 6, -5)

        local name = card:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        name:SetJustifyH("LEFT")
        name:SetTextColor(1, 1, 1)
        name:SetPoint("TOPLEFT", card, "TOPLEFT", 36, -4)
        name:SetPoint("TOPRIGHT", card, "TOPRIGHT", -6, -4)
        name:SetWordWrap(false)

        local level = card:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        level:SetJustifyH("LEFT")
        level:SetTextColor(0.72, 0.68, 0.48)
        level:SetPoint("TOPLEFT", card, "TOPLEFT", 36, -18)

        card.icon = icon
        card.name = name
        card.level = level
        pool[index] = card
    end

    card:ClearAllPoints()
    card:SetPoint("TOPLEFT", contentChild, "TOPLEFT", x, y)
    card:SetWidth(width)
    card:SetHeight(32)

    local iconPath = ItemIcons and ItemIcons[matData.name]
    if iconPath then
        card.icon:SetVertexColor(1, 1, 1, 1)
        card.icon:SetTexture("Interface\\Icons\\" .. iconPath)
    else
        card.icon:SetColorTexture(0.22, 0.18, 0.1, 0.9)
    end

    card.name:SetText(matData.name)
    if matData.level then
        card.level:SetText((skillLabel or "Skill") .. " " .. matData.level)
        card.level:Show()
    else
        card.level:Hide()
    end

    card:Show()
    return card
end

local function RenderMaterialGrid(pool, materials, x, y, width, skillLabel)
    for _, card in ipairs(pool) do
        card:Hide()
    end

    local cardWidth = 196
    local cardHeight = 32
    local gapX = 6
    local gapY = 6
    local perRow = math.max(1, math.floor((width + gapX) / (cardWidth + gapX)))

    local curX, curY = x, y
    local col = 0
    for idx, mat in ipairs(materials) do
        BuildMaterialCard(pool, idx, curX, curY, cardWidth, mat, skillLabel)
        col = col + 1
        if col >= perRow then
            col = 0
            curX = x
            curY = curY - cardHeight - gapY
        else
            curX = curX + cardWidth + gapX
        end
    end
    if col > 0 then
        curY = curY - cardHeight - gapY
    end

    return curY
end

local function BuildChipWidget(pool, index)
    local chip = pool[index]
    if not chip then
        chip = CreateFrame("Frame", nil, contentChild)

        local bg = chip:CreateTexture(nil, "BACKGROUND")
        bg:SetColorTexture(0, 0, 0, 0.4)
        bg:SetAllPoints(chip)

        local edgeTop = chip:CreateTexture(nil, "ARTWORK")
        edgeTop:SetHeight(2)
        edgeTop:SetPoint("TOPLEFT", chip, "TOPLEFT", 0, 0)
        edgeTop:SetPoint("TOPRIGHT", chip, "TOPRIGHT", 0, 0)

        local edgeBottom = chip:CreateTexture(nil, "ARTWORK")
        edgeBottom:SetHeight(2)
        edgeBottom:SetPoint("BOTTOMLEFT", chip, "BOTTOMLEFT", 0, 0)
        edgeBottom:SetPoint("BOTTOMRIGHT", chip, "BOTTOMRIGHT", 0, 0)

        local edgeLeft = chip:CreateTexture(nil, "ARTWORK")
        edgeLeft:SetWidth(2)
        edgeLeft:SetPoint("TOPLEFT", chip, "TOPLEFT", 0, 0)
        edgeLeft:SetPoint("BOTTOMLEFT", chip, "BOTTOMLEFT", 0, 0)

        local edgeRight = chip:CreateTexture(nil, "ARTWORK")
        edgeRight:SetWidth(2)
        edgeRight:SetPoint("TOPRIGHT", chip, "TOPRIGHT", 0, 0)
        edgeRight:SetPoint("BOTTOMRIGHT", chip, "BOTTOMRIGHT", 0, 0)

        local text = chip:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        text:SetTextColor(1, 1, 1)

        chip.edgeTop = edgeTop
        chip.edgeBottom = edgeBottom
        chip.edgeLeft = edgeLeft
        chip.edgeRight = edgeRight
        chip.text = text
        pool[index] = chip
    end
    return chip
end

-- Pooled chip grid for Trainers-page NPC lists. Unlike DisplayContent's
-- inline chip rendering (which creates fresh widgets every call and relies
-- on ClearContent() to clean them up), this draws from a shared pool keyed
-- by a running startIndex, since the Gathering tab's ShowSection() redraws
-- repeatedly without an intervening ClearContent().
local function RenderChipGrid(pool, startIndex, chips, x, y, width)
    local gap = 6
    local rowHeight = 22
    local curX, curY = x, y
    local idx = startIndex

    for _, chipData in ipairs(chips) do
        if chipData.blank then
            curX = x
            curY = curY - (rowHeight + 4)
        else
            local chip = BuildChipWidget(pool, idx)

            local r, g, b = HexToRGB(chipData.color)
            chip.edgeTop:SetColorTexture(r, g, b, 0.9)
            chip.edgeBottom:SetColorTexture(r, g, b, 0.9)
            chip.edgeLeft:SetColorTexture(r, g, b, 0.9)
            chip.edgeRight:SetColorTexture(r, g, b, 0.9)

            local chipText = (chipData.loc and chipData.loc ~= "") and (chipData.name .. "  -  " .. chipData.loc) or chipData.name
            chip.text:SetText(chipText)
            local textWidth = chip.text:GetStringWidth()
            local chipWidth = textWidth + 16

            if curX > x and curX + chipWidth > x + width then
                curX = x
                curY = curY - (rowHeight + 4)
            end

            chip:ClearAllPoints()
            chip:SetPoint("TOPLEFT", contentChild, "TOPLEFT", curX, curY)
            chip:SetWidth(chipWidth)
            chip:SetHeight(rowHeight)
            chip.text:ClearAllPoints()
            chip.text:SetPoint("CENTER", chip, "CENTER", 0, 0)
            chip:Show()

            curX = curX + chipWidth + gap
            idx = idx + 1
        end
    end

    return idx, curY - (rowHeight + 4)
end

local function ClearAllGathering()
    for _, guide in ipairs(gatherGuides) do
        guide.clear()
    end
end

local function NewGatheringGuide(globalName, layout)
    local ui = {
        mapFrame = nil,
        bracketTabPool = {},
        zonePillPool = {},
        materialCardPool = {},
        trainerTextPool = {},
        trainerChipPool = {},
        navButtons = {},
        currentSection = 1
    }
    local guide = { ui = ui }

    function guide.clear()
        if ui.verifiedText then
            ui.verifiedText:Hide()
        end
        if ui.notesFrame then
            ui.notesFrame:Hide()
        end
        if ui.zoneNoteText then
            ui.zoneNoteText:Hide()
        end
        if ui.mapFrame then
            ui.mapFrame:Hide()
        end
        if ui.sectionIndicator then
            ui.sectionIndicator:Hide()
        end
        for _, pill in ipairs(ui.bracketTabPool) do
            pill:Hide()
        end
        for _, pill in ipairs(ui.zonePillPool) do
            pill:Hide()
        end
        for _, card in ipairs(ui.materialCardPool) do
            card:Hide()
        end
        for _, text in ipairs(ui.trainerTextPool) do
            text:Hide()
        end
        for _, chip in ipairs(ui.trainerChipPool) do
            chip:Hide()
        end
        for _, btn in ipairs(ui.navButtons) do
            btn:Hide()
        end
    end

    local function ShowMap(mapData)
        local height = layout.mapHeight
        if type(mapData) == "table" and mapData.aspect then
            height = math.floor(824 / mapData.aspect) + 6
        end
        ui.mapFrame:SetHeight(height)
        ui.mapFrame.canvas:SetHeight(height - 6)
        DisplayMap(ui.mapFrame, mapData)
        contentChild:SetHeight(math.abs(ui.mapTop) + height + 20)
        contentFrame:UpdateScrollChildRect()
    end

    local function ShowSection(sectionIndex)
        local data = _G[globalName]
        if not data or not data.sections then
            return
        end

        local section = data.sections[sectionIndex]
        if not section then
            return
        end

        ui.currentSection = sectionIndex
        ui.activeZoneIndex = 1

        local tabItems = {}
        for idx, sec in ipairs(data.sections) do
            local label = ParseGatheringTitle(sec.title)
            table.insert(tabItems, {
                label = label,
                onClick = function()
                    ShowSection(idx)
                end
            })
        end

        local y = -14
        y = RenderPillRow(ui.bracketTabPool, tabItems, sectionIndex, 20, y, 810) - 4

        local _, verifiedText, verifiedColor = ParseGatheringTitle(section.title)
        ui.verifiedText:ClearAllPoints()
        ui.verifiedText:SetPoint("TOP", contentChild, "TOP", 0, y)
        if verifiedText then
            ui.verifiedText:SetText("|c" .. (verifiedColor or "FFFFFFFF") .. verifiedText .. "|r")
            ui.verifiedText:Show()
        else
            ui.verifiedText:Hide()
        end
        y = y - 18

        local pageLabel = ParseGatheringTitle(section.title)
        local isTrainersPage = (pageLabel == "Trainers")
        local isChipLayoutPage = isTrainersPage or (pageLabel == "Skill Bonuses")

        if isChipLayoutPage then
            ui.notesFrame:Hide()

            local segments = {}
            if isTrainersPage then
                local apprenticeChips = ExtractApprenticeChips(data.sections[1].description)
                if #apprenticeChips > 0 then
                    table.insert(segments, { kind = "text", text = "Apprentice trainers:" })
                    table.insert(segments, { kind = "chips", chips = apprenticeChips })
                end
            end
            local ownSegments = ExtractChipSegments(SplitDescLines(section.description))
            for _, seg in ipairs(ownSegments) do
                table.insert(segments, seg)
            end

            local textIdx = 0
            local chipIdx = 1
            for _, seg in ipairs(segments) do
                if seg.kind == "text" then
                    textIdx = textIdx + 1
                    local fs = ui.trainerTextPool[textIdx]
                    if not fs then
                        fs = contentChild:CreateFontString(nil, "OVERLAY", "GameFontNormal")
                        fs:SetWidth(810)
                        fs:SetJustifyH("LEFT")
                        fs:SetJustifyV("TOP")
                        fs:SetTextColor(1, 1, 0.6)
                        ui.trainerTextPool[textIdx] = fs
                    end
                    fs:ClearAllPoints()
                    fs:SetPoint("TOPLEFT", contentChild, "TOPLEFT", 20, y)
                    fs:SetText(seg.text)
                    fs:Show()
                    y = y - fs:GetStringHeight() - 8
                else
                    chipIdx, y = RenderChipGrid(ui.trainerChipPool, chipIdx, seg.chips, 20, y, 810)
                    y = y - 6
                end
            end

            for i = textIdx + 1, #ui.trainerTextPool do
                ui.trainerTextPool[i]:Hide()
            end
            for i = chipIdx, #ui.trainerChipPool do
                ui.trainerChipPool[i]:Hide()
            end

            for _, card in ipairs(ui.materialCardPool) do
                card:Hide()
            end
            ui.zoneNoteText:Hide()
            for _, pill in ipairs(ui.zonePillPool) do
                pill:Hide()
            end
        else
            local notesStr = BuildGatheringNotes(section.description)
            if notesStr ~= "" then
                ui.notesFrame:ClearAllPoints()
                ui.notesFrame:SetPoint("TOPLEFT", contentChild, "TOPLEFT", 20, y)
                ui.notesText:SetText(notesStr)
                local h = ui.notesText:GetStringHeight() + 16
                ui.notesFrame:SetHeight(h)
                ui.notesFrame:Show()
                y = y - h - 10
            else
                ui.notesFrame:Hide()
            end

            local hasMaterials = section.materials and #section.materials > 0
            if hasMaterials then
                y = RenderMaterialGrid(ui.materialCardPool, section.materials, 20, y, 810, data.buttonText) - 4
            else
                for _, card in ipairs(ui.materialCardPool) do
                    card:Hide()
                end
            end

            local zoneOptStr = ExtractGatheringZoneOptions(section.description)
            if zoneOptStr ~= "" then
                ui.zoneNoteText:ClearAllPoints()
                ui.zoneNoteText:SetPoint("TOPLEFT", contentChild, "TOPLEFT", 20, y)
                ui.zoneNoteText:SetText(zoneOptStr)
                ui.zoneNoteText:Show()
                y = y - ui.zoneNoteText:GetStringHeight() - 10
            else
                ui.zoneNoteText:Hide()
            end

            for i = 1, #ui.trainerTextPool do
                ui.trainerTextPool[i]:Hide()
            end
            for i = 1, #ui.trainerChipPool do
                ui.trainerChipPool[i]:Hide()
            end
        end

        local hasZones = section.zones and #section.zones > 0
        if hasZones then
            local zoneItems = {}
            for idx, zone in ipairs(section.zones) do
                table.insert(zoneItems, {
                    label = zone.name,
                    onClick = function()
                        ui.activeZoneIndex = idx
                        ShowMap(zone.map)
                        for pidx, pill in ipairs(ui.zonePillPool) do
                            if pidx == idx then
                                pill:LockHighlight()
                            else
                                pill:UnlockHighlight()
                            end
                        end
                    end
                })
            end
            y = RenderPillRow(ui.zonePillPool, zoneItems, ui.activeZoneIndex, 20, y, 810) - 10
        else
            for _, pill in ipairs(ui.zonePillPool) do
                pill:Hide()
            end
        end

        ui.prevButton:ClearAllPoints()
        ui.prevButton:SetPoint("TOPLEFT", contentChild, "TOPLEFT", 20, y)
        ui.nextButton:ClearAllPoints()
        ui.nextButton:SetPoint("TOPRIGHT", contentChild, "TOPRIGHT", -20, y)
        ui.sectionIndicator:ClearAllPoints()
        ui.sectionIndicator:SetPoint("TOP", contentChild, "TOP", 0, y - 5)
        ui.sectionIndicator:SetText("Bracket " .. sectionIndex .. " of " .. #data.sections)
        y = y - 32

        ui.mapTop = y
        if hasZones then
            ui.mapFrame:ClearAllPoints()
            ui.mapFrame:SetPoint("TOPLEFT", contentChild, "TOPLEFT", 20, y)
            ui.mapFrame:Show()
            ShowMap(section.zones[ui.activeZoneIndex].map)
        else
            ui.mapFrame:Hide()
            contentChild:SetHeight(math.abs(y) + 20)
            contentFrame:UpdateScrollChildRect()
        end
        contentFrame:SetVerticalScroll(0)
    end

    function guide.display()
        ClearContent()
        ClearAllGathering()

        local data = _G[globalName]
        if not data or not data.sections then
            print("ERROR: " .. globalName .. " data not found!")
            return
        end

        if data.headerText then
            headerText:SetText(data.headerText)
            headerText:Show()
        else
            headerText:Hide()
        end

        if not ui.verifiedText then
            ui.verifiedText = contentChild:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        end

        if not ui.notesFrame then
            ui.notesFrame = CreateFrame("Frame", nil, contentChild, "InsetFrameTemplate")
            ui.notesFrame:SetWidth(810)
            ui.notesText = ui.notesFrame:CreateFontString(nil, "OVERLAY", "GameFontNormal")
            ui.notesText:SetPoint("TOPLEFT", ui.notesFrame, "TOPLEFT", 8, -8)
            ui.notesText:SetPoint("TOPRIGHT", ui.notesFrame, "TOPRIGHT", -8, -8)
            ui.notesText:SetJustifyH("LEFT")
            ui.notesText:SetJustifyV("TOP")
        end

        if not ui.zoneNoteText then
            ui.zoneNoteText = contentChild:CreateFontString(nil, "OVERLAY", "GameFontNormal")
            ui.zoneNoteText:SetWidth(810)
            ui.zoneNoteText:SetJustifyH("LEFT")
            ui.zoneNoteText:SetJustifyV("TOP")
        end

        if not ui.mapFrame then
            ui.mapFrame = CreateFrame("Frame", nil, contentChild, "InsetFrameTemplate")
            ui.mapFrame:SetWidth(830)
            ui.mapFrame:SetHeight(layout.mapHeight)
            ui.mapFrame:SetPoint("TOPLEFT", contentChild, "TOPLEFT", 20, -80)
            ui.mapFrame.canvas = CreateFrame("Frame", nil, ui.mapFrame)
            ui.mapFrame.canvas:SetPoint("TOPLEFT", ui.mapFrame, "TOPLEFT", 3, -3)
            ui.mapFrame.canvas:SetWidth(824)
            ui.mapFrame.canvas:SetHeight(layout.mapHeight - 6)
            ui.mapFrame.textures = {}
        end

        if not ui.prevButton then
            ui.prevButton = CreateFrame("Button", nil, contentChild, "UIPanelButtonTemplate")
            ui.prevButton:SetWidth(130)
            ui.prevButton:SetHeight(22)
            ui.prevButton:SetText("<< Previous Bracket")
            ui.prevButton:SetScript("OnClick", function()
                if ui.currentSection > 1 then
                    ShowSection(ui.currentSection - 1)
                end
            end)
            table.insert(ui.navButtons, ui.prevButton)
        end

        if not ui.nextButton then
            ui.nextButton = CreateFrame("Button", nil, contentChild, "UIPanelButtonTemplate")
            ui.nextButton:SetWidth(130)
            ui.nextButton:SetHeight(22)
            ui.nextButton:SetText("Next Bracket >>")
            ui.nextButton:SetScript("OnClick", function()
                if ui.currentSection < #data.sections then
                    ShowSection(ui.currentSection + 1)
                end
            end)
            table.insert(ui.navButtons, ui.nextButton)
        end

        if not ui.sectionIndicator then
            ui.sectionIndicator = contentChild:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        end

        ui.prevButton:Show()
        ui.nextButton:Show()
        ui.sectionIndicator:Show()
        ui.mapFrame:Show()

        ShowSection(ui.currentSection or 1)
    end

    table.insert(gatherGuides, guide)
    return guide
end

local herbalismGuide = NewGatheringGuide("Herbalism", { mapHeight = 355 })
local miningGuide = NewGatheringGuide("Mining", { mapHeight = 355 })
local skinningGuide = NewGatheringGuide("Skinning", { mapHeight = 355 })
local woolFarmingGuide = NewGatheringGuide("WoolFarming", { mapHeight = 355 })
local silkFarmingGuide = NewGatheringGuide("SilkFarming", { mapHeight = 355 })
local leatherFarmingGuide = NewGatheringGuide("LeatherFarming", { mapHeight = 355 })

local SETS = {
    {
        tab = "Forever Updated",
        tabName = "ForeverTabButton",
        tip = "Guides sourced specifically for Forever",
        gathering = { "Herbalism", "Mining", "Skinning" },
        farming = { { "WoolFarming", "Wool Farming" }, { "SilkFarming", "Silk Farming" }, { "LeatherFarming", "Leather Farming" } },
        crafting = {
            { "Alchemy", "Alchemy" },
            { "Blacksmithing", "Blacksmithing" },
            { "Cooking", "Cooking" },
            { "Enchanting", "Enchanting" },
            { "Engineering", "Engineering" },
            { "FirstAid", "First Aid" },
            { "Fishing", "Fishing" },
            { "FishingCooking", "Fishing+Cooking" },
            { "Leatherworking", "Leatherworking" },
            { "Lockpicking", "Lockpicking" },
            { "Tailoring", "Tailoring" },
            { "Camping", "Camping" },
            { "MerchantsFavor", "Merchant's Favor" },
        },
        craftingDividerBefore = "Camping",
    },
}

local craftStructureCache = {}
local currentCraftProfession = nil
local CRAFT_CONTENT_TOP = -14
local RenderLevelingTab
local ShowLevelingBracket
local SetActiveCraftTab

local function HighlightCraftTab(tabIndex)
    for idx, btn in ipairs(craftTabButtons) do
        if idx == tabIndex then
            btn:LockHighlight()
        else
            btn:UnlockHighlight()
        end
    end
end

local function RenderCardChips(card, chips, baseX, y, width)
    card.chipWidgets = card.chipWidgets or {}
    for _, cw in ipairs(card.chipWidgets) do
        cw.frame:Hide()
    end

    if not chips or #chips == 0 then
        return y
    end

    local rowHeight = 18
    local gap = 4
    local xCursor = 0
    local curY = y
    local usedRow = false

    for idx, chip in ipairs(chips) do
        local cw = card.chipWidgets[idx]
        if not cw then
            local f = CreateFrame("Frame", nil, card)
            local bg = f:CreateTexture(nil, "BACKGROUND")
            bg:SetColorTexture(0, 0, 0, 0.4)
            bg:SetAllPoints(f)

            local top = f:CreateTexture(nil, "ARTWORK")
            top:SetHeight(2)
            top:SetPoint("TOPLEFT", f, "TOPLEFT", 0, 0)
            top:SetPoint("TOPRIGHT", f, "TOPRIGHT", 0, 0)

            local bottom = f:CreateTexture(nil, "ARTWORK")
            bottom:SetHeight(2)
            bottom:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", 0, 0)
            bottom:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", 0, 0)

            local left = f:CreateTexture(nil, "ARTWORK")
            left:SetWidth(2)
            left:SetPoint("TOPLEFT", f, "TOPLEFT", 0, 0)
            left:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", 0, 0)

            local right = f:CreateTexture(nil, "ARTWORK")
            right:SetWidth(2)
            right:SetPoint("TOPRIGHT", f, "TOPRIGHT", 0, 0)
            right:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", 0, 0)

            local text = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
            text:SetPoint("CENTER", f, "CENTER", 0, 0)

            cw = { frame = f, top = top, bottom = bottom, left = left, right = right, text = text }
            card.chipWidgets[idx] = cw
        end

        local r, g, b = HexToRGB(chip.color)
        cw.top:SetColorTexture(r, g, b, 0.8)
        cw.bottom:SetColorTexture(r, g, b, 0.8)
        cw.left:SetColorTexture(r, g, b, 0.8)
        cw.right:SetColorTexture(r, g, b, 0.8)

        local chipText = (chip.loc and chip.loc ~= "") and (chip.name .. " - " .. chip.loc) or chip.name
        cw.text:SetText(chipText)
        cw.text:SetTextColor(1, 1, 1)
        local chipWidth = math.min(width, cw.text:GetStringWidth() + 12)

        if usedRow and xCursor + chipWidth > width then
            xCursor = 0
            curY = curY - (rowHeight + 3)
        end
        usedRow = true

        cw.frame:ClearAllPoints()
        cw.frame:SetPoint("TOPLEFT", card, "TOPLEFT", baseX + xCursor, curY)
        cw.frame:SetWidth(chipWidth)
        cw.frame:SetHeight(rowHeight)
        cw.frame:Show()

        xCursor = xCursor + chipWidth + gap
    end

    return curY - rowHeight
end

local function ResolveCardIconPath(titleLine)
    if type(titleLine) ~= "string" then
        return nil
    end
    local itemName = titleLine:match("%[(.-)%]")
    if not itemName then
        return nil
    end
    return ItemIcons and ItemIcons[itemName]
end

local function BuildRecipeCard(index, x, y, width, cardData)
    local card = craftCardFrames[index]
    if not card then
        card = CreateFrame("Frame", nil, contentChild)

        local bg = card:CreateTexture(nil, "BACKGROUND")
        bg:SetColorTexture(1, 1, 1, 0.05)
        bg:SetAllPoints(card)

        local top = card:CreateTexture(nil, "ARTWORK")
        top:SetColorTexture(1, 0.82, 0, 0.45)
        top:SetHeight(2)
        top:SetPoint("TOPLEFT", card, "TOPLEFT", 0, 0)
        top:SetPoint("TOPRIGHT", card, "TOPRIGHT", 0, 0)

        local bottom = card:CreateTexture(nil, "ARTWORK")
        bottom:SetColorTexture(1, 0.82, 0, 0.45)
        bottom:SetHeight(2)
        bottom:SetPoint("BOTTOMLEFT", card, "BOTTOMLEFT", 0, 0)
        bottom:SetPoint("BOTTOMRIGHT", card, "BOTTOMRIGHT", 0, 0)

        local left = card:CreateTexture(nil, "ARTWORK")
        left:SetColorTexture(1, 0.82, 0, 0.45)
        left:SetWidth(2)
        left:SetPoint("TOPLEFT", card, "TOPLEFT", 0, 0)
        left:SetPoint("BOTTOMLEFT", card, "BOTTOMLEFT", 0, 0)

        local right = card:CreateTexture(nil, "ARTWORK")
        right:SetColorTexture(1, 0.82, 0, 0.45)
        right:SetWidth(2)
        right:SetPoint("TOPRIGHT", card, "TOPRIGHT", 0, 0)
        right:SetPoint("BOTTOMRIGHT", card, "BOTTOMRIGHT", 0, 0)

        local icon = card:CreateTexture(nil, "ARTWORK")
        icon:SetColorTexture(0.22, 0.18, 0.1, 0.9)
        icon:SetWidth(36)
        icon:SetHeight(36)
        icon:SetPoint("TOPLEFT", card, "TOPLEFT", 10, -10)

        local title = card:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        title:SetJustifyH("LEFT")
        title:SetJustifyV("TOP")
        title:SetTextColor(1, 1, 1)

        local req = card:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        req:SetJustifyH("LEFT")
        req:SetJustifyV("TOP")
        req:SetTextColor(0.85, 0.8, 0.55)

        local note = card:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        note:SetJustifyH("LEFT")
        note:SetJustifyV("TOP")
        note:SetTextColor(0.5, 0.85, 0.5)

        card.icon = icon
        card.title = title
        card.req = req
        card.note = note
        craftCardFrames[index] = card
    end

    card:ClearAllPoints()
    card:SetPoint("TOPLEFT", contentChild, "TOPLEFT", x, y)
    card:SetWidth(width)

    local textX = 10 + 36 + 10
    if cardData.noIcon then
        textX = 12
    end
    local textWidth = width - textX - 10

    local titleText = cardData.title
    if cardData.subrange then
        titleText = "|cFFFFD700[" .. cardData.subrange .. "]|r  " .. titleText
    end

    local iconPath = (not cardData.noIcon) and ResolveCardIconPath(cardData.title) or nil
    if iconPath then
        card.icon:SetVertexColor(1, 1, 1, 1)
        card.icon:SetTexture("Interface\\Icons\\" .. iconPath)
    else
        card.icon:SetColorTexture(0.22, 0.18, 0.1, 0.9)
    end

    card.title:ClearAllPoints()
    card.title:SetPoint("TOPLEFT", card, "TOPLEFT", textX, -10)
    card.title:SetWidth(textWidth)
    card.title:SetText(titleText)
    card.title:Show()

    local cursorY = -10 - card.title:GetStringHeight() - 4

    if cardData.req then
        card.req:ClearAllPoints()
        card.req:SetPoint("TOPLEFT", card, "TOPLEFT", textX, cursorY)
        card.req:SetWidth(textWidth)
        card.req:SetText(cardData.req)
        card.req:Show()
        cursorY = cursorY - card.req:GetStringHeight() - 4
    else
        card.req:Hide()
    end

    if cardData.note then
        card.note:ClearAllPoints()
        card.note:SetPoint("TOPLEFT", card, "TOPLEFT", textX, cursorY)
        card.note:SetWidth(textWidth)
        card.note:SetText(cardData.note)
        card.note:Show()
        cursorY = cursorY - card.note:GetStringHeight() - 4
    else
        card.note:Hide()
    end

    if cardData.chips and #cardData.chips > 0 then
        cursorY = RenderCardChips(card, cardData.chips, textX, cursorY - 2, textWidth) - 4
    else
        RenderCardChips(card, nil, textX, cursorY, textWidth)
    end

    local textBlockHeight = -cursorY + 6
    local minHeight = cardData.noIcon and 30 or (36 + 20)
    local cardHeight = math.max(minHeight, textBlockHeight + 10)
    card:SetHeight(cardHeight)
    if cardData.noIcon then
        card.icon:Hide()
    else
        card.icon:Show()
    end
    card:Show()

    return cardHeight
end

local function RenderPlainBlockLines(lines, x, y, width)
    local inNote = false
    for idx, text in ipairs(lines) do
        local isLabel = IsChipLabelLine(text)

        if isLabel and idx > 1 then
            y = y - 6
        end

        if text == "" then
            inNote = false
        elseif type(text) == "string" and text:match("^NOTE:") then
            inNote = true
        end

        local line = contentChild:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        line:SetPoint("TOPLEFT", contentChild, "TOPLEFT", x, y)
        line:SetWidth(width)
        line:SetJustifyH("LEFT")
        line:SetText(text)
        if isLabel then
            line:SetTextColor(1, 0.82, 0)
        elseif inNote then
            line:SetTextColor(0.5, 0.85, 0.5)
        else
            line:SetTextColor(1, 1, 0.6)
        end
        line:Show()

        table.insert(textLines, line)
        local lineHeight = line:GetStringHeight()
        local minHeight = 15
        if text == "" then
            minHeight = 24
        end
        if lineHeight < minHeight then
            lineHeight = minHeight
        end

        if isLabel then
            local textWidth = line:GetStringWidth()
            if textWidth > width then
                textWidth = width
            end
            local rule = contentChild:CreateTexture(nil, "ARTWORK")
            rule:SetColorTexture(1, 0.82, 0, 0.6)
            rule:SetPoint("TOPLEFT", line, "BOTTOMLEFT", 0, -1)
            rule:SetWidth(textWidth)
            rule:SetHeight(2)
            table.insert(textLines, rule)
            y = y - lineHeight - 5
        else
            y = y - lineHeight
        end
    end
    return y
end

local function RenderChipRowFresh(chips, x, y, width)
    if not chips or #chips == 0 then
        return y
    end

    local rowHeight = 22
    local gap = 6
    local xCursor = x
    local rowY = y - 4
    local maxX = x + width

    for _, chip in ipairs(chips) do
        local r, g, b = HexToRGB(chip.color)
        local chipText = (chip.loc and chip.loc ~= "") and (chip.name .. "  -  " .. chip.loc) or chip.name

        local textFS = contentChild:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        textFS:SetText(chipText)
        textFS:SetTextColor(1, 1, 1)
        local textWidth = textFS:GetStringWidth()
        local chipWidth = textWidth + 16

        if xCursor + chipWidth > maxX and xCursor > x then
            xCursor = x
            rowY = rowY - (rowHeight + 4)
        end

        local chipBg = contentChild:CreateTexture(nil, "BACKGROUND")
        chipBg:SetColorTexture(0, 0, 0, 0.4)
        chipBg:SetPoint("TOPLEFT", contentChild, "TOPLEFT", xCursor, rowY)
        chipBg:SetWidth(chipWidth)
        chipBg:SetHeight(rowHeight)
        table.insert(textLines, chipBg)

        local edgeTop = contentChild:CreateTexture(nil, "ARTWORK")
        edgeTop:SetColorTexture(r, g, b, 0.8)
        edgeTop:SetPoint("TOPLEFT", chipBg, "TOPLEFT", 0, 0)
        edgeTop:SetPoint("TOPRIGHT", chipBg, "TOPRIGHT", 0, 0)
        edgeTop:SetHeight(2)
        table.insert(textLines, edgeTop)

        local edgeBottom = contentChild:CreateTexture(nil, "ARTWORK")
        edgeBottom:SetColorTexture(r, g, b, 0.8)
        edgeBottom:SetPoint("BOTTOMLEFT", chipBg, "BOTTOMLEFT", 0, 0)
        edgeBottom:SetPoint("BOTTOMRIGHT", chipBg, "BOTTOMRIGHT", 0, 0)
        edgeBottom:SetHeight(2)
        table.insert(textLines, edgeBottom)

        local edgeLeft = contentChild:CreateTexture(nil, "ARTWORK")
        edgeLeft:SetColorTexture(r, g, b, 0.8)
        edgeLeft:SetPoint("TOPLEFT", chipBg, "TOPLEFT", 0, 0)
        edgeLeft:SetPoint("BOTTOMLEFT", chipBg, "BOTTOMLEFT", 0, 0)
        edgeLeft:SetWidth(2)
        table.insert(textLines, edgeLeft)

        local edgeRight = contentChild:CreateTexture(nil, "ARTWORK")
        edgeRight:SetColorTexture(r, g, b, 0.8)
        edgeRight:SetPoint("TOPRIGHT", chipBg, "TOPRIGHT", 0, 0)
        edgeRight:SetPoint("BOTTOMRIGHT", chipBg, "BOTTOMRIGHT", 0, 0)
        edgeRight:SetWidth(2)
        table.insert(textLines, edgeRight)

        textFS:ClearAllPoints()
        textFS:SetPoint("CENTER", chipBg, "CENTER", 0, 0)
        textFS:Show()
        table.insert(textLines, textFS)

        xCursor = xCursor + chipWidth + gap
    end

    return rowY - rowHeight - 6
end

local function RenderBracketPills(globalName, brackets, activeIndex, x, y, width, onSelect)
    for _, pill in ipairs(bracketPillButtons) do
        pill:Hide()
    end

    local gap = 6
    local curX = x
    local curY = y
    local usedRow = false

    for idx, bracket in ipairs(brackets) do
        local pill = bracketPillButtons[idx]
        if not pill then
            pill = CreateFrame("Button", nil, contentChild, "UIPanelButtonTemplate")
            bracketPillButtons[idx] = pill
        end

        pill:SetHeight(22)
        pill:SetText(bracket.label)
        local fs = pill:GetFontString()
        local textWidth = 60
        if fs then
            fs:SetWordWrap(false)
            textWidth = fs:GetStringWidth()
        end
        local pillWidth = math.min(width, math.max(60, textWidth + 24))
        pill:SetWidth(pillWidth)

        if usedRow and curX + pillWidth > x + width then
            curX = x
            curY = curY - 28
        end
        usedRow = true

        pill:ClearAllPoints()
        pill:SetPoint("TOPLEFT", contentChild, "TOPLEFT", curX, curY)
        pill:SetScript("OnClick", function()
            if onSelect then
                onSelect(idx)
            else
                ShowLevelingBracket(globalName, idx)
            end
        end)

        if idx == activeIndex then
            pill:LockHighlight()
        else
            pill:UnlockHighlight()
        end

        pill:Show()
        curX = curX + pillWidth + gap
    end

    return curY - 28
end

RenderLevelingTab = function(globalName, bracketIndex)
    local data = _G[globalName]
    local struct = craftStructureCache[globalName]
    if not data or not struct then
        return
    end

    if bracketIndex < 1 then
        bracketIndex = 1
    elseif bracketIndex > #struct.brackets then
        bracketIndex = #struct.brackets
    end
    struct.lastBracket = bracketIndex

    ClearContent()

    if data.headerText then
        headerText:SetText(data.headerText)
        headerText:Show()
    else
        headerText:Hide()
    end

    local leftMargin = 10
    local contentWidth = 840 - leftMargin

    local y = RenderBracketPills(globalName, struct.brackets, bracketIndex, leftMargin, CRAFT_CONTENT_TOP, contentWidth)
    y = y - 10

    local bracket = struct.brackets[bracketIndex]
    local blocks = ParseLevelingBlocks(bracket.craftLines)

    local gap = 10
    local cardWidth = (contentWidth - gap) / 2
    local cardIdx = 0
    local pendingLeft = nil

    local function placeCard(cardData, colX, width)
        cardIdx = cardIdx + 1
        return BuildRecipeCard(cardIdx, colX, y, width, cardData)
    end

    local function flushPendingAlone()
        if pendingLeft then
            local h = placeCard(pendingLeft, leftMargin, cardWidth)
            y = y - h - gap
            pendingLeft = nil
        end
    end

    for _, blk in ipairs(blocks) do
        if blk.type == "card" then
            if pendingLeft then
                local leftH = placeCard(pendingLeft, leftMargin, cardWidth)
                local rightH = placeCard(blk, leftMargin + cardWidth + gap, cardWidth)
                y = y - math.max(leftH, rightH) - gap
                pendingLeft = nil
            else
                pendingLeft = blk
            end
        else
            flushPendingAlone()
            y = RenderPlainBlockLines(blk.lines, leftMargin, y, contentWidth)
            if blk.chips and #blk.chips > 0 then
                y = RenderChipRowFresh(blk.chips, leftMargin, y, contentWidth)
            end
            if blk.notes and #blk.notes > 0 then
                y = y - 4
                y = RenderPlainBlockLines(blk.notes, leftMargin, y, contentWidth)
            end
            y = y - 6
        end
    end
    flushPendingAlone()

    contentChild:SetHeight(math.abs(y) + 20)
    contentFrame:UpdateScrollChildRect()

    HighlightCraftTab(2)
end

ShowLevelingBracket = function(globalName, bracketIndex)
    local struct = craftStructureCache[globalName]
    if not struct then
        return
    end
    struct.activeTab = 2
    RenderLevelingTab(globalName, bracketIndex)
    contentFrame:SetVerticalScroll(0)
end

local function BuildTrainersContent(struct)
    local lines = {}
    local any = false
    local sep = "------------------------------------------------------------------------------------------------"
    for _, bracket in ipairs(struct.brackets) do
        if #bracket.trainerLines > 0 then
            any = true
            table.insert(lines, sep)
            table.insert(lines, bracket.label)
            table.insert(lines, sep)
            for _, l in ipairs(bracket.trainerLines) do
                table.insert(lines, l)
            end
            table.insert(lines, "")
        end
    end
    if not any then
        table.insert(lines, "No separate trainer listings for this profession.")
    end
    return lines
end

local function RenderNotesTab(globalName)
    local data = _G[globalName]
    DisplayContent(data.notes, data, CRAFT_CONTENT_TOP, 10)
    contentFrame:SetVerticalScroll(0)
end

local function RenderOverviewTab(globalName)
    local data = _G[globalName]
    local struct = craftStructureCache[globalName]
    DisplayContent(struct.overview, data, CRAFT_CONTENT_TOP, 10)
    contentFrame:SetVerticalScroll(0)
end

local function RenderTrainersTab(globalName)
    local data = _G[globalName]
    local struct = craftStructureCache[globalName]
    local lines = BuildTrainersContent(struct)
    DisplayContent(lines, data, CRAFT_CONTENT_TOP, 10)
    contentFrame:SetVerticalScroll(0)
end

-- For profession guides that list purchased recipes/items rather than
-- trained ones (e.g. FishingCooking), data.vendorRecipes replaces the
-- Trainers tab with recipe cards (same BuildRecipeCard/RenderCardChips
-- widgets as the Leveling tab) showing each item's selling vendor(s).
local function RenderVendorsTab(globalName)
    local data = _G[globalName]
    ClearContent()

    if data.headerText then
        headerText:SetText(data.headerText)
        headerText:Show()
    else
        headerText:Hide()
    end

    local leftMargin = 10
    local contentWidth = 840 - leftMargin
    local y = CRAFT_CONTENT_TOP
    local gap = 10

    for idx, cardData in ipairs(data.vendorRecipes) do
        local h = BuildRecipeCard(idx, leftMargin, y, contentWidth, cardData)
        y = y - h - gap
    end
    for i = #data.vendorRecipes + 1, #craftCardFrames do
        craftCardFrames[i]:Hide()
    end

    contentChild:SetHeight(math.abs(y) + 20)
    contentFrame:UpdateScrollChildRect()
    contentFrame:SetVerticalScroll(0)
end

SetActiveCraftTab = function(globalName, tabIndex)
    local struct = craftStructureCache[globalName]
    if not struct then
        return
    end
    struct.activeTab = tabIndex
    HighlightCraftTab(tabIndex)

    local data = _G[globalName]
    if tabIndex == 1 then
        RenderOverviewTab(globalName)
    elseif tabIndex == 2 then
        RenderLevelingTab(globalName, struct.lastBracket or 1)
        contentFrame:SetVerticalScroll(0)
    elseif tabIndex == 3 then
        if data.vendorRecipes and not struct.hasTrainers then
            RenderVendorsTab(globalName)
        else
            RenderTrainersTab(globalName)
        end
    elseif tabIndex == 4 then
        RenderVendorsTab(globalName)
    elseif tabIndex == 5 then
        RenderNotesTab(globalName)
    end
end

-- Paged guide pages (Fishing, Fishing+Cooking, Camping, Merchant's Favor).
-- A profession table with a `pages` list is drawn from structured blocks
-- instead of being parsed out of the plain `content` lines. Each page is
-- { label = "Tab name", blocks = {...}, pills = { { label=, blocks= }, ... } }
-- or { label = ..., lines = {...} } for a plain legacy-style text page.
-- `blocks` (if present) draw first, then the pill row, then the chosen
-- pill's blocks. A profession `notes` list becomes a final Notes tab.
-- Block types: banner, label, text, spacer, chips, cards.
local pagedState = {}

local function RenderBannerBlock(text, x, y, width)
    local barHeight = 22
    y = y - 8

    local bar = contentChild:CreateTexture(nil, "BACKGROUND")
    bar:SetColorTexture(0, 0, 0, 0.45)
    bar:SetPoint("TOPLEFT", contentChild, "TOPLEFT", x, y)
    bar:SetWidth(width)
    bar:SetHeight(barHeight)
    table.insert(textLines, bar)

    local topBorder = contentChild:CreateTexture(nil, "ARTWORK")
    topBorder:SetColorTexture(1, 0.82, 0, 0.7)
    topBorder:SetPoint("BOTTOMLEFT", bar, "TOPLEFT", 0, 0)
    topBorder:SetWidth(width)
    topBorder:SetHeight(2)
    table.insert(textLines, topBorder)

    local bottomBorder = contentChild:CreateTexture(nil, "ARTWORK")
    bottomBorder:SetColorTexture(1, 0.82, 0, 0.7)
    bottomBorder:SetPoint("TOPLEFT", bar, "BOTTOMLEFT", 0, 0)
    bottomBorder:SetWidth(width)
    bottomBorder:SetHeight(2)
    table.insert(textLines, bottomBorder)

    local label = contentChild:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    label:SetPoint("LEFT", bar, "LEFT", 8, 0)
    label:SetText(text)
    label:SetTextColor(1, 1, 1)
    label:Show()
    table.insert(textLines, label)

    return y - barHeight - 8
end

local function RenderLabelBlock(text, x, y, width)
    y = y - 6

    local label = contentChild:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    label:SetPoint("TOPLEFT", contentChild, "TOPLEFT", x, y)
    label:SetWidth(width)
    label:SetJustifyH("LEFT")
    label:SetText(text)
    label:SetTextColor(1, 0.82, 0)
    label:Show()
    table.insert(textLines, label)

    local labelHeight = label:GetStringHeight()
    if labelHeight < 15 then
        labelHeight = 15
    end
    local labelWidth = label:GetStringWidth()
    if labelWidth > width then
        labelWidth = width
    end

    local rule = contentChild:CreateTexture(nil, "ARTWORK")
    rule:SetColorTexture(1, 0.82, 0, 0.6)
    rule:SetPoint("TOPLEFT", label, "BOTTOMLEFT", 0, -1)
    rule:SetWidth(labelWidth)
    rule:SetHeight(2)
    table.insert(textLines, rule)

    return y - labelHeight - 5
end

local function RenderTextBlock(text, x, y, width)
    local line = contentChild:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    line:SetPoint("TOPLEFT", contentChild, "TOPLEFT", x, y)
    line:SetWidth(width)
    line:SetJustifyH("LEFT")
    line:SetText(text)
    line:SetTextColor(1, 1, 0.6)
    line:Show()
    table.insert(textLines, line)

    local lineHeight = line:GetStringHeight()
    if lineHeight < 15 then
        lineHeight = 15
    end
    return y - lineHeight - 4
end

local function RenderPageBlocks(blocks, x, y, width, cardState)
    for _, blk in ipairs(blocks) do
        local kind = blk.type
        if kind == "banner" then
            y = RenderBannerBlock(blk.text, x, y, width)
        elseif kind == "label" then
            y = RenderLabelBlock(blk.text, x, y, width)
        elseif kind == "text" then
            y = RenderTextBlock(blk.text, x, y, width)
        elseif kind == "spacer" then
            y = y - (blk.height or 8)
        elseif kind == "chips" then
            if blk.label then
                y = RenderLabelBlock(blk.label, x, y, width)
            end
            y = RenderChipRowFresh(blk.chips, x, y, width)
        elseif kind == "cards" then
            local cols = blk.cols or 2
            local gap = 10
            local cardWidth = (width - gap * (cols - 1)) / cols
            local cards = blk.cards
            local i = 1
            while i <= #cards do
                local rowHeight = 0
                local rowFrames = {}
                for c = 0, cols - 1 do
                    local cardData = cards[i + c]
                    if cardData then
                        cardState.index = cardState.index + 1
                        local h = BuildRecipeCard(cardState.index, x + c * (cardWidth + gap), y, cardWidth, cardData)
                        table.insert(rowFrames, craftCardFrames[cardState.index])
                        if h > rowHeight then
                            rowHeight = h
                        end
                    end
                end
                for _, frame in ipairs(rowFrames) do
                    frame:SetHeight(rowHeight)
                end
                y = y - rowHeight - gap
                i = i + cols
            end
        end
    end
    return y
end

local function PagedTabList(data)
    local tabs = {}
    for _, page in ipairs(data.pages) do
        table.insert(tabs, page)
    end
    if data.notes then
        table.insert(tabs, { label = "Notes", lines = data.notes })
    end
    return tabs
end

local function RenderPagedPage(globalName)
    local data = _G[globalName]
    local state = pagedState[globalName]
    local tabs = PagedTabList(data)
    local page = tabs[state.tab] or tabs[1]
    HighlightCraftTab(state.tab)

    if page.lines then
        DisplayContent(page.lines, data, CRAFT_CONTENT_TOP, 10)
        return
    end

    ClearContent()
    if data.headerText then
        headerText:SetText(data.headerText)
        headerText:Show()
    else
        headerText:Hide()
    end

    local leftMargin = 10
    local contentWidth = 840 - leftMargin
    local cardState = { index = 0 }
    local y = CRAFT_CONTENT_TOP

    if page.blocks then
        y = RenderPageBlocks(page.blocks, leftMargin, y, contentWidth, cardState)
    end

    if page.pills then
        local active = state.pill[state.tab] or 1
        if active > #page.pills then
            active = 1
        end
        y = RenderBracketPills(globalName, page.pills, active, leftMargin, y, contentWidth, function(idx)
            state.pill[state.tab] = idx
            RenderPagedPage(globalName)
            contentFrame:SetVerticalScroll(0)
        end)
        y = y - 10
        y = RenderPageBlocks(page.pills[active].blocks, leftMargin, y, contentWidth, cardState)
    end

    contentChild:SetHeight(math.abs(y) + 20)
    contentFrame:UpdateScrollChildRect()
end

local function ShowPagedProfession(globalName)
    ClearAllGathering()
    local data = _G[globalName]
    currentCraftProfession = globalName

    local state = pagedState[globalName]
    if not state then
        state = { tab = 1, pill = {} }
        pagedState[globalName] = state
    end

    local tabs = PagedTabList(data)
    craftTabBar:Show()
    for idx, btn in ipairs(craftTabButtons) do
        local page = tabs[idx]
        if page then
            btn:SetText(page.label)
            btn:ClearAllPoints()
            btn:SetPoint("LEFT", craftTabBar, "LEFT", 6 + (idx - 1) * 114, 0)
            btn:SetScript("OnClick", function()
                state.tab = idx
                RenderPagedPage(globalName)
                contentFrame:SetVerticalScroll(0)
            end)
            btn:Show()
        else
            btn:Hide()
        end
    end

    RenderPagedPage(globalName)
    contentFrame:SetVerticalScroll(0)
end

local function ShowCraftProfession(globalName)
    ClearAllGathering()
    local data = _G[globalName]
    if not data or not (data.content or data.pages) then
        print("ERROR: " .. globalName .. " data not found!")
        return
    end

    if data.pages then
        ShowPagedProfession(globalName)
        return
    end

    currentCraftProfession = globalName

    local struct = craftStructureCache[globalName]
    if struct == nil then
        struct = ComputeCraftStructure(data.content)
        craftStructureCache[globalName] = struct or false
    end

    if not struct then
        craftTabBar:Hide()
        DisplayContent(data.content, data)
        contentFrame:SetVerticalScroll(0)
        return
    end

    if struct.hasTrainers == nil then
        local any = false
        for _, bracket in ipairs(struct.brackets) do
            if #bracket.trainerLines > 0 then
                any = true
                break
            end
        end
        struct.hasTrainers = any
    end

    craftTabBar:Show()
    for idx, label in ipairs(CRAFT_TABS) do
        local btn = craftTabButtons[idx]
        btn:SetText(label)
        btn:ClearAllPoints()
        btn:SetPoint("LEFT", craftTabBar, "LEFT", 6 + (idx - 1) * 114, 0)
        btn:Show()
    end
    if data.vendorRecipes and not struct.hasTrainers then
        craftTabButtons[3]:SetText("Vendors")
        craftTabButtons[4]:Hide()
    elseif data.vendorRecipes then
        craftTabButtons[3]:SetText("Trainers")
        craftTabButtons[4]:SetText("Vendors")
        craftTabButtons[4]:Show()
    else
        craftTabButtons[3]:SetText("Trainers")
        craftTabButtons[4]:Hide()
    end
    if data.notes then
        local slot = craftTabButtons[4]:IsShown() and 5 or 4
        craftTabButtons[5]:ClearAllPoints()
        craftTabButtons[5]:SetPoint("LEFT", craftTabBar, "LEFT", 6 + (slot - 1) * 114, 0)
        craftTabButtons[5]:Show()
    else
        craftTabButtons[5]:Hide()
    end
    for idx, btn in ipairs(craftTabButtons) do
        btn:SetScript("OnClick", function()
            SetActiveCraftTab(globalName, idx)
        end)
    end

    SetActiveCraftTab(globalName, struct.activeTab or 1)
end

local gatherActions = {}
for name, guide in pairs({ Herbalism = herbalismGuide, Mining = miningGuide, Skinning = skinningGuide, WoolFarming = woolFarmingGuide, SilkFarming = silkFarmingGuide, LeatherFarming = leatherFarmingGuide }) do
    gatherActions[name] = function()
        craftTabBar:Hide()
        guide.display()
        contentFrame:SetVerticalScroll(0)
    end
end

local function AddHeader(parent, text, y)
    local barWidth = 130
    local barHeight = 20

    local bar = parent:CreateTexture(nil, "BACKGROUND")
    bar:SetColorTexture(0, 0, 0, 0.45)
    bar:SetWidth(barWidth)
    bar:SetHeight(barHeight)
    bar:SetPoint("TOP", parent, "TOPLEFT", 80, y)

    local topBorder = parent:CreateTexture(nil, "ARTWORK")
    topBorder:SetColorTexture(1, 0.82, 0, 0.7)
    topBorder:SetWidth(barWidth)
    topBorder:SetHeight(2)
    topBorder:SetPoint("BOTTOM", bar, "TOP", 0, 0)

    local bottomBorder = parent:CreateTexture(nil, "ARTWORK")
    bottomBorder:SetColorTexture(1, 0.82, 0, 0.7)
    bottomBorder:SetWidth(barWidth)
    bottomBorder:SetHeight(2)
    bottomBorder:SetPoint("TOP", bar, "BOTTOM", 0, 0)

    local label = parent:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    label:SetPoint("CENTER", bar, "CENTER", 0, 0)
    label:SetText(text)
    label:SetTextColor(1, 1, 1)
end

local function AddButton(parent, name, text, y, onClick)
    local btn = CreateFrame("Button", name, parent, "UIPanelButtonTemplate")
    btn:SetWidth(120)
    btn:SetHeight(24)
    btn:SetPoint("TOPLEFT", parent, "TOPLEFT", 20, y)
    btn:SetText(text)
    btn:SetScript("OnClick", onClick)
    return btn
end

local setFrames = {}
local tabButtons = {}

local function SelectSet(index)
    for i, frame in ipairs(setFrames) do
        if i == index then
            frame:Show()
        else
            frame:Hide()
        end
    end
    if #SETS > 1 then
        PanelTemplates_SetTab(guideFrame, index)
    end
end

for index, set in ipairs(SETS) do
    local frame = CreateFrame("Frame", nil, guideFrame)
    frame:SetWidth(150)
    frame:SetHeight(760)
    frame:SetPoint("TOPLEFT", guideFrame, "TOPLEFT", 0, 0)
    setFrames[index] = frame

    local y = -80
    AddHeader(frame, "GATHERING:", y)
    y = y - 34
    for _, entry in ipairs(set.gathering) do
        local globalName, label
        if type(entry) == "table" then
            globalName, label = entry[1], entry[2]
        else
            globalName, label = entry, entry
        end
        AddButton(frame, globalName .. "Button", label, y, gatherActions[globalName])
        y = y - 28
    end

    y = y - 10
    AddHeader(frame, "CRAFTING:", y)
    y = y - 34
    for _, entry in ipairs(set.crafting) do
        local globalName = entry[1]
        if set.craftingDividerBefore == globalName then
            y = y - 8
            local divider = frame:CreateTexture(nil, "ARTWORK")
            divider:SetTexture("Interface\\Common\\UI-TooltipDivider-Transparent")
            divider:SetWidth(120)
            divider:SetHeight(8)
            divider:SetPoint("TOP", frame, "TOPLEFT", 80, y + 4)
            y = y - 12
        end
        AddButton(frame, globalName .. "Button", entry[2], y, function()
            ShowCraftProfession(globalName)
        end)
        y = y - 28
    end

    if set.farming then
        y = y - 10
        AddHeader(frame, "FARMING:", y)
        y = y - 34
        for _, entry in ipairs(set.farming) do
            local globalName, label = entry[1], entry[2]
            AddButton(frame, globalName .. "Button", label, y, gatherActions[globalName])
            y = y - 28
        end
    end

    if #SETS > 1 then
        local tab = CreateFrame("Button", set.tabName, guideFrame, "PanelTabButtonTemplate")
        tab:SetID(index)
        if index == 1 then
            tab:SetPoint("TOPLEFT", guideFrame, "BOTTOMLEFT", 11, 2)
        end
        tab:SetText(set.tab)
        tab:SetScript("OnClick", function()
            SelectSet(index)
            TradeGuideDB.selectedSet = index
        end)
        tab:SetScript("OnEnter", function(self)
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            GameTooltip:SetText(set.tip)
            GameTooltip:Show()
        end)
        tab:SetScript("OnLeave", function()
            GameTooltip:Hide()
        end)
        tabButtons[index] = tab
    end
end

if #SETS > 1 then
    PanelTemplates_SetNumTabs(guideFrame, #SETS)
end

if not SETS[TradeGuideDB.selectedSet] then
    TradeGuideDB.selectedSet = 1
end
SelectSet(TradeGuideDB.selectedSet)

local function ShowFrame()
    guideFrame:Show()
end

local HUB_CONTENT = {
    "----------------------------------------------------------------------------------------------",
    "WELCOME",
    "----------------------------------------------------------------------------------------------",
    "Pick a gathering or crafting profession from the sidebar on the left to get started.",
    "",
    "These guides are built specifically for |cFF1EFF00WOW:Forever|r, sourced from",
    "wow-professions.com/forever and checked in-game.",
    "",
    "----------------------------------------------------------------------------------------------",
    "PREFACE",
    "----------------------------------------------------------------------------------------------",
    "|cFF33FF99Vendors/Trainers|r have faction hostility indicators:",
    "|cFFFF0000[H]|r: Friendly with Horde",
    "|cFF66B2FF[A]|r: Friendly with Alliance",
    "|cFFFFD700[N]|r: Neutral",
    "",
    "Some recipes, plans, schematics, formulas, and patterns may require completing |cFFFFD700[! Quests]|r",
    "or are of |cFFFF8000[Limited supply]|r, so you will have to either camp their vendor or purchase",
    "from the |cFFFFFF00[Auction House]|r",
    "",
    "NOTE: Every route on every page is |cFF1EFF00VERIFIED|r against wow-professions.com's Forever guide.",
    "Anything specific to one profession - an untested skill range, a beta disclaimer, a routing",
    "quirk - is noted on that profession's own page instead of repeated here.",
    "",
    "----------------------------------------------------------------------------------------------",
    "GATHERING",
    "----------------------------------------------------------------------------------------------",
    "|cFF1EFF00Herbalism|r, |cFF1EFF00Mining|r, |cFF1EFF00Skinning|r",
    "",
    "----------------------------------------------------------------------------------------------",
    "CRAFTING",
    "----------------------------------------------------------------------------------------------",
    "|cFF1EFF00Alchemy|r, |cFF1EFF00Blacksmithing|r, |cFF1EFF00Cooking|r, |cFF1EFF00Enchanting|r,",
    "|cFF1EFF00Engineering|r, |cFF1EFF00First Aid|r, |cFF1EFF00Fishing|r, |cFF1EFF00Fishing+Cooking|r,",
    "|cFF1EFF00Leatherworking|r, |cFF1EFF00Lockpicking|r, |cFF1EFF00Tailoring|r",
    "",
    "----------------------------------------------------------------------------------------------",
    "FARMING",
    "----------------------------------------------------------------------------------------------",
    "|cFF1EFF00Wool Farming|r, |cFF1EFF00Silk Farming|r, |cFF1EFF00Leather Farming|r",
    "",
    "----------------------------------------------------------------------------------------------",
    "CAMPING & REPUTATION",
    "----------------------------------------------------------------------------------------------",
    "|cFF1EFF00Camping|r, |cFF1EFF00Merchant's Favor|r",
}

local HUB_DATA = { headerText = "TRADESMAN'S GUIDE" }

local function ShowHub()
    ClearAllGathering()
    currentCraftProfession = nil
    craftTabBar:Hide()
    DisplayContent(HUB_CONTENT, HUB_DATA)
end

ShowHub()

SLASH_PROFGUIDE1 = "/tradeguide"
SLASH_PROFGUIDE2 = "/tg"
SlashCmdList["PROFGUIDE"] = function()
    ShowFrame()
end

-------------------------------------------------------
-- MINIMAP BUTTON
-------------------------------------------------------

local minimapButton = CreateFrame("Button", "TG_MinimapButton", Minimap)
minimapButton:SetWidth(33)
minimapButton:SetHeight(33)
minimapButton:SetPoint("TOPLEFT", Minimap, "TOPLEFT", 0, 0)
minimapButton:SetFrameStrata("MEDIUM")
minimapButton:SetFrameLevel(8)

local overlay = minimapButton:CreateTexture(nil, "OVERLAY")
overlay:SetWidth(56)
overlay:SetHeight(56)
overlay:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
overlay:SetPoint("TOPLEFT", 0, 0)

local icon = minimapButton:CreateTexture(nil, "BACKGROUND")
icon:SetWidth(20)
icon:SetHeight(20)
icon:SetTexture("Interface\\AddOns\\TradeGuide\\icon")
icon:SetPoint("CENTER", 0, 1)

local highlight = minimapButton:CreateTexture(nil, "HIGHLIGHT")
highlight:SetWidth(33)
highlight:SetHeight(33)
highlight:SetTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")
highlight:SetBlendMode("ADD")

minimapButton:SetMovable(true)
minimapButton:EnableMouse(true)
minimapButton:RegisterForClicks("LeftButtonUp")
minimapButton:RegisterForDrag("RightButton")

minimapButton:SetScript("OnClick", function()
    if guideFrame:IsShown() then
        guideFrame:Hide()
    else
        guideFrame:Show()
    end
end)

minimapButton:SetScript("OnDragStart", function()
    minimapButton:StartMoving()
end)

minimapButton:SetScript("OnDragStop", function()
    minimapButton:StopMovingOrSizing()
end)

minimapButton:SetScript("OnEnter", function()
    GameTooltip:SetOwner(minimapButton, "ANCHOR_RIGHT")
    GameTooltip:AddLine("Tradesman's Guide")
    GameTooltip:AddLine("|cFF00FF00Left-click|r to open Tradesman's Guide Window", 1, 1, 1)
    GameTooltip:AddLine("|cFF0080FFRight-click|r and drag to move", 1, 1, 1)
    GameTooltip:Show()
end)

minimapButton:SetScript("OnLeave", function()
    GameTooltip:Hide()
end)

minimapButton:Show()

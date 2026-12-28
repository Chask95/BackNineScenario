pcall(require, "GolfCart/GolfCart_Shared")
pcall(require, "OptionScreens/NewGameScreen")
pcall(require, "OptionScreens/CharacterCreationMain")

BackNine = BackNine or {}

local SPAWN_X = 6005
local SPAWN_Y = 6243
local SPAWN_Z = 0

local MOD_DATA_KEY = "BackNineScenario"
local INIT_FLAG = "BackNineInitialized"
local CART_FLAG = "BackNineCartSpawned"
local ZOMBIES_FLAG = "BackNineZombiesSpawned"
local VEHICLE_SCRIPT = "Base.GolfCart"

local ZOMBIE_MIN_COUNT = 6
local ZOMBIE_MAX_COUNT = 10
local ZOMBIE_MIN_RADIUS = 12
local ZOMBIE_MAX_RADIUS = 28
local ZOMBIE_MIN_SPACING = 3
local PLAYER_SAFE_RADIUS = 8
local ZOMBIE_OUTFIT = "Golfer"
local ZOMBIE_FEMALE_CHANCE = 30
local MAX_DEFERRED_TICKS = 600
local DEFERRED_RETRY_INTERVAL = 10

local VEHICLE_OFFSETS = {
    -- Distance 2-3 cardinal & diagonals
    { 2, 0 }, { -2, 0 }, { 0, 2 }, { 0, -2 },
    { 2, 1 }, { 2, -1 }, { -2, 1 }, { -2, -1 },
    { 1, 2 }, { -1, 2 }, { 1, -2 }, { -1, -2 },
    { 2, 2 }, { 2, -2 }, { -2, 2 }, { -2, -2 },
    { 3, 0 }, { -3, 0 }, { 0, 3 }, { 0, -3 },
    { 3, 1 }, { 3, -1 }, { -3, 1 }, { -3, -1 },
    { 1, 3 }, { -1, 3 }, { 1, -3 }, { -1, -3 },
    -- Distance 4-5 cardinal & diagonals
    { 4, 0 }, { -4, 0 }, { 0, 4 }, { 0, -4 },
    { 3, 2 }, { 3, -2 }, { -3, 2 }, { -3, -2 },
    { 2, 3 }, { -2, 3 }, { 2, -3 }, { -2, -3 },
    { 4, 1 }, { 4, -1 }, { -4, 1 }, { -4, -1 },
    { 1, 4 }, { -1, 4 }, { 1, -4 }, { -1, -4 },
    { 4, 2 }, { 4, -2 }, { -4, 2 }, { -4, -2 },
    { 2, 4 }, { -2, 4 }, { 2, -4 }, { -2, -4 },
    { 5, 0 }, { -5, 0 }, { 0, 5 }, { 0, -5 },
    -- Distance 1 last resort
    { 1, 0 }, { -1, 0 }, { 0, 1 }, { 0, -1 },
}

local GOLF_CLOTHING = {
    Male = {
        Belt = {
            items = { "Base.Belt2" },
        },
        Hat = {
            chance = 75,
            items = {
                "Base.Hat_GolfHat",
                "Base.Hat_GolfHatTINT",
                "Base.Hat_Visor_WhiteTINT",
                "Base.Hat_VisorBlack",
                "Base.Hat_VisorRed",
                "Base.Hat_BaseballCap_WestMapleCountryClub",
                "Base.Hat_BaseballCapTINT",
            },
        },
        Eyes = {
            chance = 35,
            items = {
                "Base.Glasses_Sun",
                "Base.Glasses_SunCheap",
                "Base.Glasses_Aviators",
                "Base.Glasses_Normal",
            },
        },
        Tshirt = {
            items = {
                "Base.Tshirt_PoloTINT",
                "Base.Tshirt_PoloStripedTINT",
            },
        },
        Sweater = {
            chance = 60,
            items = {
                "Base.Jumper_TankTopDiamondTINT",
                "Base.Jumper_TankTopTINT",
                "Base.Jumper_DiamondPatternTINT",
                "Base.Jumper_VNeck",
            },
        },
        Pants = {
            items = {
                "Base.Trousers_SuitWhite",
                "Base.Trousers_SuitTEXTURE",
                "Base.Trousers_DefaultTEXTURE_TINT",
                "Base.Shorts_ShortFormal",
            },
        },
        Hands = {
            chance = 35,
            items = {
                "Base.Gloves_WhiteTINT",
                "Base.Gloves_LeatherGloves",
            },
        },
        Socks = {
            items = {
                "Base.Socks_Ankle",
                "Base.Socks_Long",
            },
        },
        Shoes = {
            items = {
                "Base.Shoes_TrainerTINT",
                "Base.Shoes_Black",
                "Base.Shoes_Brown",
                "Base.Shoes_Random",
            },
        },
    },
    Female = {
        Belt = {
            items = { "Base.Belt2" },
        },
        Hat = {
            chance = 75,
            items = {
                "Base.Hat_GolfHat",
                "Base.Hat_GolfHatTINT",
                "Base.Hat_Visor_WhiteTINT",
                "Base.Hat_VisorBlack",
                "Base.Hat_VisorRed",
                "Base.Hat_BaseballCap_WestMapleCountryClub",
                "Base.Hat_BaseballCapTINT",
            },
        },
        Eyes = {
            chance = 35,
            items = {
                "Base.Glasses_Sun",
                "Base.Glasses_SunCheap",
                "Base.Glasses_Aviators",
                "Base.Glasses_Normal",
                "Base.Glasses_CatsEye_Sun",
            },
        },
        Tshirt = {
            items = {
                "Base.Tshirt_PoloTINT",
                "Base.Tshirt_PoloStripedTINT",
            },
        },
        Sweater = {
            chance = 60,
            items = {
                "Base.Jumper_TankTopDiamondTINT",
                "Base.Jumper_TankTopTINT",
                "Base.Jumper_DiamondPatternTINT",
                "Base.Jumper_VNeck",
            },
        },
        Pants = {
            items = {
                "Base.Trousers_SuitWhite",
                "Base.Trousers_SuitTEXTURE",
                "Base.Trousers_DefaultTEXTURE_TINT",
                "Base.Shorts_ShortFormal",
            },
        },
        Skirt = {
            chance = 35,
            items = {
                "Base.Skirt_Knees",
                "Base.Skirt_Mini",
                "Base.Skirt_Normal",
            },
        },
        Hands = {
            chance = 35,
            items = {
                "Base.Gloves_WhiteTINT",
                "Base.Gloves_LeatherGloves",
            },
        },
        Socks = {
            items = {
                "Base.Socks_Ankle",
                "Base.Socks_Long",
            },
        },
        Shoes = {
            items = {
                "Base.Shoes_TrainerTINT",
                "Base.Shoes_Black",
                "Base.Shoes_Brown",
                "Base.Shoes_Random",
            },
        },
    },
}

BackNine.id = "BackNine"
BackNine.image = "media/lua/client/Challenge/back_nine.png"
BackNine.gameMode = "The Back Nine"
BackNine.world = "Muldraugh, KY"
BackNine.x = SPAWN_X
BackNine.y = SPAWN_Y
BackNine.z = SPAWN_Z
BackNine.hourOfDay = 9

function BackNine.isActiveChallenge()
    if type(getCore) ~= "function" then
        return false
    end
    local core = getCore()
    if not core or type(core.isChallenge) ~= "function" or type(core.getChallengeID) ~= "function" then
        return false
    end
    return core:isChallenge() and core:getChallengeID() == BackNine.id
end

local function filterExistingItems(items)
    local out = {}
    local sm = ScriptManager and ScriptManager.instance or nil
    for _, fullType in ipairs(items) do
        if not sm or type(sm.FindItem) ~= "function" or sm:FindItem(fullType) ~= nil then
            table.insert(out, fullType)
        end
    end
    return out
end

local function buildActiveGolfDef(isFemale)
    local source = isFemale and GOLF_CLOTHING.Female or GOLF_CLOTHING.Male
    local filtered = {}
    for slot, slotDef in pairs(source) do
        local validItems = filterExistingItems(slotDef.items)
        if #validItems > 0 then
            filtered[slot] = {
                chance = slotDef.chance,
                items = validItems,
            }
        end
    end
    return filtered
end

local function dressRandomGolfOutfit(desc)
    if not desc then
        return
    end
    local wornItems = type(desc.getWornItems) == "function" and desc:getWornItems() or nil
    if wornItems and type(wornItems.clear) == "function" then
        wornItems:clear()
    end

    local isFemale = type(desc.isFemale) == "function" and desc:isFemale() or false
    local golfDef = buildActiveGolfDef(isFemale)

    local bottomSlot = "Pants"
    if isFemale and golfDef.Skirt and #golfDef.Skirt.items > 0 then
        local skirtChance = golfDef.Skirt.chance or 35
        if ZombRand(100) < skirtChance then
            bottomSlot = "Skirt"
        end
    end

    local slotOrder = { "Belt", "Socks", "Shoes", bottomSlot, "Tshirt", "Sweater", "Hat", "Eyes", "Hands" }
    for _, slot in ipairs(slotOrder) do
        local slotDef = golfDef[slot]
        if slotDef and #slotDef.items > 0 then
            local shouldWear = (slot == bottomSlot) or (not slotDef.chance) or (ZombRand(100) < slotDef.chance)
            if shouldWear then
                local itemType = slotDef.items[ZombRand(0, #slotDef.items) + 1]
                local item = itemType and type(instanceItem) == "function" and instanceItem(itemType) or nil
                if item and type(desc.setWornItem) == "function" then
                    if ItemBodyLocation and ResourceLocation and type(ItemBodyLocation.get) == "function" and type(ResourceLocation.of) == "function" then
                        desc:setWornItem(ItemBodyLocation.get(ResourceLocation.of(slot)), item)
                    end
                end
            end
        end
    end
end

-- Render thumbnail preview on Build 42 NewGameScreen when no video file is provided.
if NewGameScreen and type(NewGameScreen.updatePreview) == "function" and not NewGameScreen._backNinePreviewHooked then
    NewGameScreen._backNinePreviewHooked = true
    local originalUpdatePreview = NewGameScreen.updatePreview

    function NewGameScreen:updatePreview()
        local result = originalUpdatePreview(self)
        local data = self.selectedItem and self.selectedItem.data or nil
        if data and data.challenge == BackNine and data.thumb and self.richText and self.viewDimensions then
            local maxW = math.floor(tonumber(self.viewDimensions.previewWidth) or 512)
            local maxH = math.floor(tonumber(self.viewDimensions.previewHeight) or 256)
            if maxW > 0 and maxH > 0 then
                local aspect = 2.0
                local drawW = maxW
                local drawH = math.floor(drawW / aspect)
                if drawH > maxH then
                    drawH = maxH
                    drawW = math.floor(drawH * aspect)
                end
                self.richText.text = string.format(" <IMAGECENTRE:%s,%u,%u> ", data.thumb, drawW, drawH)
                self.richText:paginate()
            end
        end
        return result
    end
end

-- Restrict Character Creation clothing options to golf attire when Back Nine is active.
if CharacterCreationMain and not CharacterCreationMain._backNineClothingHooked then
    CharacterCreationMain._backNineClothingHooked = true

    if type(CharacterCreationMain.shouldShowAllOutfits) == "function" then
        local originalShouldShowAllOutfits = CharacterCreationMain.shouldShowAllOutfits
        function CharacterCreationMain:shouldShowAllOutfits()
            if BackNine.isActiveChallenge() then
                return false
            end
            return originalShouldShowAllOutfits(self)
        end
    end

    if type(CharacterCreationMain.initClothing) == "function" then
        local originalInitClothing = CharacterCreationMain.initClothing
        function CharacterCreationMain:initClothing()
            if BackNine.isActiveChallenge() then
                self.clothingWidgets = {}
                self.clothingDebugCreated = false
                local desc = MainScreen and MainScreen.instance and MainScreen.instance.desc or nil
                local isFemale = desc and type(desc.isFemale) == "function" and desc:isFemale() or false
                self:doClothingCombo(buildActiveGolfDef(isFemale), true)
                self:arrangeClothingUI()
                return
            end
            return originalInitClothing(self)
        end
    end

    if type(CharacterCreationMain.randomGenericOutfit) == "function" then
        local originalRandomGenericOutfit = CharacterCreationMain.randomGenericOutfit
        function CharacterCreationMain:randomGenericOutfit()
            if BackNine.isActiveChallenge() then
                local desc = MainScreen and MainScreen.instance and MainScreen.instance.desc or nil
                if not desc then
                    return originalRandomGenericOutfit(self)
                end
                dressRandomGolfOutfit(desc)
                if self.avatarPanel and type(self.avatarPanel.setSurvivorDesc) == "function" then
                    self.avatarPanel:setSurvivorDesc(desc)
                end
                self.clothingDebugCreated = false
                self:initClothing()
                self:disableBtn()
                return
            end
            return originalRandomGenericOutfit(self)
        end
    end
end

local function isWaterSquare(sq)
    if not sq then
        return true
    end
    if type(sq.isWaterSquare) == "function" and sq:isWaterSquare() then
        return true
    end
    if IsoFlagType and IsoFlagType.water and type(sq.Is) == "function" and sq:Is(IsoFlagType.water) then
        return true
    end
    return false
end

local function isDryWalkableSquare(sq)
    if not sq then
        return false
    end
    if type(sq.getFloor) == "function" and not sq:getFloor() then
        return false
    end
    if isWaterSquare(sq) then
        return false
    end
    if type(sq.isOutside) == "function" and not sq:isOutside() then
        return false
    end
    if type(sq.isSolid) == "function" and sq:isSolid() then
        return false
    end
    if type(sq.isSolidTrans) == "function" and sq:isSolidTrans() then
        return false
    end
    if type(sq.HasTree) == "function" and sq:HasTree() then
        return false
    end
    if type(sq.isFree) == "function" and not sq:isFree(false) then
        return false
    end
    return true
end

local function isClearForVehicle(sq)
    if not isDryWalkableSquare(sq) then
        return false
    end
    if type(sq.getVehicleContainer) == "function" and sq:getVehicleContainer() then
        return false
    end
    return true
end

local function isOpenFloorSquare(sq)
    if not isClearForVehicle(sq) then
        return false
    end
    if type(sq.getObjects) == "function" then
        local objs = sq:getObjects()
        if objs and type(objs.size) == "function" and objs:size() > 1 then
            return false
        end
    end
    return true
end

local function collectVehicleSpawnSquares(cell, originX, originY, originZ)
    local candidates = {}
    local seen = {}
    if not cell then
        return candidates
    end

    local function pushSquare(sq)
        if not sq then
            return
        end
        local key = tostring(sq:getX()) .. "," .. tostring(sq:getY()) .. "," .. tostring(sq:getZ())
        if not seen[key] then
            seen[key] = true
            table.insert(candidates, sq)
        end
    end

    local function hasDryNeighbors(tx, ty)
        local n = cell:getGridSquare(tx, ty - 1, originZ)
        local s = cell:getGridSquare(tx, ty + 1, originZ)
        local e = cell:getGridSquare(tx + 1, ty, originZ)
        local w = cell:getGridSquare(tx - 1, ty, originZ)
        return isDryWalkableSquare(n) and isDryWalkableSquare(s) and isDryWalkableSquare(e) and isDryWalkableSquare(w)
    end

    -- Pass 1: open floor-only squares with dry walkable orthogonal neighbors.
    for _, off in ipairs(VEHICLE_OFFSETS) do
        local tx = originX + off[1]
        local ty = originY + off[2]
        local sq = cell:getGridSquare(tx, ty, originZ)
        if isOpenFloorSquare(sq) and hasDryNeighbors(tx, ty) then
            pushSquare(sq)
        end
    end

    -- Pass 2: clear dry walkable squares with dry walkable orthogonal neighbors.
    for _, off in ipairs(VEHICLE_OFFSETS) do
        local tx = originX + off[1]
        local ty = originY + off[2]
        local sq = cell:getGridSquare(tx, ty, originZ)
        if isClearForVehicle(sq) and hasDryNeighbors(tx, ty) then
            pushSquare(sq)
        end
    end

    -- Pass 3: any clear dry walkable square.
    for _, off in ipairs(VEHICLE_OFFSETS) do
        local sq = cell:getGridSquare(originX + off[1], originY + off[2], originZ)
        if isClearForVehicle(sq) then
            pushSquare(sq)
        end
    end

    -- Final fallbacks.
    pushSquare(cell:getGridSquare(originX + 2, originY, originZ))
    pushSquare(cell:getGridSquare(originX, originY, originZ))

    return candidates
end

local function isVehicleInWorld(vehicle)
    if not vehicle then
        return false
    end
    if type(vehicle.getSquare) == "function" and vehicle:getSquare() == nil then
        return false
    end
    if type(vehicle.getChunk) == "function" and vehicle:getChunk() == nil then
        return false
    end
    return true
end

local function prepareCartCondition(vehicle)
    if GolfCart and type(GolfCart.prepareReadyToDrive) == "function" then
        GolfCart.prepareReadyToDrive(vehicle, nil)
        return
    end

    if type(vehicle.repair) == "function" then
        vehicle:repair()
    end

    local batPart = type(vehicle.getPartById) == "function" and vehicle:getPartById("Battery") or nil
    if batPart then
        if type(batPart.setCondition) == "function" then
            batPart:setCondition(100)
        end
        local batItem = type(batPart.getInventoryItem) == "function" and batPart:getInventoryItem() or nil
        if batItem then
            if type(batItem.setCurrentUsesFloat) == "function" then
                batItem:setCurrentUsesFloat(1.0)
            elseif type(batItem.setUsedDelta) == "function" then
                batItem:setUsedDelta(1.0)
            end
        end
    end
end

local function stockCartCargo(vehicle)
    if not vehicle or type(vehicle.getPartById) ~= "function" then
        return
    end

    local cargoPart = vehicle:getPartById("TruckBed")
    local container = cargoPart and type(cargoPart.getItemContainer) == "function" and cargoPart:getItemContainer() or nil
    if not container then
        local seatPart = vehicle:getPartById("SeatFrontRight")
        container = seatPart and type(seatPart.getItemContainer) == "function" and seatPart:getItemContainer() or nil
    end

    if container then
        if type(container.AddItem) == "function" then
            container:AddItem("Base.Golfclub")
            container:AddItem("Base.GolfBall")
            container:AddItem("Base.GolfBall")
        end
        if type(container.setExplored) == "function" then
            container:setExplored(true)
        end
    end

    if GolfCart and type(GolfCart.updateCargoVisuals) == "function" then
        GolfCart.updateCargoVisuals(vehicle, true)
    end
end

local function spawnStartingCart(cell, playerObj, originX, originY, originZ)
    local candidates = collectVehicleSpawnSquares(cell, originX, originY, originZ)
    local dir = (IsoDirections and IsoDirections.S) or nil
    local rwb = nil
    if type(getWorld) == "function" then
        local world = getWorld()
        rwb = world and type(world.getRandomizedWorldBase) == "function" and world:getRandomizedWorldBase() or nil
    end

    local vehicle = nil
    local chosenSq = nil

    for _, sq in ipairs(candidates) do
        if type(addVehicleDebug) == "function" then
            local ok, res = pcall(addVehicleDebug, VEHICLE_SCRIPT, dir, nil, sq)
            if not ok then
                print("[BackNine] addVehicleDebug failed: " .. tostring(res))
            elseif isVehicleInWorld(res) then
                vehicle = res
                chosenSq = sq
                break
            end
        end

        if rwb and type(rwb.addVehicle) == "function" then
            local chunk = type(sq.getChunk) == "function" and sq:getChunk() or nil
            local ok, res = pcall(function()
                return rwb:addVehicle(sq, chunk, nil, VEHICLE_SCRIPT, nil, dir, nil)
            end)
            if not ok then
                print("[BackNine] RandomizedWorldBase:addVehicle failed: " .. tostring(res))
            elseif isVehicleInWorld(res) then
                vehicle = res
                chosenSq = sq
                break
            end
        end
    end

    if not vehicle or not chosenSq then
        print(string.format("[BackNine] Unable to place %s near (%d, %d, %d); will retry.", VEHICLE_SCRIPT, originX, originY, originZ))
        return nil
    end

    prepareCartCondition(vehicle)

    if type(vehicle.setLocked) == "function" then
        vehicle:setLocked(false)
    end
    if type(vehicle.setAlarmed) == "function" then
        vehicle:setAlarmed(false)
    end
    if type(vehicle.setPreviouslyMoved) == "function" then
        vehicle:setPreviouslyMoved(true)
    end

    local keyAdded = false
    if type(vehicle.createVehicleKey) == "function" and playerObj and type(playerObj.getInventory) == "function" then
        local key = vehicle:createVehicleKey()
        local inv = playerObj:getInventory()
        if key and inv and type(inv.AddItem) == "function" then
            inv:AddItem(key)
            keyAdded = true
        end
    end

    stockCartCargo(vehicle)
    print(string.format("[BackNine] Spawned %s at (%d, %d, %d), key=%s", VEHICLE_SCRIPT, chosenSq:getX(), chosenSq:getY(), chosenSq:getZ(), tostring(keyAdded)))
    return vehicle
end

local function clearImmediateSpawnArea(cell, originX, originY, originZ, safeRadius)
    if not cell or type(cell.getZombieList) ~= "function" then
        return
    end
    local zList = cell:getZombieList()
    if not zList or type(zList.size) ~= "function" or type(zList.get) ~= "function" then
        return
    end

    local rSq = safeRadius * safeRadius
    for i = zList:size() - 1, 0, -1 do
        local zombie = zList:get(i)
        if zombie then
            local zz = (type(zombie.getZ) == "function" and zombie:getZ()) or originZ
            if zz == originZ then
                local dx = zombie:getX() - originX
                local dy = zombie:getY() - originY
                if (dx * dx + dy * dy) <= rSq then
                    if type(zombie.removeFromWorld) == "function" then
                        zombie:removeFromWorld()
                    end
                    if type(zombie.removeFromSquare) == "function" then
                        zombie:removeFromSquare()
                    end
                end
            end
        end
    end
end

local function spawnSingleGolfer(zx, zy, zz)
    if type(addZombiesInOutfit) ~= "function" then
        return false
    end

    local ok, list = pcall(addZombiesInOutfit, zx, zy, zz, 1, ZOMBIE_OUTFIT, ZOMBIE_FEMALE_CHANCE)
    if ok and list and (type(list.size) ~= "function" or list:size() > 0) then
        return true
    end

    local okFallback, listFallback = pcall(addZombiesInOutfit, zx, zy, zz, 1, nil, ZOMBIE_FEMALE_CHANCE)
    if okFallback and listFallback and (type(listFallback.size) ~= "function" or listFallback:size() > 0) then
        return true
    end

    return false
end

local function spawnGolferZombies(cell, originX, originY, originZ)
    if not cell or type(addZombiesInOutfit) ~= "function" then
        return 0
    end

    local targetCount = ZombRand(ZOMBIE_MIN_COUNT, ZOMBIE_MAX_COUNT + 1)
    local usedSpots = {}
    local spawned = 0
    local minSpacingSq = ZOMBIE_MIN_SPACING * ZOMBIE_MIN_SPACING
    local twoPi = math.pi * 2.0

    for _ = 1, 80 do
        if spawned >= targetCount then
            break
        end

        local angle = ZombRandFloat(0.0, twoPi)
        local dist = ZombRandFloat(ZOMBIE_MIN_RADIUS + 1.0, ZOMBIE_MAX_RADIUS - 0.5)
        local zx = math.floor(originX + math.cos(angle) * dist + 0.5)
        local zy = math.floor(originY + math.sin(angle) * dist + 0.5)

        local dx = zx - originX
        local dy = zy - originY
        local actualDist = math.sqrt(dx * dx + dy * dy)

        if actualDist >= ZOMBIE_MIN_RADIUS and actualDist <= ZOMBIE_MAX_RADIUS then
            local tooClose = false
            for _, spot in ipairs(usedSpots) do
                local sx = zx - spot[1]
                local sy = zy - spot[2]
                if (sx * sx + sy * sy) < minSpacingSq then
                    tooClose = true
                    break
                end
            end

            if not tooClose then
                local sq = cell:getGridSquare(zx, zy, originZ)
                if isDryWalkableSquare(sq) and spawnSingleGolfer(zx, zy, originZ) then
                    spawned = spawned + 1
                    table.insert(usedSpots, { zx, zy })
                end
            end
        end
    end

    return spawned
end

local function getFlag(playerObj, flagName)
    if ModData and type(ModData.getOrCreate) == "function" then
        local globalData = ModData.getOrCreate(MOD_DATA_KEY)
        if globalData and globalData[flagName] == true then
            return true
        end
    end
    if playerObj and type(playerObj.getModData) == "function" then
        local pData = playerObj:getModData()
        if pData and pData[flagName] == true then
            return true
        end
    end
    return false
end

local function setFlag(playerObj, flagName, value)
    if ModData and type(ModData.getOrCreate) == "function" then
        local globalData = ModData.getOrCreate(MOD_DATA_KEY)
        if globalData then
            globalData[flagName] = value
        end
    end
    if playerObj and type(playerObj.getModData) == "function" then
        local pData = playerObj:getModData()
        if pData then
            pData[flagName] = value
        end
    end
end

function BackNine.isInitialized(playerObj)
    return getFlag(playerObj, INIT_FLAG)
end

function BackNine.markInitialized(playerObj)
    setFlag(playerObj, INIT_FLAG, true)
end

local deferredTickFn = nil
local deferredTicks = 0

local function clearDeferredInit()
    if deferredTickFn and Events and Events.OnTick and type(Events.OnTick.Remove) == "function" then
        Events.OnTick.Remove(deferredTickFn)
    end
    deferredTickFn = nil
    deferredTicks = 0
end

local function scheduleDeferredInit()
    if deferredTickFn or not (Events and Events.OnTick and type(Events.OnTick.Add) == "function") then
        return
    end
    deferredTicks = 0
    deferredTickFn = function()
        deferredTicks = deferredTicks + 1
        if not BackNine.isActiveChallenge() then
            clearDeferredInit()
            return
        end
        if deferredTicks > MAX_DEFERRED_TICKS then
            print("[BackNine] Timed out waiting to finish scenario initialization.")
            clearDeferredInit()
            return
        end
        if (deferredTicks % DEFERRED_RETRY_INTERVAL) ~= 0 then
            return
        end
        local playerObj = type(getPlayer) == "function" and getPlayer() or nil
        local cell = type(getCell) == "function" and getCell() or nil
        if playerObj and BackNine.isInitialized(playerObj) then
            clearDeferredInit()
            return
        end
        if playerObj and cell and cell:getGridSquare(SPAWN_X, SPAWN_Y, SPAWN_Z) then
            if BackNine.initializeScenario() then
                clearDeferredInit()
            end
        end
    end
    Events.OnTick.Add(deferredTickFn)
end

function BackNine.initializeScenario()
    if not BackNine.isActiveChallenge() then
        return false
    end

    local playerObj = type(getPlayer) == "function" and getPlayer() or nil
    local cell = type(getCell) == "function" and getCell() or nil
    if not playerObj or not cell then
        return false
    end

    if BackNine.isInitialized(playerObj) then
        return false
    end

    local originSq = cell:getGridSquare(SPAWN_X, SPAWN_Y, SPAWN_Z)
    if not originSq then
        scheduleDeferredInit()
        return false
    end

    local zombiesSpawned = getFlag(playerObj, ZOMBIES_FLAG)
    if not zombiesSpawned then
        clearImmediateSpawnArea(cell, SPAWN_X, SPAWN_Y, SPAWN_Z, PLAYER_SAFE_RADIUS)
        local spawnedCount = spawnGolferZombies(cell, SPAWN_X, SPAWN_Y, SPAWN_Z)
        setFlag(playerObj, ZOMBIES_FLAG, true)
        zombiesSpawned = true
        print(string.format("[BackNine] Spawned %d %s zombies near (%d, %d, %d).", spawnedCount, ZOMBIE_OUTFIT, SPAWN_X, SPAWN_Y, SPAWN_Z))
    end

    local cartSpawned = getFlag(playerObj, CART_FLAG)
    if not cartSpawned then
        local cart = spawnStartingCart(cell, playerObj, SPAWN_X, SPAWN_Y, SPAWN_Z)
        if cart then
            setFlag(playerObj, CART_FLAG, true)
            cartSpawned = true
        else
            scheduleDeferredInit()
            return false
        end
    end

    if cartSpawned and zombiesSpawned then
        clearDeferredInit()
        BackNine.markInitialized(playerObj)
        return true
    end

    return false
end

BackNine.OnGameStart = function()
    BackNine.initializeScenario()
end

BackNine.OnInitWorld = function()
    if SandboxVars then
        SandboxVars.StartMonth = 7
        SandboxVars.StartDay = 9
        SandboxVars.StartTime = 2
        SandboxVars.EnableVehicles = true
    end

    if not BackNine._gameStartHooked and Events and Events.OnGameStart then
        BackNine._gameStartHooked = true
        Events.OnGameStart.Add(BackNine.OnGameStart)
    end
end

BackNine.AddPlayer = function(playerNum, playerObj)
end

BackNine.RemovePlayer = function(playerObj)
end

BackNine.Render = function()
end

BackNine.Add = function()
    if ChallengeList then
        for _, entry in ipairs(ChallengeList) do
            if entry == BackNine or entry.id == BackNine.id then
                return
            end
        end
    end
    if type(addChallenge) == "function" then
        addChallenge(BackNine)
    end
end

if Events and Events.OnChallengeQuery then
    Events.OnChallengeQuery.Add(BackNine.Add)
end

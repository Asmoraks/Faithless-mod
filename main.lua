local mod = RegisterMod("Test Mod", 1)

local FLASH_DRIVE_ID = Isaac.GetItemIdByName("Flash Drive")

function mod:OnEvaluateCache(player, cacheFlag)
    if cacheFlag == CacheFlag.CACHE_DAMAGE then
        local itemCount = player:GetCollectibleNum(FLASH_DRIVE_ID)
        if itemCount > 0 then
            player.Damage = player.Damage + (2 * itemCount)
        end
    end
end

mod:AddCallback(ModCallbacks.MC_EVALUATE_CACHE, mod.OnEvaluateCache)
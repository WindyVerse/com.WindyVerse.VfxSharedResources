local IsOpaqueSupport = class("IsOpaqueSupport")

Behavior()

Property = {}

function IsOpaqueSupport:OnStarted()
    -- 获取当前地图的MapData
    local mapData = CS.ShanghaiWindy.Core.MapDataManager.Instance.currentMap
    --禁用自身脚本所在的物体(目前用于冲击波在不支持的地图上禁用)
    if mapData.isOpaque == false then
        self.gameObject:SetActive(false)
    end
end

return IsOpaqueSupport

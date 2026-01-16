local isHoldingMiddleMouse = false
local currentFOV = Config.DefaultFOV
local targetFOV = Config.DefaultFOV
local zoomCam = nil
local isCamActive = false

local function InitCamera()
    if not DoesCamExist(zoomCam) then
        zoomCam = CreateCam("DEFAULT_SCRIPTED_CAMERA", true)
    end
end

Citizen.CreateThread(function()
    InitCamera()
    
    while true do
        Citizen.Wait(0)
        
        if IsDisabledControlPressed(0, 348) or IsControlPressed(0, 348) then
            if not isHoldingMiddleMouse then
                isHoldingMiddleMouse = true
                targetFOV = Config.ZoomFOV
                
                if not isCamActive then
                    local coords = GetGameplayCamCoord()
                    local rot = GetGameplayCamRot(2)
                    SetCamCoord(zoomCam, coords.x, coords.y, coords.z)
                    SetCamRot(zoomCam, rot.x, rot.y, rot.z, 2)
                    SetCamFov(zoomCam, currentFOV)
                    SetCamActive(zoomCam, true)
                    RenderScriptCams(true, false, 0, true, false)
                    isCamActive = true
                end
                
                if Config.EnableSound then
                    PlaySoundFrontend(-1, "SELECT", "HUD_FRONTEND_DEFAULT_SOUNDSET", false)
                end
            end
        else
            if isHoldingMiddleMouse then
                isHoldingMiddleMouse = false
                targetFOV = Config.DefaultFOV
                
                if Config.EnableSound then
                    PlaySoundFrontend(-1, "BACK", "HUD_FRONTEND_DEFAULT_SOUNDSET", false)
                end
            end
        end
    end
end)

Citizen.CreateThread(function()
    while true do
        if isCamActive and DoesCamExist(zoomCam) then
            Citizen.Wait(0)
            
            local gameplayCamCoord = GetGameplayCamCoord()
            local gameplayCamRot = GetGameplayCamRot(2)
            
            SetCamCoord(zoomCam, gameplayCamCoord.x, gameplayCamCoord.y, gameplayCamCoord.z)
            SetCamRot(zoomCam, gameplayCamRot.x, gameplayCamRot.y, gameplayCamRot.z, 2)
            
            local diff = targetFOV - currentFOV
            currentFOV = currentFOV + (diff * Config.SmoothSpeed * GetFrameTime())
            
            SetCamFov(zoomCam, currentFOV)
            
            if not isHoldingMiddleMouse and math.abs(currentFOV - Config.DefaultFOV) < 0.3 then
                RenderScriptCams(false, false, 0, true, false)
                SetCamActive(zoomCam, false)
                isCamActive = false
                currentFOV = Config.DefaultFOV
            end
        else
            Citizen.Wait(100)
        end
    end
end)


AddEventHandler('onResourceStop', function(resourceName)
    if GetCurrentResourceName() == resourceName then
        if DoesCamExist(zoomCam) then
            RenderScriptCams(false, false, 0, true, false)
            DestroyCam(zoomCam, false)
        end
    end
end)

-- رسالة عند التحميل
-- Citizen.CreateThread(function()
--     Citizen.Wait(2000)
--     TriggerEvent('chat:addMessage', {
--         color = {0, 255, 128},
--         args = {'Zoom', 'اضغط مع الاستمرار على زر الماوس الأوسط للزوم'}
--     })
-- end)
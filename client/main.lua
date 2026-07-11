----------------------------------------------------------
-- BC-AFK
-- Client Main AFK Detection
----------------------------------------------------------

local bypass = false


----------------------------------------------------------
-- Receive Staff Bypass
----------------------------------------------------------

RegisterNetEvent(
    "bc-afk:setBypass",
    function(state)

        bypass = state

        BCClient.Debug(
            "Bypass:",
            state
        )

    end
)



----------------------------------------------------------
-- Player Activity Check
----------------------------------------------------------

local function PlayerActive()

    if Config.DetectKeyboard then

        if BCClient.HasKeyboardInput() then

            return true

        end

    end


    if Config.DetectMouse then

        if BCClient.HasMouseInput() then

            return true

        end

    end


    if Config.DetectCamera then

        if BCClient.CameraMoved() then

            return true

        end

    end


    return false

end



----------------------------------------------------------
-- AFK Detection Thread
----------------------------------------------------------

CreateThread(function()

    while true do

        Wait(Config.CheckInterval)


        if not bypass then


            local active =
                PlayerActive()



            if active then


                BCClient.ResetAFK()



            else


                local afkTime =
                    BCClient.GetAFKTime()



                --------------------------------------------------
                -- Warning Stage
                --------------------------------------------------

                if afkTime >= Config.WarningTime
                and not BCClient.WarningShown then


                    BCClient.WarningShown = true


                    TriggerServerEvent(
                        "bc-afk:playerAFK"
                    )


                    BCClient.ShowWarning(

                        Config.KickTime - afkTime

                    )


                    BCClient.Debug(
                        "AFK Warning Triggered"
                    )


                end



                --------------------------------------------------
                -- Countdown Update
                --------------------------------------------------

                if BCClient.WarningShown then


                    local remaining =
                        Config.KickTime - afkTime



                    if remaining > 0 then


                        BCClient.UpdateCountdown(
                            remaining
                        )


                    end


                end



                --------------------------------------------------
                -- Kick Player
                --------------------------------------------------

                if afkTime >= Config.KickTime
                and not BCClient.IsAFK then


                    BCClient.IsAFK = true


                    TriggerServerEvent(
                        "bc-afk:kickPlayer"
                    )


                end


            end


        end


    end

end)



----------------------------------------------------------
-- Resource Start Reset
----------------------------------------------------------

AddEventHandler(
    "onClientResourceStart",
    function(resource)

        if resource ==
        GetCurrentResourceName() then


            BCClient.ResetAFK()


        end

    end
)
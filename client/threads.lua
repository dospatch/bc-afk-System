----------------------------------------------------------
-- BC-AFK
-- Client Background Threads
----------------------------------------------------------

----------------------------------------------------------
-- Countdown UI Thread
----------------------------------------------------------

CreateThread(function()

    while true do

        Wait(1000)


        if BCClient.WarningShown then


            local afkTime =
                BCClient.GetAFKTime()



            local remaining =
                Config.KickTime - afkTime



            if remaining > 0 then


                BCClient.UpdateCountdown(
                    remaining
                )


            else


                BCClient.HideWarning()


            end


        end


    end

end)



----------------------------------------------------------
-- Vehicle AFK Protection Thread
----------------------------------------------------------

CreateThread(function()

    while true do

        Wait(5000)


        if Config.DetectVehicle then


            if BCClient.InVehicle() then


                BCClient.Debug(
                    "Player is in vehicle"
                )


            end


        end


    end

end)



----------------------------------------------------------
-- Idle Animation Thread
----------------------------------------------------------

CreateThread(function()

    while true do

        Wait(30000)


        if BCClient.WarningShown then


            local ped =
                PlayerPedId()



            if not IsPedInAnyVehicle(
                ped,
                false
            ) then


                RequestAnimDict(
                    "amb@world_human_stand_mobile@male@text@base"
                )


                while not HasAnimDictLoaded(
                    "amb@world_human_stand_mobile@male@text@base"
                ) do

                    Wait(10)

                end


                TaskPlayAnim(

                    ped,

                    "amb@world_human_stand_mobile@male@text@base",

                    "base",

                    8.0,

                    -8.0,

                    -1,

                    49,

                    0,

                    false,

                    false,

                    false

                )


            end


        end


    end

end)



----------------------------------------------------------
-- Performance Debug Thread
----------------------------------------------------------

CreateThread(function()

    while true do

        Wait(60000)


        BCClient.Debug(
            "AFK Time:",
            BCClient.GetAFKTime()
        )


    end

end)
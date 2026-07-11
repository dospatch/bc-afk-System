----------------------------------------------------------
-- BC-AFK
-- Client NUI Handler
----------------------------------------------------------

----------------------------------------------------------
-- Show AFK Warning UI
----------------------------------------------------------

RegisterNetEvent(
    "bc-afk:showWarning",
    function(time)

        SendNUIMessage({

            action = "warning",

            timer = time,

            title = "BC-AFK",

            message = Config.Messages.Warning

        })

        SetNuiFocus(
            false,
            false
        )

    end
)



----------------------------------------------------------
-- Hide AFK UI
----------------------------------------------------------

RegisterNetEvent(
    "bc-afk:hideWarning",
    function()

        SendNUIMessage({

            action = "hide"

        })

    end
)



----------------------------------------------------------
-- Update Countdown
----------------------------------------------------------

RegisterNetEvent(
    "bc-afk:updateTimer",
    function(time)

        SendNUIMessage({

            action = "update",

            timer = time

        })

    end
)



----------------------------------------------------------
-- NUI Message Helper Events
----------------------------------------------------------

RegisterNetEvent(
    "bc-afk:notify",
    function(message)

        SendNUIMessage({

            action = "notify",

            message = message

        })

    end
)



----------------------------------------------------------
-- Hide UI On Resource Stop
----------------------------------------------------------

AddEventHandler(
    "onResourceStop",
    function(resource)

        if resource ==
        GetCurrentResourceName() then


            SendNUIMessage({

                action = "hide"

            })


        end

    end
)
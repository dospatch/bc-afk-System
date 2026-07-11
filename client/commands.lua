----------------------------------------------------------
-- BC-AFK
-- Client Commands
----------------------------------------------------------


----------------------------------------------------------
-- /afk
-- Shows current AFK timer
----------------------------------------------------------

RegisterCommand(
    "afk",
    function()

        local time =
            BCClient.GetAFKTime()


        local minutes =
            math.floor(time / 60)


        local seconds =
            time % 60



        BCClient.Notify(

            ("You have been inactive for %02d:%02d")
            :format(
                minutes,
                seconds
            )

        )

    end
)



----------------------------------------------------------
-- /afktime
-- Detailed AFK Information
----------------------------------------------------------

RegisterCommand(
    "afktime",
    function()


        local time =
            BCClient.GetAFKTime()



        local remaining =
            Config.KickTime - time



        if remaining < 0 then

            remaining = 0

        end



        BCClient.Notify(

            ("AFK Time: %s seconds | Kick in: %s seconds")
            :format(

                time,

                remaining

            )

        )


    end
)



----------------------------------------------------------
-- /afkhelp
-- Command List
----------------------------------------------------------

RegisterCommand(
    "afkhelp",
    function()


        BCClient.Notify(
            "BC-AFK Commands: /afk /afktime"
        )


    end
)



----------------------------------------------------------
-- /afkreset
-- Developer Testing Command
----------------------------------------------------------

RegisterCommand(
    "afkreset",
    function()


        BCClient.ResetAFK()


        BCClient.Notify(
            "Your AFK timer has been reset."
        )


    end
)



----------------------------------------------------------
-- Keybind Reset (Optional)
----------------------------------------------------------

RegisterKeyMapping(

    "afkreset",

    "Reset BC-AFK Timer",

    "keyboard",

    "F5"

)
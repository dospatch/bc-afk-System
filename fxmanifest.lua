fx_version 'cerulean'

game 'gta5'


author 'BC Gaming Development'

description 'BC-AFK Pro | Advanced Anti-AFK System'

version '2.0.0'


lua54 'yes'


shared_scripts {

    'config.lua',

    'shared/utils.lua',

    'shared/locale.lua'

}


client_scripts {

    'client/utils.lua',

    'client/main.lua',

    'client/nui.lua',

    'client/threads.lua',

    'client/commands.lua'

}


server_scripts {

    'server/framework.lua',

    'server/permissions.lua',

    'server/webhook.lua',

    'server/commands.lua',

    'server/callbacks.lua',

    'server/main.lua'

}


ui_page 'html/index.html'


files {

    'html/index.html',

    'html/style.css',

    'html/app.js'

}


exports {

    'IsPlayerAFK',

    'GetAFKPlayers',

    'ResetPlayerAFK'

}
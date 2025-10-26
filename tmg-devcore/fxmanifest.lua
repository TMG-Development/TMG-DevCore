fx_version 'cerulean'
game 'gta5'

author 'TMG-Development'
description 'TMG-DevCore Core Framework (oxmysql)'
version '1.0.0'

shared_scripts {
    '@oxmysql/lib/MySQL.lua',
    'config/*.lua'
}

server_scripts {
    'server/database.lua',
    'server/player.lua',
    'server/commands.lua'
}

client_scripts {
    'client/main.lua'
}

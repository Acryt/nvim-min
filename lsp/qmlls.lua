return {
    cmd = { 'qmlls' }, -- Если бинарник не в PATH, укажите полный путь, например '/usr/lib/qt6/bin/qmlls'
    filetypes = { 'qml', 'qmljs' },
    root_markers = {
        '.qmlls.ini',
        'CMakeLists.txt',
        '.git',
        'shell.qml'
    },
}

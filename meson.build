project('2048', 'c',
  version: '1.0.0',
  default_options: [
    'warning_level=3', # default is 1 (-Wall), 2 (-Wall -Wextra), 3 (-Wall -Wextra -Wpedantic)
    'buildtype=release',
    'c_std=gnu17'
  ]
)

executable('2048', 'src/main.c', 'src/board.c', 'src/io.c', install: true)

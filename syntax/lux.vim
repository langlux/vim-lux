if exists("b:current_syntax")
  finish
endif

" Comments
syn match luxComment "#.*$" contains=@Spell

" Strings
syn region luxString start=+"+ skip=+\\\\\|\\"+ end=+"+

" Numbers, Clock (HH:MM) and Durations (50ms, 5s, 2m, 1h, 7d)
syn match luxClock "\<\d\{2\}:\d\{2\}\>"
syn match luxDuration "\<\d\+\(\.\d\+\)\?\(ms\|s\|m\|h\|d\)\>"
syn match luxNumber "\<\d\+\(\.\d\+\)\?\>"

" Booleans
syn keyword luxBoolean true false

" Top-level declarations & structure
syn keyword luxKeyword include const enum persist state service device template rule from toggle bind to test assert init
syn keyword luxBlock when where do after
syn keyword luxDeviceProp host service topic pin name model id map as expose

" Logical & timing modifiers
syn keyword luxModifier and or not between debounce hold for
syn keyword luxSpecialVar time

" Built-in drivers & services
syn keyword luxDriver mqtt wb z2m homie homekit prometheus

" Built-in HomeKit / Hardware Kinds (all 34 types)
syn keyword luxKind lightbulb switch outlet fan fan_v2 thermostat heater_cooler humidifier air_purifier
syn keyword luxKind filter_maintenance slat window_covering window door garage_door lock
syn keyword luxKind valve faucet irrigation security_system doorbell stateless_switch battery
syn keyword luxKind temperature humidity illuminance co2 co air_quality leak motion occupancy contact smoke

" Device.Control and Enum.Member references (e.g. hall_light.K1, HeatLeak.wet)
syn match luxDeviceRef "\<[A-Za-z_][A-Za-z0-9_-]*\.[A-Za-z_][A-Za-z0-9_-]*\>"

" Operators
syn match luxOperator "\(==\|!=\|<=\|>=\|<\|>\|=\|!\)"

" Highlighting links
hi def link luxComment     Comment
hi def link luxString      String
hi def link luxClock       Number
hi def link luxDuration    Number
hi def link luxNumber      Number
hi def link luxBoolean     Boolean
hi def link luxKeyword     Keyword
hi def link luxBlock       Conditional
hi def link luxDeviceProp  Type
hi def link luxModifier    Operator
hi def link luxSpecialVar  Special
hi def link luxDriver      Constant
hi def link luxKind        Type
hi def link luxDeviceRef   Identifier
hi def link luxOperator    Operator

let b:current_syntax = "lux"

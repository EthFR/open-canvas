  ;; Function 11347
  ;; Exports: bi = pencil_path_effect_make_discrete
  (func $pencil_path_effect_make_discrete (type 98) (param f32 f32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 12
    i32.add
    local.get 0
    local.get 1
    local.get 2
    call $via_path_effect_make_discrete_5169
    local.get 3
    i32.load offset=12
    local.get 3
    i32.const 16
    i32.add
    global.set 0)

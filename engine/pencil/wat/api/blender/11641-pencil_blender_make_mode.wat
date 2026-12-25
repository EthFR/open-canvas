  ;; Function 11641
  ;; Exports: Uc = pencil_blender_make_mode
  (func $pencil_blender_make_mode (type 1) (param i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    i32.const 12
    i32.add
    local.get 0
    call $fn_821
    local.get 1
    i32.load offset=12
    local.get 1
    i32.const 16
    i32.add
    global.set 0)

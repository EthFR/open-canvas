  ;; Function 11373
  ;; Exports: rh = pencil_path_is_rrect
  (func $pencil_path_is_rrect (type 3) (param $path i32) (param $roundedRectOut i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 2
    global.set 0
    local.get 2
    i32.const 0
    i32.store offset=48
    local.get 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=32
    local.get 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16
    local.get 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store
    local.get $path
    local.get 2
    call $fn_3525
    if  ;; label = @1
      local.get $roundedRectOut
      local.get 2
      v128.load
      v128.store align=4
      local.get $roundedRectOut
      local.get 2
      v128.load offset=16
      v128.store offset=16 align=4
      local.get $roundedRectOut
      local.get 2
      v128.load offset=32
      v128.store offset=32 align=4
      i32.const 1
      local.set 3
    end
    local.get 2
    i32.const -64
    i32.sub
    global.set 0
    local.get 3)

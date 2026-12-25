  ;; Function 11375
  ;; Exports: qh = pencil_path_is_oval
  (func $pencil_path_is_oval (type 3) (param $path i32) (param $boundsOut i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store
    local.get $path
    local.get 2
    call $fn_2623
    if  ;; label = @1
      local.get $boundsOut
      local.get 2
      v128.load
      v128.store align=4
      i32.const 1
      local.set 3
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 3)

  ;; Function 11565
  ;; Exports: te = pencil_font_measure_text
  (func $pencil_font_measure_text (type 136) (param i32 i32 i32 i32 i32) (result f32)
    (local i32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    local.get 5
    call $fn_2572
    local.get 4
    if  ;; label = @1
      local.get 4
      local.get 5
      v128.load
      v128.store align=4
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0)

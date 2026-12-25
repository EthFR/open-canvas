  ;; Function 11578
  ;; Exports: re = pencil_font_count_text
  (func $pencil_font_count_text (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i64.const 0
    i64.store
    local.get 4
    i64.const 0
    i64.store offset=8 align=4
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    call $fn_1128
    local.get 4
    i32.const 16
    i32.add
    global.set 0)

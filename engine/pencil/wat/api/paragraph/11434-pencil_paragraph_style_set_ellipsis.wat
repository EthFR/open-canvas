  ;; Function 11434
  ;; Exports: Hg = pencil_paragraph_style_set_ellipsis
  (func $pencil_paragraph_style_set_ellipsis (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.const 332
    i32.add
    local.get 3
    i32.const 12
    i32.add
    local.get 1
    local.get 2
    call $fn_592
    local.tee 0
    call $fn_550
    local.get 0
    call $fn_209
    drop
    local.get 3
    i32.const 16
    i32.add
    global.set 0)

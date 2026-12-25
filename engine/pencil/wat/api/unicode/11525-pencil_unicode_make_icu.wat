  ;; Function 11525
  ;; Exports: _e = pencil_unicode_make_icu
  (func $pencil_unicode_make_icu (type 19) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 12
    i32.add
    call $fn_4881
    local.get 0
    i32.load offset=12
    local.get 0
    i32.const 16
    i32.add
    global.set 0)

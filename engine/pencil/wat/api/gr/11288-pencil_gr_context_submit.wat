  ;; Function 11288
  ;; Exports: _i = pencil_gr_context_submit
  (func $pencil_gr_context_submit (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i64.const 0
    i64.store offset=8
    local.get 2
    i32.const 0
    i32.store8 offset=1
    local.get 2
    local.get 1
    i32.const 0
    i32.ne
    i32.store8
    local.get 0
    local.get 2
    call $fn_3741
    drop
    local.get 2
    i32.const 16
    i32.add
    global.set 0)

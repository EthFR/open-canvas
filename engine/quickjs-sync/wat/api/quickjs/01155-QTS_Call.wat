  ;; Function 1155
  ;; Exports: ma = QTS_Call
  (func $QTS_Call (type 16) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    local.tee 6
    local.get 3
    i32.const 0
    local.get 3
    i32.const 0
    i32.gt_s
    select
    local.set 8
    local.get 6
    local.get 3
    i32.const 3
    i32.shl
    i32.const 15
    i32.add
    i32.const -16
    i32.and
    i32.sub
    local.tee 6
    global.set 0
    loop  ;; label = @1
      local.get 5
      local.get 8
      i32.eq
      i32.eqz
      if  ;; label = @2
        local.get 6
        local.get 5
        i32.const 3
        i32.shl
        i32.add
        local.get 4
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        i32.load
        i64.load
        i64.store
        local.get 5
        i32.const 1
        i32.add
        local.set 5
        br 1 (;@1;)
      end
    end
    local.get 0
    local.get 1
    i64.load
    local.get 2
    i64.load
    local.get 3
    local.get 6
    call $fn_28
    call $fn_47
    local.set 0
    global.set 0
    local.get 0)

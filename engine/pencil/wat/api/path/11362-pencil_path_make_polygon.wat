  ;; Function 11362
  ;; Exports: Bh = pencil_path_make_polygon
  (func $pencil_path_make_polygon (type 5) (param $points i32) (param $count i32) (param $closePath i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    i32.const 8
    call $allocate_or_abort_207
    local.set 4
    local.get 3
    local.get $count
    i32.store offset=12
    local.get 3
    local.get $points
    i32.store offset=8
    block  ;; label = @1
      local.get $points
      i32.eqz
      if  ;; label = @2
        local.get $count
        i32.eqz
        br_if 1 (;@1;)
        call $fn_631
        unreachable
      end
      local.get $count
      i32.const 536870911
      i32.lt_u
      br_if 0 (;@1;)
      call $fn_613
      unreachable
    end
    local.get 3
    local.get 3
    i64.load offset=8 align=4
    i64.store
    local.get 4
    local.get 3
    local.get $closePath
    i32.const 0
    i32.ne
    call $fn_1239
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 4)

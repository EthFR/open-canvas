  ;; Function 11418
  ;; Exports: Xh = pencil_path_builder_add_polygon
  (func $pencil_path_builder_add_polygon (type 6) (param $builder i32) (param $points i32) (param $count i32) (param $closePath i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get $count
    i32.store offset=12
    local.get 4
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
    local.get 4
    local.get 4
    i64.load offset=8 align=4
    i64.store
    local.get $builder
    local.get 4
    local.get $closePath
    i32.const 0
    i32.ne
    call $fn_2593
    local.get 4
    i32.const 16
    i32.add
    global.set 0)

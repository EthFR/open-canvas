  ;; Function 11617
  ;; Exports: Ed = pencil_canvas_draw_points
  (func $pencil_canvas_draw_points (type 9) (param $canvas i32) (param $mode i32) (param $points i32) (param $count i32) (param $paint i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get $count
    i32.store offset=12
    local.get 5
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
    local.get 5
    local.get 5
    i64.load offset=8 align=4
    i64.store
    local.get 5
    i32.load offset=4
    local.tee $points
    if  ;; label = @1
      local.get $canvas
      local.get $mode
      local.get $points
      local.get 5
      i32.load
      local.get $paint
      local.get $canvas
      i32.load
      i32.load offset=136
      call_indirect (type 9)
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0)

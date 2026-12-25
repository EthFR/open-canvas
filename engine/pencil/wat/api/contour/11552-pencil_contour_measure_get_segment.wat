  ;; Function 11552
  ;; Exports: Be = pencil_contour_measure_get_segment
  (func $pencil_contour_measure_get_segment (type 42) (param i32 f32 f32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 416
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    local.get 1
    local.get 2
    local.get 4
    i32.const 8
    i32.add
    call $fn_399
    local.tee 0
    local.get 3
    i32.const 0
    i32.ne
    call $via_contour_measure_get_segment_5253
    if  ;; label = @1
      i32.const 8
      call $allocate_or_abort_207
      local.tee 5
      local.get 0
      i32.const 0
      call $fn_391
    end
    local.get 0
    call $fn_345
    drop
    local.get 4
    i32.const 416
    i32.add
    global.set 0
    local.get 5)

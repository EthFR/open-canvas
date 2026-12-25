  ;; Function 11553
  ;; Exports: Ae = pencil_contour_measure_get_pos_tan
  (func $pencil_contour_measure_get_pos_tan (type 67) (param i32 f32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    local.get 1
    local.get 3
    i32.const 8
    i32.add
    local.get 3
    call $via_contour_measure_get_pos_tan_3350
    if  ;; label = @1
      local.get 2
      local.get 3
      f32.load offset=8
      f32.store
      local.get 2
      local.get 3
      f32.load offset=12
      f32.store offset=4
      local.get 2
      local.get 3
      f32.load
      f32.store offset=8
      local.get 2
      local.get 3
      f32.load offset=4
      f32.store offset=12
      i32.const 1
      local.set 4
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 4)

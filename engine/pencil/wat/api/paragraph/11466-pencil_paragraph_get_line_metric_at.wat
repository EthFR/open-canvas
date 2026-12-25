  ;; Function 11466
  ;; Exports: lg = pencil_paragraph_get_line_metric_at
  (func $pencil_paragraph_get_line_metric_at (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 v128)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 0
    i32.store8 offset=16
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store
    local.get 3
    i64.const 0
    i64.store offset=88
    local.get 3
    i64.const 5183643170566569984
    i64.store offset=40
    local.get 3
    i64.const -4039728866288205824
    i64.store offset=32
    local.get 3
    i64.const 5183643170566569984
    i64.store offset=24
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=48
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=64
    local.get 3
    i32.const 0
    i32.store offset=80
    local.get 3
    local.get 3
    i32.const 88
    i32.add
    i32.store offset=84
    local.get 0
    local.get 1
    local.get 3
    local.get 0
    i32.load
    i32.load offset=100
    call_indirect (type 5)
    if  ;; label = @1
      local.get 2
      local.get 3
      v128.load
      v128.store align=4
      local.get 2
      local.get 3
      i32.load8_u offset=16
      i32.store offset=16
      local.get 2
      local.get 3
      v128.load offset=24 align=8
      local.tee 5
      f64x2.extract_lane 0
      f32.demote_f64
      f32x4.splat
      local.get 5
      f64x2.extract_lane 1
      f32.demote_f64
      f32x4.replace_lane 1
      v128.store64_lane offset=20 align=4 0
      local.get 2
      local.get 3
      v128.load offset=48
      local.tee 5
      f64x2.extract_lane 0
      f32.demote_f64
      f32x4.splat
      local.get 5
      f64x2.extract_lane 1
      f32.demote_f64
      f32x4.replace_lane 1
      local.get 3
      v128.load offset=64
      local.tee 5
      f64x2.extract_lane 0
      f32.demote_f64
      f32x4.replace_lane 2
      local.get 5
      f64x2.extract_lane 1
      f32.demote_f64
      f32x4.replace_lane 3
      v128.store offset=28 align=4
      local.get 2
      local.get 3
      i32.load offset=80
      i32.store offset=44
      i32.const 1
      local.set 4
    end
    local.get 3
    i32.load offset=88
    call $via_paragraph_get_line_metric_at_3670
    local.get 3
    i32.const 96
    i32.add
    global.set 0
    local.get 4)

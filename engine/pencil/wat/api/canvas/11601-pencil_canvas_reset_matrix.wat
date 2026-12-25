  ;; Function 11601
  ;; Exports: wd = pencil_canvas_reset_matrix
  (func $pencil_canvas_reset_matrix (type 0) (param $canvas i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 2
    global.set 0
    local.get 2
    i32.const 362372
    v128.load align=4
    v128.store offset=48 align=8
    local.get 2
    i32.const 362356
    v128.load align=4
    v128.store offset=32 align=8
    local.get 2
    i32.const 362340
    v128.load align=4
    v128.store offset=16 align=8
    local.get 2
    i32.const 362324
    v128.load align=4
    v128.store align=8
    local.get $canvas
    i32.load offset=2596
    local.tee 1
    i32.load offset=76
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get $canvas
      local.get $canvas
      i32.load
      i32.load offset=52
      call_indirect (type 0)
      local.get $canvas
      i32.load offset=2596
      local.tee 1
      local.get 1
      i32.load offset=76
      i32.const 1
      i32.sub
      i32.store offset=76
      local.get $canvas
      i32.const 2564
      i32.add
      call $fn_670
      local.set 1
      local.get $canvas
      i32.load offset=2596
      local.set 3
      local.get 1
      i32.const 0
      i32.store
      local.get 3
      i32.load offset=4
      local.set 4
      local.get 1
      i32.const 0
      i32.store offset=8
      local.get 1
      local.get 4
      i32.store offset=4
      local.get 1
      local.get 3
      v128.load offset=12 align=4
      v128.store offset=12 align=4
      local.get 1
      local.get 3
      v128.load offset=28 align=4
      v128.store offset=28 align=4
      local.get 1
      local.get 3
      v128.load offset=44 align=4
      v128.store offset=44 align=4
      local.get 1
      local.get 3
      v128.load offset=60 align=4
      v128.store offset=60 align=4
      local.get 1
      i32.const 0
      i32.store offset=76
      local.get $canvas
      local.get 1
      i32.store offset=2596
      local.get 4
      local.get 4
      i32.load
      i32.load offset=20
      call_indirect (type 0)
      local.get $canvas
      i32.load offset=2596
      local.set 1
    end
    local.get 1
    i32.const 362324
    v128.load align=4
    v128.store offset=12 align=4
    local.get 1
    i32.const 362372
    v128.load align=4
    v128.store offset=60 align=4
    local.get 1
    i32.const 362356
    v128.load align=4
    v128.store offset=44 align=4
    local.get 1
    i32.const 362340
    v128.load align=4
    v128.store offset=28 align=4
    local.get $canvas
    i32.load offset=2596
    local.tee 1
    i32.load offset=4
    local.get 1
    i32.const 12
    i32.add
    call $fn_1349
    local.get $canvas
    local.get 2
    local.get $canvas
    i32.load
    i32.load offset=76
    call_indirect (type 2)
    local.get 2
    i32.const -64
    i32.sub
    global.set 0)

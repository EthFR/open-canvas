  ;; Function 11359
  ;; Exports: jh = pencil_path_make_stroked
  (func $pencil_path_make_stroked (type 265) (param $path i32) (param $width f32) (param $miterLimit f32) (param $join i32) (param $cap i32) (param $precision f32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 512
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    i32.const 460
    i32.add
    local.tee 6
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 6
    i32.const 0
    i32.store offset=48
    local.get 6
    i64.const 4647714815446351872
    i64.store offset=40 align=4
    local.get 6
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 6
    i64.const 4575657221408423936
    i64.store offset=32 align=4
    local.get 6
    local.get 6
    i32.load offset=48
    i32.const -193
    i32.and
    i32.const 64
    i32.or
    i32.store offset=48
    local.get $width
    f32.const 0x0p+0 (;=0;)
    f32.ge
    if  ;; label = @1
      local.get 6
      local.get $width
      f32.store offset=40
    end
    local.get $miterLimit
    f32.const 0x0p+0 (;=0;)
    f32.ge
    if  ;; label = @1
      local.get 6
      local.get $miterLimit
      f32.store offset=44
    end
    local.get $join
    i32.const 255
    i32.and
    local.tee $join
    i32.const 2
    i32.le_u
    if  ;; label = @1
      local.get 6
      local.get 6
      i32.load offset=48
      i32.const -49
      i32.and
      local.get $join
      i32.const 4
      i32.shl
      i32.const 240
      i32.and
      i32.or
      i32.store offset=48
    end
    local.get $cap
    i32.const 2
    i32.le_u
    if  ;; label = @1
      local.get 6
      local.get 6
      i32.load offset=48
      i32.const -13
      i32.and
      local.get $cap
      i32.const 2
      i32.shl
      i32.or
      i32.store offset=48
    end
    local.get 7
    i32.const 52
    i32.add
    call $fn_399
    local.set $join
    local.get 7
    i64.const 69784829952
    i64.store offset=32
    local.get 7
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=16
    local.get 7
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store
    local.get 7
    local.get $precision
    local.get $precision
    call $fn_462
    i32.const 0
    local.set $cap
    local.get $path
    local.get 6
    local.get $join
    i32.const 0
    local.get 7
    call $via_path_make_stroked_2106
    if  ;; label = @1
      i32.const 8
      call $allocate_or_abort_207
      local.tee $cap
      local.get $join
      i32.const 0
      call $fn_391
    end
    local.get $join
    call $fn_345
    drop
    local.get 6
    call $fn_249
    drop
    local.get 7
    i32.const 512
    i32.add
    global.set 0
    local.get $cap)

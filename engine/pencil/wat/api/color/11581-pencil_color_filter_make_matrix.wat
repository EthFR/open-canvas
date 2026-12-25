  ;; Function 11581
  ;; Exports: Sd = pencil_color_filter_make_matrix
  (func $pencil_color_filter_make_matrix (type 1) (param i32) (result i32)
    (local i32 i32 i32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      f32.load
      local.tee 4
      local.get 4
      f32.sub
      local.get 0
      f32.load offset=4
      f32.mul
      local.get 0
      f32.load offset=8
      f32.mul
      local.get 0
      f32.load offset=12
      f32.mul
      local.get 0
      f32.load offset=16
      f32.mul
      local.get 0
      f32.load offset=20
      f32.mul
      local.get 0
      f32.load offset=24
      f32.mul
      local.get 0
      f32.load offset=28
      f32.mul
      local.get 0
      f32.load offset=32
      f32.mul
      local.get 0
      f32.load offset=36
      f32.mul
      local.get 0
      f32.load offset=40
      f32.mul
      local.get 0
      f32.load offset=44
      f32.mul
      local.get 0
      f32.load offset=48
      f32.mul
      local.get 0
      f32.load offset=52
      f32.mul
      local.get 0
      f32.load offset=56
      f32.mul
      local.get 0
      f32.load offset=60
      local.tee 4
      f32.mul
      local.get 0
      f32.load offset=64
      local.tee 5
      f32.mul
      local.get 0
      f32.load offset=68
      local.tee 6
      f32.mul
      local.get 0
      f32.load offset=72
      local.tee 7
      f32.mul
      local.get 0
      f32.load offset=76
      local.tee 8
      f32.mul
      local.tee 9
      local.get 9
      f32.ne
      if  ;; label = @2
        local.get 2
        i32.const 0
        i32.store offset=12
        br 1 (;@1;)
      end
      i32.const 92
      call $allocate_or_abort_207
      local.tee 1
      i32.const 1
      i32.store offset=4
      local.get 1
      i32.const 940312
      i32.store
      block  ;; label = @2
        local.get 4
        f32.abs
        f32.const 0x1p-12 (;=0.000244141;)
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        f32.abs
        f32.const 0x1p-12 (;=0.000244141;)
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 6
        f32.abs
        f32.const 0x1p-12 (;=0.000244141;)
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 7
        f32.const -0x1p+0 (;=-1;)
        f32.add
        f32.abs
        f32.const 0x1p-12 (;=0.000244141;)
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 8
        f32.abs
        f32.const 0x1p-12 (;=0.000244141;)
        f32.le
        local.set 3
      end
      local.get 1
      i32.const 1
      i32.store8 offset=90
      local.get 1
      i32.const 0
      i32.store8 offset=89
      local.get 1
      local.get 3
      i32.store8 offset=88
      local.get 1
      i32.const 8
      i32.add
      local.get 0
      i32.const 80
      memory.copy
      local.get 2
      local.get 1
      i32.store offset=12
    end
    local.get 2
    i32.load offset=12
    local.get 2
    i32.const 16
    i32.add
    global.set 0)

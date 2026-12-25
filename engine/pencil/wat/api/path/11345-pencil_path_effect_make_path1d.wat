  ;; Function 11345
  ;; Exports: ei = pencil_path_effect_make_path1d
  (func $pencil_path_effect_make_path1d (type 42) (param i32 f32 f32 i32) (result i32)
    (local i32 i32 i32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    local.set 5
    i32.const 0
    local.set 0
    block  ;; label = @1
      local.get 1
      f32.const 0x0p+0 (;=0;)
      f32.le
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      f32.sub
      local.get 2
      f32.mul
      local.tee 7
      local.get 7
      f32.ne
      br_if 0 (;@1;)
      local.get 5
      i32.load
      i32.load offset=56
      i32.eqz
      br_if 0 (;@1;)
      i32.const 28
      call $allocate_or_abort_207
      local.tee 0
      i32.const 1
      i32.store offset=4
      local.get 0
      i32.const 941380
      i32.store
      local.get 5
      i32.load
      local.tee 6
      if  ;; label = @2
        local.get 6
        i32.const 1
        i32.atomic.rmw.add
        drop
      end
      local.get 0
      local.get 6
      i32.store offset=8
      local.get 0
      local.get 5
      i32.load16_u offset=4
      i32.store16 offset=12
      block  ;; label = @2
        local.get 2
        f32.const 0x0p+0 (;=0;)
        f32.lt
        if  ;; label = @3
          local.get 1
          local.get 2
          f32.neg
          local.tee 2
          f32.lt
          i32.eqz
          br_if 1 (;@2;)
          local.get 2
          local.get 1
          call $fn_614
          local.set 2
          br 1 (;@2;)
        end
        local.get 1
        local.get 2
        local.get 1
        call $fn_614
        local.get 2
        local.get 1
        local.get 2
        f32.lt
        select
        f32.sub
        local.set 2
      end
      local.get 0
      local.get 3
      i32.store offset=24
      local.get 0
      local.get 1
      f32.store offset=16
      local.get 0
      f32.const 0x0p+0 (;=0;)
      local.get 2
      local.get 1
      local.get 2
      f32.le
      select
      f32.store offset=20
    end
    local.get 4
    local.get 0
    i32.store offset=12
    local.get 4
    i32.load offset=12
    local.get 4
    i32.const 16
    i32.add
    global.set 0)

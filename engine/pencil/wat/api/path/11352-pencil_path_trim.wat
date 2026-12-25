  ;; Function 11352
  ;; Exports: Lh = pencil_path_trim
  (func $pencil_path_trim (type 42) (param $path i32) (param $startFraction f32) (param $endFraction f32) (param $complement i32) (result i32)
    (local i32 i32 i32 i32 f32)
    global.get 0
    i32.const 432
    i32.sub
    local.tee 4
    global.set 0
    local.get $complement
    i32.const 0
    i32.ne
    local.set 5
    i32.const 0
    local.set $complement
    block  ;; label = @1
      local.get $startFraction
      local.get $startFraction
      f32.sub
      local.get $endFraction
      f32.mul
      local.tee 8
      local.get 8
      f32.ne
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get $startFraction
        f32.const 0x0p+0 (;=0;)
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get $endFraction
        f32.const 0x1p+0 (;=1;)
        f32.ge
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 5
      f32.const 0x1p+0 (;=1;)
      local.get $endFraction
      local.get $endFraction
      f32.const 0x1p+0 (;=1;)
      f32.gt
      select
      local.tee $endFraction
      f32.const 0x0p+0 (;=0;)
      local.get $endFraction
      f32.const 0x0p+0 (;=0;)
      f32.gt
      select
      local.tee $endFraction
      f32.const 0x1p+0 (;=1;)
      local.get $startFraction
      local.get $startFraction
      f32.const 0x1p+0 (;=1;)
      f32.gt
      select
      local.tee $startFraction
      f32.const 0x0p+0 (;=0;)
      local.get $startFraction
      f32.const 0x0p+0 (;=0;)
      f32.gt
      select
      local.tee $startFraction
      f32.le
      i32.and
      br_if 0 (;@1;)
      i32.const 20
      call $allocate_or_abort_207
      local.tee $complement
      local.get 5
      i32.store offset=16
      local.get $complement
      local.get $endFraction
      f32.store offset=12
      local.get $complement
      local.get $startFraction
      f32.store offset=8
      local.get $complement
      i32.const 1
      i32.store offset=4
      local.get $complement
      i32.const 941444
      i32.store
    end
    local.get 4
    local.get $complement
    i32.store offset=428
    block  ;; label = @1
      block  ;; label = @2
        local.get 4
        i32.load offset=428
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const 412
        i32.add
        local.tee $complement
        i64.const 1082130432
        i64.store offset=8 align=4
        local.get $complement
        i32.const 1065353216
        i32.store
        local.get $complement
        f32.const 0x0p+0 (;=0;)
        f32.store offset=4
        local.get 4
        i32.const 4
        i32.add
        call $fn_399
        local.set 5
        local.get 4
        i32.load offset=428
        local.tee 6
        local.get 5
        local.get $path
        local.get $complement
        i32.const 0
        i32.const 908636
        local.get 6
        i32.load
        i32.load offset=28
        call_indirect (type 12)
        if  ;; label = @3
          i32.const 8
          call $allocate_or_abort_207
          local.tee 7
          local.get 5
          i32.const 0
          call $fn_391
        end
        local.get 5
        call $fn_345
        drop
        local.get 4
        i32.load offset=428
        local.tee $path
        i32.eqz
        br_if 0 (;@2;)
        local.get $path
        i32.load offset=4
        local.tee $complement
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get $path
        local.get $complement
        i32.const 1
        i32.sub
        i32.store offset=4
        local.get $complement
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get $path
        local.get $path
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 4
      i32.const 432
      i32.add
      global.set 0
      local.get 7
      return
    end
    call $fn_407
    unreachable)

  ;; Function 11369
  ;; Exports: Nh = pencil_path_make_dashed
  (func $pencil_path_make_dashed (type 266) (param $path i32) (param $onLength f32) (param $offLength f32) (param $phase f32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 448
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 2
    i32.store offset=440
    local.get 4
    local.get $offLength
    f32.store offset=16
    local.get 4
    local.get $onLength
    f32.store offset=12
    local.get 4
    local.get 4
    i32.const 12
    i32.add
    local.tee 6
    i32.store offset=436
    local.get 4
    local.get 4
    i64.load offset=436 align=4
    i64.store
    local.get 4
    i32.const 444
    i32.add
    local.get 4
    local.get $phase
    call $fn_2025
    block  ;; label = @1
      block  ;; label = @2
        local.get 4
        i32.load offset=444
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const 420
        i32.add
        local.tee 5
        i64.const 1082130432
        i64.store offset=8 align=4
        local.get 5
        i32.const 1065353216
        i32.store
        local.get 5
        f32.const 0x0p+0 (;=0;)
        f32.store offset=4
        local.get 6
        call $fn_399
        local.set 6
        local.get 4
        i32.load offset=444
        local.tee 7
        local.get 6
        local.get $path
        local.get 5
        i32.const 0
        i32.const 908636
        local.get 7
        i32.load
        i32.load offset=28
        call_indirect (type 12)
        if  ;; label = @3
          i32.const 8
          call $allocate_or_abort_207
          local.tee 8
          local.get 6
          i32.const 0
          call $fn_391
        end
        local.get 6
        call $fn_345
        drop
        local.get 4
        i32.load offset=444
        local.tee $path
        i32.eqz
        br_if 0 (;@2;)
        local.get $path
        i32.load offset=4
        local.tee 5
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get $path
        local.get 5
        i32.const 1
        i32.sub
        i32.store offset=4
        local.get 5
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
      i32.const 448
      i32.add
      global.set 0
      local.get 8
      return
    end
    call $fn_407
    unreachable)

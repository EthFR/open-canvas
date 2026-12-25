  ;; Function 1156
  ;; Runtime behavior inferred from the binding and instructions
  ;; Exports: La = timer_fired
  (func $timer_fired (type 103) (param $timerId i32) (param $timestamp f64)
    (local i32)
    local.get $timerId
    f64.const 0x0p+0 (;=0;)
    call $host_j
    drop
    block  ;; label = @1
      i32.const 89028
      i32.load
      i32.const 27
      i32.const 26
      i32.const 14
      local.get $timerId
      i32.const 1
      i32.eq
      select
      local.get $timerId
      i32.const 2
      i32.eq
      select
      local.tee $timerId
      i32.const 1
      i32.sub
      local.tee 2
      i32.shr_u
      i32.const 1
      i32.and
      if  ;; label = @2
        i32.const 89156
        i32.const 89156
        i32.load
        i32.const 1
        local.get 2
        i32.shl
        i32.or
        i32.store
        br 1 (;@1;)
      end
      local.get $timerId
      i32.const 2
      i32.shl
      i32.load offset=86112
      local.tee 2
      if  ;; label = @2
        local.get $timerId
        local.get 2
        call_indirect (type 9)
      end
    end)

  ;; Function 1193
  ;; Runtime behavior inferred from the binding and instructions
  ;; Exports: Ma = timer_fired
  (func $timer_fired (type 116) (param $timerId i32) (param $timestamp f64)
    (local i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 8
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 2
      i32.load
      local.set $timerId
      local.get 2
      i32.load offset=4
      local.set 2
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 3
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get $timerId
        f64.const 0x0p+0 (;=0;)
        call $host_j
        drop
        i32.const 89204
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
        local.set 4
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 4
          if  ;; label = @4
            i32.const 89332
            i32.const 89332
            i32.load
            i32.const 1
            local.get 2
            i32.shl
            i32.or
            i32.store
            br 2 (;@2;)
          end
          local.get $timerId
          i32.const 2
          i32.shl
          i32.load offset=86112
          local.set 2
        end
        local.get 2
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        i32.const 0
        global.get 1
        i32.eqz
        local.get 3
        i32.eqz
        i32.or
        select
        if  ;; label = @3
          local.get $timerId
          local.get 2
          call_indirect (type 9)
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
      end
      return
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get $timerId
    i32.store
    local.get 3
    local.get 2
    i32.store offset=4
    global.get 2
    global.get 2
    i32.load
    i32.const 8
    i32.add
    i32.store)

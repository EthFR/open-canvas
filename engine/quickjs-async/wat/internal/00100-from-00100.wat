  ;; Function 100
  (func $fn_100 (type 3) (param i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 0
    i32.store offset=12
    local.get 2
    i32.const 12
    i32.add
    local.get 1
    call $via_QTS_Eval_558
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 101
  (func $fn_101 (type 60) (param i32 i64 i64 i64) (result i32)
    (local i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 28
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i64.load offset=12 align=4
      local.set 2
      local.get 4
      i64.load offset=20 align=4
      local.set 3
      local.get 4
      i64.load offset=4 align=4
      local.set 1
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
        local.set 5
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i64.const 2147483648
        i64.add
        i64.const 4294967295
        i64.le_u
        if (result i64)  ;; label = @3
          local.get 2
          i64.const 4294967295
          i64.and
        else
          i64.const -42949672960
          local.get 2
          f64.convert_i64_s
          i64.reinterpret_f64
          local.tee 2
          i64.const 9221120279990763520
          i64.sub
          local.get 2
          i64.const 9223372036854775807
          i64.and
          i64.const 9218868437227405312
          i64.gt_u
          select
        end
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        local.get 3
        i32.const 16391
        call $fn_161
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 0
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        return
      end
      unreachable
    end
    local.set 4
    global.get 2
    i32.load
    local.get 4
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 4
    local.get 0
    i32.store
    local.get 4
    local.get 1
    i64.store offset=4 align=4
    local.get 4
    local.get 2
    i64.store offset=12 align=4
    local.get 4
    local.get 3
    i64.store offset=20 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 28
    i32.add
    i32.store
    i32.const 0)
  ;; Function 102
  (func $fn_102 (type 80) (param i32 i32 i64 i64 i64 i64) (result i32)
    (local i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 40
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 6
      i32.load
      local.set 0
      local.get 6
      i64.load offset=8 align=4
      local.set 2
      local.get 6
      i64.load offset=16 align=4
      local.set 3
      local.get 6
      i64.load offset=24 align=4
      local.set 4
      local.get 6
      i64.load offset=32 align=4
      local.set 5
      local.get 6
      i32.load offset=4
      local.set 1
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
        local.set 7
      end
      global.get 1
      i32.eqz
      local.get 2
      i64.const -38654705664
      i64.ge_u
      i32.and
      if  ;; label = @2
        local.get 2
        i32.wrap_i64
        local.tee 6
        i32.load
        i32.const 1
        i32.add
        local.set 8
        local.get 6
        local.get 8
        i32.store
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        call $fn_676
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 0
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        block  ;; label = @3
          local.get 0
          br_if 0 (;@3;)
          local.get 1
          i64.load
          local.tee 2
          i64.const 0
          i64.lt_s
          if  ;; label = @4
            local.get 1
            local.get 2
            local.get 5
            i64.add
            local.tee 2
            i64.store
          end
          local.get 2
          local.get 3
          i64.ge_s
          if  ;; label = @4
            local.get 4
            local.tee 3
            local.get 2
            i64.ge_s
            br_if 1 (;@3;)
          end
          local.get 1
          local.get 3
          i64.store
        end
        local.get 0
        return
      end
      unreachable
    end
    local.set 6
    global.get 2
    i32.load
    local.get 6
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 6
    local.get 0
    i32.store
    local.get 6
    local.get 1
    i32.store offset=4
    local.get 6
    local.get 2
    i64.store offset=8 align=4
    local.get 6
    local.get 3
    i64.store offset=16 align=4
    local.get 6
    local.get 4
    i64.store offset=24 align=4
    local.get 6
    local.get 5
    i64.store offset=32 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 40
    i32.add
    i32.store
    i32.const 0)
  ;; Function 103
  (func $fn_103 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 20
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 5
      i32.load
      local.set 0
      local.get 5
      i32.load offset=4
      local.set 1
      local.get 5
      i32.load offset=8
      local.set 2
      local.get 5
      i32.load offset=12
      local.set 3
      local.get 5
      i32.load offset=16
      local.set 5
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
        local.set 4
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 5
        global.set 0
        local.get 5
        local.get 3
        i32.store offset=12
      end
      global.get 1
      i32.eqz
      local.get 4
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        local.get 3
        call $fn_350
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 0
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 5
        i32.const 16
        i32.add
        global.set 0
        local.get 0
        return
      end
      unreachable
    end
    local.set 4
    global.get 2
    i32.load
    local.get 4
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 4
    local.get 0
    i32.store
    local.get 4
    local.get 1
    i32.store offset=4
    local.get 4
    local.get 2
    i32.store offset=8
    local.get 4
    local.get 3
    i32.store offset=12
    local.get 4
    local.get 5
    i32.store offset=16
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store
    i32.const 0)
  ;; Function 104
  ;; Direct callers in the API: QTS_NewObject, QTS_RuntimeComputeMemoryUsage
  (func $fn_104 (type 35) (param i32) (result i64)
    (local i64 i64 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 12
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i64.load offset=4 align=4
      local.set 1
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
        local.get 0
        i32.load offset=56
        i64.load offset=8
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 3
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 1
        call $fn_106
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 1
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        return
      end
      unreachable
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
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i64.store offset=4 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 12
    i32.add
    i32.store
    i64.const 0)
  ;; Function 105
  (func $fn_105 (type 14) (param i32 i32 i64) (result i32)
    (local i32 i32 f64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 16
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i64.load offset=8 align=4
      local.set 2
      local.get 3
      i32.load offset=4
      local.set 1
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
        local.set 4
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i64.const 12884901887
        i64.le_u
        if  ;; label = @3
          local.get 1
          local.get 2
          i32.wrap_i64
          f64.convert_i32_s
          f64.store
          i32.const 0
          return
        end
        local.get 2
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.const 8
        i32.sub
        i32.const -18
        i32.le_u
        if  ;; label = @3
          local.get 1
          local.get 2
          i64.const 9221120279990763520
          i64.add
          i64.store
          i32.const 0
          return
        end
      end
      global.get 1
      i32.eqz
      local.get 4
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 2
        call $fn_135
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 2
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        block (result i32)  ;; label = @3
          local.get 2
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          if  ;; label = @4
            f64.const nan (;=nan;)
            local.set 5
            i32.const -1
            br 1 (;@3;)
          end
          local.get 2
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          local.tee 0
          i32.const 8
          i32.sub
          i32.const -17
          i32.lt_u
          local.set 3
          block (result f64)  ;; label = @4
            i32.const 8
            local.get 0
            local.get 3
            select
            local.tee 0
            i32.const 8
            i32.ne
            if  ;; label = @5
              local.get 2
              i32.wrap_i64
              f64.convert_i32_s
              local.get 0
              i32.eqz
              br_if 1 (;@4;)
              drop
              call $fn_47
              unreachable
            end
            local.get 2
            i64.const 9221120279990763520
            i64.add
            f64.reinterpret_i64
          end
          local.set 5
          i32.const 0
        end
        local.get 1
        local.get 5
        f64.store
        return
      end
      unreachable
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
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i32.store offset=4
    local.get 3
    local.get 2
    i64.store offset=8 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store
    i32.const 0)
  ;; Function 106
  (func $fn_106 (type 17) (param i32 i64 i32) (result i64)
    (local i32 i32 i32 i32 i32 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 24
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=12
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 3
      local.get 4
      i32.load offset=20
      local.set 5
      local.get 4
      i64.load offset=4 align=4
      local.set 1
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
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        local.tee 3
        i32.load offset=244
        local.get 1
        i32.wrap_i64
        i32.const 0
        local.get 1
        i64.const -4294967297
        i64.gt_u
        select
        local.tee 5
        i32.const -1640562687
        i32.mul
        i32.const 1640562687
        i32.sub
        local.tee 7
        i32.const 32
        local.get 3
        i32.load offset=232
        i32.sub
        i32.shr_u
        i32.const 2
        i32.shl
        i32.add
        local.set 3
      end
      block  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            loop  ;; label = @5
              local.get 3
              i32.load
              local.tee 3
              if  ;; label = @6
                block  ;; label = @7
                  local.get 7
                  local.get 3
                  i32.load offset=20
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 5
                  local.get 3
                  i32.load offset=44
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 3
                  i32.load offset=32
                  i32.eqz
                  br_if 4 (;@3;)
                end
                local.get 3
                i32.const 40
                i32.add
                local.set 3
                br 1 (;@5;)
              end
            end
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 5
            i32.const 2
            call $fn_286
            i32.const 0
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 3
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 3
            br_if 2 (;@2;)
            i64.const 25769803776
            return
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 3
          local.get 3
          i32.load
          i32.const 1
          i32.add
          i32.store
        end
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 3
        local.get 2
        i32.const 0
        call $fn_255
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 1
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        return
      end
      unreachable
    end
    local.set 4
    global.get 2
    i32.load
    local.get 4
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 4
    local.get 0
    i32.store
    local.get 4
    local.get 1
    i64.store offset=4 align=4
    local.get 4
    local.get 2
    i32.store offset=12
    local.get 4
    local.get 3
    i32.store offset=16
    local.get 4
    local.get 5
    i32.store offset=20
    global.get 2
    global.get 2
    i32.load
    i32.const 24
    i32.add
    i32.store
    i64.const 0)
  ;; Function 107
  (func $fn_107 (type 1) (param i32 i32 i32) (result i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        local.get 1
        local.get 0
        i32.load offset=300
        i32.ge_s
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=292
        local.get 1
        i32.const 20
        i32.mul
        i32.add
        local.tee 0
        local.get 0
        i32.load
        local.get 2
        i32.add
        local.tee 0
        i32.store
        local.get 0
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 0
        return
      end
      i32.const 5494
      i32.const 18527
      i32.const 23299
      i32.const 12384
      call $host_b
      unreachable
    end
    i32.const 22217
    i32.const 18527
    i32.const 23302
    i32.const 12384
    call $host_b
    unreachable)
  ;; Function 108
  (func $fn_108 (type 61) (param i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 40
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 10
      i32.load
      local.set 0
      local.get 10
      i32.load offset=4
      local.set 1
      local.get 10
      i32.load offset=8
      local.set 2
      local.get 10
      i32.load offset=12
      local.set 3
      local.get 10
      i32.load offset=16
      local.set 4
      local.get 10
      i32.load offset=20
      local.set 5
      local.get 10
      i32.load offset=24
      local.set 6
      local.get 10
      i32.load offset=28
      local.set 7
      local.get 10
      i32.load offset=32
      local.set 8
      local.get 10
      i32.load offset=36
      local.set 10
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
        local.set 11
      end
      global.get 1
      if (result i32)  ;; label = @2
        local.get 9
      else
        local.get 1
        i32.load offset=4
        local.tee 10
        local.get 2
        i32.ne
      end
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        local.get 11
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 10
          local.get 2
          local.get 3
          local.get 4
          local.get 5
          local.get 6
          local.get 7
          local.get 8
          call $fn_108
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 4
        end
        global.get 1
        if (result i32)  ;; label = @3
          local.get 3
        else
          local.get 4
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            i32.const -1
            return
          end
          i32.const 3
          i32.const 2
          local.get 3
          i32.const 3
          i32.eq
          local.tee 2
          select
        end
        local.set 3
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.load offset=320
        local.tee 10
        i32.const 0
        i32.gt_s
        local.set 9
        local.get 10
        i32.const 0
        local.get 9
        select
        local.set 10
        i32.const 0
        local.set 2
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          loop  ;; label = @4
            local.get 2
            local.get 10
            i32.ne
            if  ;; label = @5
              local.get 1
              i32.load offset=328
              local.get 2
              i32.const 3
              i32.shl
              i32.add
              local.tee 9
              i32.load16_u offset=2
              local.get 4
              i32.eq
              if  ;; label = @6
                local.get 9
                i32.load16_u
                i32.const 7
                i32.and
                local.get 3
                i32.eq
                br_if 4 (;@2;)
              end
              local.get 2
              i32.const 1
              i32.add
              local.set 2
              br 1 (;@4;)
            end
          end
        end
        global.get 1
        i32.eqz
        local.get 11
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 3
          local.get 4
          local.get 5
          local.get 6
          local.get 7
          local.get 8
          call $fn_373
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 2
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        return
      end
      unreachable
    end
    local.set 9
    global.get 2
    i32.load
    local.get 9
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 9
    local.get 0
    i32.store
    local.get 9
    local.get 1
    i32.store offset=4
    local.get 9
    local.get 2
    i32.store offset=8
    local.get 9
    local.get 3
    i32.store offset=12
    local.get 9
    local.get 4
    i32.store offset=16
    local.get 9
    local.get 5
    i32.store offset=20
    local.get 9
    local.get 6
    i32.store offset=24
    local.get 9
    local.get 7
    i32.store offset=28
    local.get 9
    local.get 8
    i32.store offset=32
    local.get 9
    local.get 10
    i32.store offset=36
    global.get 2
    global.get 2
    i32.load
    i32.const 40
    i32.add
    i32.store
    i32.const 0)
  ;; Function 109
  (func $fn_109 (type 0) (param i32 i32)
    (local i32)
    local.get 1
    i32.load8_u offset=12
    local.tee 2
    i32.const 4
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 1
      local.get 2
      i32.const 4
      i32.or
      i32.store8 offset=12
      local.get 0
      local.get 0
      i32.load offset=140
      local.tee 0
      i32.const 1
      i32.add
      i32.store offset=140
      local.get 1
      local.get 0
      i32.store16 offset=14
    end)
  ;; Function 110
  (func $fn_110 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 4
    i32.const 2147483647
    i32.and
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        local.get 4
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 2
          local.get 3
          local.get 2
          local.get 3
          i32.gt_s
          select
          local.set 3
          local.get 0
          i32.const 16
          i32.add
          local.set 0
          loop  ;; label = @4
            local.get 2
            local.get 3
            i32.eq
            br_if 2 (;@2;)
            local.get 1
            local.get 0
            local.get 2
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            i32.eq
            br_if 3 (;@1;)
            local.get 2
            i32.const 1
            i32.add
            local.set 2
            br 0 (;@4;)
          end
          unreachable
        end
        local.get 1
        i32.const 255
        i32.gt_u
        br_if 0 (;@2;)
        local.get 2
        local.get 3
        local.get 2
        local.get 3
        i32.gt_s
        select
        local.set 3
        local.get 0
        i32.const 16
        i32.add
        local.set 0
        loop  ;; label = @3
          local.get 2
          local.get 3
          i32.eq
          br_if 1 (;@2;)
          local.get 1
          local.get 0
          local.get 2
          i32.add
          i32.load8_u
          i32.eq
          br_if 2 (;@1;)
          local.get 2
          i32.const 1
          i32.add
          local.set 2
          br 0 (;@3;)
        end
        unreachable
      end
      i32.const -1
      local.set 2
    end
    local.get 2)
  ;; Function 111
  (func $fn_111 (type 7) (param i32 i64) (result i64)
    (local i32 i32 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 12
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.eqz
      global.get 1
      i32.const 2
      i32.eq
      if (result i32)  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
      else
        local.get 3
      end
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 1
        call $fn_706
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 1
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        return
      end
      unreachable
    end
    local.set 2
    global.get 2
    i32.load
    local.get 2
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 2
    local.get 0
    i32.store
    local.get 2
    local.get 1
    i64.store offset=4 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 12
    i32.add
    i32.store
    i64.const 0)
  ;; Function 112
  ;; Direct callers in the API: QTS_Eval, QTS_NewFunction
  (func $fn_112 (type 62) (param i32 i32 i32 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 40
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 6
      i32.load
      local.set 0
      local.get 6
      i32.load offset=8
      local.set 2
      local.get 6
      i32.load offset=12
      local.set 3
      local.get 6
      i32.load offset=16
      local.set 4
      local.get 6
      i32.load offset=20
      local.set 5
      local.get 6
      i32.load offset=24
      local.set 7
      local.get 6
      i64.load offset=28 align=4
      local.set 11
      local.get 6
      i32.load offset=36
      local.set 9
      local.get 6
      i32.load offset=4
      local.set 1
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
        local.set 8
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i64.load offset=64
        local.set 11
      end
      global.get 1
      i32.eqz
      local.get 8
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 11
        i32.const 15
        call $fn_106
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 11
      end
      local.get 7
      local.get 11
      i64.const 25769803776
      i64.eq
      global.get 1
      select
      local.set 7
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 7
          br_if 1 (;@2;)
          local.get 4
          i32.const 3
          i32.shl
          i32.const 8
          i32.add
          local.set 7
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 7
          call $fn_40
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 7
        end
        global.get 1
        i32.const 2
        i32.eq
        local.get 9
        local.get 7
        i32.eqz
        global.get 1
        select
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 8
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 11
            call $fn_20
            i32.const 2
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 7
          local.get 3
          i32.store16 offset=6
          local.get 7
          local.get 4
          i32.store8 offset=5
          local.get 7
          local.get 2
          i32.store8 offset=4
          local.get 7
          local.get 1
          i32.store
          local.get 7
          i32.const 8
          i32.add
          local.set 1
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 3
            local.get 4
            i32.ne
            if  ;; label = @5
              local.get 3
              i32.const 3
              i32.shl
              local.tee 9
              local.get 5
              i32.add
              i64.load
              local.tee 12
              i64.const -38654705664
              i64.ge_u
              if  ;; label = @6
                local.get 12
                i32.wrap_i64
                local.tee 10
                i32.load
                i32.const 1
                i32.add
                local.set 6
                local.get 10
                local.get 6
                i32.store
              end
              local.get 1
              local.get 9
              i32.add
              local.get 12
              i64.store
              local.get 3
              i32.const 1
              i32.add
              local.set 3
              br 1 (;@4;)
            end
          end
          local.get 11
          i64.const -4294967296
          i64.ge_u
          if  ;; label = @4
            local.get 11
            i32.wrap_i64
            local.get 7
            i32.store offset=32
          end
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 3
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 11
          i32.const 47
          local.get 2
          call $fn_420
          i32.const 3
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 11
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        i64.const 25769803776
        return
      end
      unreachable
    end
    local.set 6
    global.get 2
    i32.load
    local.get 6
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 6
    local.get 0
    i32.store
    local.get 6
    local.get 1
    i32.store offset=4
    local.get 6
    local.get 2
    i32.store offset=8
    local.get 6
    local.get 3
    i32.store offset=12
    local.get 6
    local.get 4
    i32.store offset=16
    local.get 6
    local.get 5
    i32.store offset=20
    local.get 6
    local.get 7
    i32.store offset=24
    local.get 6
    local.get 11
    i64.store offset=28 align=4
    local.get 6
    local.get 9
    i32.store offset=36
    global.get 2
    global.get 2
    i32.load
    i32.const 40
    i32.add
    i32.store
    i64.const 0)
  ;; Function 113
  (func $fn_113 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 20
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i32.load offset=8
      local.set 2
      local.get 3
      i32.load offset=12
      local.set 4
      local.get 3
      i32.load offset=16
      local.set 5
      local.get 3
      i32.load offset=4
      local.set 1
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
        local.set 6
      end
      block (result i32)  ;; label = @2
        global.get 1
        if (result i32)  ;; label = @3
          local.get 4
        else
          local.get 0
          i32.load
          local.tee 4
          i32.const 2
          i32.add
          local.tee 5
          local.get 0
          i32.load offset=4
          i32.gt_s
        end
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 6
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 5
            call $fn_292
            i32.const 0
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 4
          end
          global.get 1
          if (result i32)  ;; label = @4
            local.get 4
          else
            i32.const -1
            local.tee 5
            local.get 4
            br_if 2 (;@2;)
            drop
            local.get 0
            i32.load
          end
          local.set 4
        end
        global.get 1
        if (result i32)  ;; label = @3
          local.get 5
        else
          local.get 0
          local.get 4
          i32.const 1
          i32.add
          i32.store
          local.get 0
          i32.load offset=8
          local.tee 5
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          local.get 1
          i32.store
          local.get 0
          local.get 0
          i32.load
          local.tee 0
          i32.const 1
          i32.add
          i32.store
          local.get 5
          local.get 0
          i32.const 2
          i32.shl
          i32.add
          local.get 2
          i32.store
          i32.const 0
        end
      end
      local.set 5
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 5
        return
      end
      unreachable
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
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i32.store offset=4
    local.get 3
    local.get 2
    i32.store offset=8
    local.get 3
    local.get 4
    i32.store offset=12
    local.get 3
    local.get 5
    i32.store offset=16
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store
    i32.const 0)
  ;; Function 114
  (func $fn_114 (type 4) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 36
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 1
      i32.load
      local.set 0
      local.get 1
      i32.load offset=4
      local.set 2
      local.get 1
      i32.load offset=8
      local.set 4
      local.get 1
      i32.load offset=12
      local.set 5
      local.get 1
      i32.load offset=20
      local.set 6
      local.get 1
      i32.load offset=24
      local.set 7
      local.get 1
      i32.load offset=28
      local.set 8
      local.get 1
      i32.load offset=32
      local.set 10
      local.get 1
      i32.load offset=16
      local.set 3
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
        local.set 9
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 7
        global.set 0
        local.get 0
        i32.load offset=52
        local.tee 4
        i32.eqz
        local.set 2
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          br_if 1 (;@2;)
          local.get 4
          i32.load offset=196
          local.tee 2
          local.get 4
          i32.load offset=200
          local.tee 6
          i32.gt_s
          local.set 5
        end
        block  ;; label = @3
          block (result i32)  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 5
              if  ;; label = @6
                local.get 4
                i32.load offset=204
                local.set 3
                local.get 6
                local.set 5
                local.get 4
                br 2 (;@4;)
              end
              local.get 2
              i32.const 3
              i32.mul
              i32.const 2
              i32.div_s
              local.tee 2
              local.get 6
              i32.const 1
              i32.add
              local.tee 5
              i32.lt_s
              local.set 3
              local.get 5
              local.get 2
              local.get 3
              select
              local.tee 10
              i32.const 3
              i32.shl
              local.set 2
              local.get 4
              i32.load offset=204
              local.tee 3
              local.get 4
              i32.const 208
              i32.add
              i32.eq
              local.set 8
              local.get 0
              i32.load
              local.set 5
            end
            block  ;; label = @5
              local.get 8
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 3
                local.get 7
                i32.const 12
                i32.add
                global.get 1
                select
                local.set 3
                global.get 1
                i32.eqz
                local.get 9
                i32.eqz
                i32.or
                if  ;; label = @7
                  local.get 5
                  i32.const 0
                  local.get 2
                  local.get 3
                  call $fn_196
                  i32.const 0
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 3
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 3
                  i32.eqz
                  br_if 4 (;@3;)
                  local.get 4
                  i32.load offset=200
                  i32.const 3
                  i32.shl
                  local.tee 2
                  i32.eqz
                  local.tee 5
                  br_if 2 (;@5;)
                  local.get 3
                  local.get 4
                  i32.load offset=204
                  local.tee 5
                  local.get 2
                  memory.copy
                  br 2 (;@5;)
                end
              end
              local.get 8
              local.get 7
              i32.const 12
              i32.add
              global.get 1
              select
              local.set 8
              global.get 1
              i32.eqz
              local.get 9
              i32.const 1
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 5
                local.get 3
                local.get 2
                local.get 8
                call $fn_196
                i32.const 1
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 3
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 3
                i32.eqz
                local.tee 2
                br_if 3 (;@3;)
              end
            end
            global.get 1
            if (result i32)  ;; label = @5
              local.get 2
            else
              local.get 7
              i32.load offset=12
              local.set 2
              local.get 4
              local.get 3
              i32.store offset=204
              local.get 4
              local.get 10
              local.get 2
              i32.const 3
              i32.shr_u
              i32.add
              i32.store offset=196
              local.get 4
              i32.load offset=200
              local.set 5
              local.get 0
              i32.load offset=52
            end
          end
          local.set 2
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 4
            local.get 5
            i32.const 1
            i32.add
            i32.store offset=200
            local.get 3
            local.get 6
            i32.const 3
            i32.shl
            i32.add
            local.tee 5
            local.get 4
            i32.load offset=188
            i32.store
            local.get 5
            local.get 4
            i32.load offset=192
            i32.store offset=4
          end
          global.get 1
          i32.eqz
          local.get 9
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 2
            i32.const 178
            call $fn_21
            i32.const 2
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 6
            i32.const 65535
            i32.and
            local.set 2
            local.get 0
            i32.load offset=52
            i32.const 256
            i32.add
            local.set 0
          end
          global.get 1
          i32.eqz
          local.get 9
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 2
            call $via_QTS_bjson_encode_27
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 4
            local.get 6
            i32.store offset=188
            br 2 (;@2;)
          end
        end
        local.get 6
        i32.const -1
        global.get 1
        select
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 7
        i32.const 16
        i32.add
        global.set 0
        local.get 6
        return
      end
      unreachable
    end
    local.set 1
    global.get 2
    i32.load
    local.get 1
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 1
    local.get 0
    i32.store
    local.get 1
    local.get 2
    i32.store offset=4
    local.get 1
    local.get 4
    i32.store offset=8
    local.get 1
    local.get 5
    i32.store offset=12
    local.get 1
    local.get 3
    i32.store offset=16
    local.get 1
    local.get 6
    i32.store offset=20
    local.get 1
    local.get 7
    i32.store offset=24
    local.get 1
    local.get 8
    i32.store offset=28
    local.get 1
    local.get 10
    i32.store offset=32
    global.get 2
    global.get 2
    i32.load
    i32.const 36
    i32.add
    i32.store
    i32.const 0)
  ;; Function 115
  ;; Direct call path from QTS_Dump
  (func $via_QTS_Dump_115 (type 21) (param i32 i64 i64) (result i64)
    (local i32 i32 i32 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 24
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i64.load offset=4 align=4
      local.set 1
      local.get 3
      i64.load offset=12 align=4
      local.set 2
      local.get 3
      i32.load offset=20
      local.set 3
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
        local.set 5
      end
      local.get 3
      local.get 2
      i64.const 2147483647
      i64.le_u
      global.get 1
      select
      local.tee 3
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        local.get 5
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 2
          call $fn_81
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 1
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          return
        end
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 2
        call $via_QTS_Dump_390
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 3
      end
      global.get 1
      local.get 3
      i32.or
      i32.eqz
      if  ;; label = @2
        i64.const 25769803776
        return
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 3
        local.get 1
        i32.const 0
        call $fn_25
        i32.const 2
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.const 3
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 3
        call $fn_26
        i32.const 3
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        return
      end
      unreachable
    end
    local.set 4
    global.get 2
    i32.load
    local.get 4
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 4
    local.get 0
    i32.store
    local.get 4
    local.get 1
    i64.store offset=4 align=4
    local.get 4
    local.get 2
    i64.store offset=12 align=4
    local.get 4
    local.get 3
    i32.store offset=20
    global.get 2
    global.get 2
    i32.load
    i32.const 24
    i32.add
    i32.store
    i64.const 0)
  ;; Function 116
  (func $fn_116 (type 4) (param i32) (result i32)
    local.get 0
    i32.const 26
    i32.const 36
    i32.const 25
    call $fn_783)
  ;; Function 117
  (func $fn_117 (type 9) (param i32)
    (local i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 4
      i32.sub
      i32.store
      global.get 2
      i32.load
      i32.load
      local.set 0
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.eqz
      global.get 1
      i32.const 2
      i32.eq
      if (result i32)  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
      else
        local.get 1
      end
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        i32.const 4474
        i32.const 0
        call $fn_55
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      return
    end
    local.set 1
    global.get 2
    i32.load
    local.get 1
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.get 0
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store)
  ;; Function 118
  (func $fn_118 (type 22) (param i32 i32 i32) (result i64)
    (local i32 i32 i32 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 20
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i32.load offset=8
      local.set 2
      local.get 3
      i64.load offset=12 align=4
      local.set 6
      local.get 3
      i32.load offset=4
      local.set 1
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
        local.set 4
      end
      global.get 1
      i32.const 2
      i32.eq
      local.get 5
      local.get 2
      i32.const 0
      i32.le_s
      global.get 1
      select
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        local.get 4
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          i32.const 47
          call $fn_52
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 6
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 6
          return
        end
      end
      global.get 1
      i32.eqz
      local.get 4
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 2
        i32.const 0
        call $fn_225
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 0
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.eqz
        if  ;; label = @3
          i64.const 25769803776
          return
        end
        local.get 0
        i32.const 16
        i32.add
        local.set 5
        local.get 2
        if  ;; label = @3
          local.get 5
          local.get 1
          local.get 2
          memory.copy
        end
        local.get 2
        local.get 5
        i32.add
        i32.const 0
        i32.store8
        local.get 0
        i64.extend_i32_u
        i64.const -30064771072
        i64.or
        return
      end
      unreachable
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
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i32.store offset=4
    local.get 3
    local.get 2
    i32.store offset=8
    local.get 3
    local.get 6
    i64.store offset=12 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store
    i64.const 0)
  ;; Function 119
  ;; Direct call path from QTS_bjson_encode
  ;; Direct callers in the API: QTS_bjson_encode
  (func $via_QTS_bjson_encode_119 (type 11) (param i32 i64) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const -64
      i32.add
      i32.store
      global.get 2
      i32.load
      local.tee 8
      i32.load
      local.set 0
      local.get 8
      i32.load offset=12
      local.set 2
      local.get 8
      i32.load offset=16
      local.set 3
      local.get 8
      i32.load offset=20
      local.set 4
      local.get 8
      i32.load offset=24
      local.set 6
      local.get 8
      i32.load offset=28
      local.set 7
      local.get 8
      i32.load offset=32
      local.set 9
      local.get 8
      i32.load offset=36
      local.set 10
      local.get 8
      i32.load offset=40
      local.set 11
      local.get 8
      i32.load offset=44
      local.set 12
      local.get 8
      i32.load offset=48
      local.set 13
      local.get 8
      i32.load offset=52
      local.set 14
      local.get 8
      i32.load offset=56
      local.set 15
      local.get 8
      i32.load offset=60
      local.set 16
      local.get 8
      i64.load offset=4 align=4
      local.set 1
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
        local.set 5
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 32
        i32.sub
        local.tee 12
        global.set 0
        local.get 12
        local.get 0
        i32.load
        local.tee 6
        i32.load offset=16
        i32.load offset=128
        i32.lt_u
        local.set 2
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            local.get 5
            i32.eqz
            i32.or
            if  ;; label = @5
              local.get 6
              call $fn_117
              i32.const 0
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 1
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            local.tee 2
            i32.const 8
            i32.sub
            i32.const -17
            i32.lt_u
            local.set 4
            i32.const 8
            local.get 2
            local.get 4
            select
            local.tee 13
            i32.const 9
            i32.add
            local.set 2
          end
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                block  ;; label = @23
                                                  block  ;; label = @24
                                                    block  ;; label = @25
                                                      block  ;; label = @26
                                                        global.get 1
                                                        i32.eqz
                                                        if  ;; label = @27
                                                          block  ;; label = @28
                                                            local.get 2
                                                            br_table 10 (;@18;) 15 (;@13;) 5 (;@23;) 6 (;@22;) 15 (;@13;) 15 (;@13;) 8 (;@20;) 7 (;@21;) 9 (;@19;) 3 (;@25;) 2 (;@26;) 11 (;@17;) 0 (;@28;) 15 (;@13;) 15 (;@13;) 15 (;@13;) 10 (;@18;) 4 (;@24;) 15 (;@13;)
                                                          end
                                                          local.get 0
                                                          i32.const 4
                                                          i32.add
                                                          local.set 0
                                                        end
                                                        global.get 1
                                                        i32.eqz
                                                        local.get 5
                                                        i32.const 1
                                                        i32.eq
                                                        i32.or
                                                        if  ;; label = @27
                                                          local.get 0
                                                          i32.const 2
                                                          call $fn_22
                                                          i32.const 1
                                                          global.get 1
                                                          i32.const 1
                                                          i32.eq
                                                          br_if 26 (;@1;)
                                                          drop
                                                        end
                                                        global.get 1
                                                        i32.eqz
                                                        br_if 22 (;@4;)
                                                      end
                                                      global.get 1
                                                      i32.eqz
                                                      if  ;; label = @26
                                                        local.get 1
                                                        i32.wrap_i64
                                                        i32.const 3
                                                        i32.add
                                                        i32.const 255
                                                        i32.and
                                                        local.set 2
                                                        local.get 0
                                                        i32.const 4
                                                        i32.add
                                                        local.set 0
                                                      end
                                                      global.get 1
                                                      i32.eqz
                                                      local.get 5
                                                      i32.const 2
                                                      i32.eq
                                                      i32.or
                                                      if  ;; label = @26
                                                        local.get 0
                                                        local.get 2
                                                        call $fn_22
                                                        i32.const 2
                                                        global.get 1
                                                        i32.const 1
                                                        i32.eq
                                                        br_if 25 (;@1;)
                                                        drop
                                                      end
                                                      global.get 1
                                                      i32.eqz
                                                      br_if 21 (;@4;)
                                                    end
                                                    local.get 0
                                                    local.get 0
                                                    i32.const 4
                                                    i32.add
                                                    global.get 1
                                                    select
                                                    local.set 0
                                                    global.get 1
                                                    i32.eqz
                                                    local.get 5
                                                    i32.const 3
                                                    i32.eq
                                                    i32.or
                                                    if  ;; label = @25
                                                      local.get 0
                                                      i32.const 5
                                                      call $fn_22
                                                      i32.const 3
                                                      global.get 1
                                                      i32.const 1
                                                      i32.eq
                                                      br_if 24 (;@1;)
                                                      drop
                                                    end
                                                    local.get 2
                                                    local.get 1
                                                    i32.wrap_i64
                                                    global.get 1
                                                    select
                                                    local.set 2
                                                    global.get 1
                                                    i32.eqz
                                                    local.get 5
                                                    i32.const 4
                                                    i32.eq
                                                    i32.or
                                                    if  ;; label = @25
                                                      local.get 0
                                                      local.get 2
                                                      call $via_QTS_bjson_encode_455
                                                      i32.const 4
                                                      global.get 1
                                                      i32.const 1
                                                      i32.eq
                                                      br_if 24 (;@1;)
                                                      drop
                                                    end
                                                    global.get 1
                                                    i32.eqz
                                                    br_if 20 (;@4;)
                                                  end
                                                  local.get 2
                                                  local.get 0
                                                  i32.const 4
                                                  i32.add
                                                  global.get 1
                                                  select
                                                  local.set 2
                                                  global.get 1
                                                  i32.eqz
                                                  local.get 5
                                                  i32.const 5
                                                  i32.eq
                                                  i32.or
                                                  if  ;; label = @24
                                                    local.get 2
                                                    i32.const 6
                                                    call $fn_22
                                                    i32.const 5
                                                    global.get 1
                                                    i32.const 1
                                                    i32.eq
                                                    br_if 23 (;@1;)
                                                    drop
                                                  end
                                                  local.get 1
                                                  local.get 1
                                                  i64.const 9221120279990763520
                                                  i64.add
                                                  global.get 1
                                                  select
                                                  local.set 1
                                                  global.get 1
                                                  i32.eqz
                                                  local.get 5
                                                  i32.const 6
                                                  i32.eq
                                                  i32.or
                                                  if  ;; label = @24
                                                    local.get 0
                                                    local.get 1
                                                    call $via_QTS_bjson_encode_823
                                                    i32.const 6
                                                    global.get 1
                                                    i32.const 1
                                                    i32.eq
                                                    br_if 23 (;@1;)
                                                    drop
                                                  end
                                                  global.get 1
                                                  i32.eqz
                                                  br_if 19 (;@4;)
                                                end
                                                local.get 2
                                                local.get 0
                                                i32.const 4
                                                i32.add
                                                global.get 1
                                                select
                                                local.set 2
                                                global.get 1
                                                i32.eqz
                                                local.get 5
                                                i32.const 7
                                                i32.eq
                                                i32.or
                                                if  ;; label = @23
                                                  local.get 2
                                                  i32.const 7
                                                  call $fn_22
                                                  i32.const 7
                                                  global.get 1
                                                  i32.const 1
                                                  i32.eq
                                                  br_if 22 (;@1;)
                                                  drop
                                                end
                                                local.get 2
                                                local.get 1
                                                i32.wrap_i64
                                                global.get 1
                                                select
                                                local.set 2
                                                global.get 1
                                                i32.eqz
                                                local.get 5
                                                i32.const 8
                                                i32.eq
                                                i32.or
                                                if  ;; label = @23
                                                  local.get 0
                                                  local.get 2
                                                  call $via_QTS_bjson_encode_774
                                                  i32.const 8
                                                  global.get 1
                                                  i32.const 1
                                                  i32.eq
                                                  br_if 22 (;@1;)
                                                  drop
                                                end
                                                global.get 1
                                                i32.eqz
                                                br_if 18 (;@4;)
                                              end
                                              global.get 1
                                              i32.eqz
                                              local.get 5
                                              i32.const 9
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 6
                                                local.get 1
                                                call $fn_41
                                                i32.const 9
                                                global.get 1
                                                i32.const 1
                                                i32.eq
                                                br_if 21 (;@1;)
                                                drop
                                                local.set 1
                                              end
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 1
                                                i64.const -4294967296
                                                i64.and
                                                i64.const 25769803776
                                                i64.eq
                                                local.tee 2
                                                br_if 19 (;@3;)
                                              end
                                              global.get 1
                                              i32.eqz
                                              local.get 5
                                              i32.const 10
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 0
                                                local.get 1
                                                call $via_QTS_bjson_encode_119
                                                i32.const 10
                                                global.get 1
                                                i32.const 1
                                                i32.eq
                                                br_if 21 (;@1;)
                                                drop
                                                local.set 2
                                              end
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 0
                                                i32.load
                                                local.set 0
                                              end
                                              global.get 1
                                              i32.eqz
                                              local.get 5
                                              i32.const 11
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 0
                                                local.get 1
                                                call $fn_20
                                                i32.const 11
                                                global.get 1
                                                i32.const 1
                                                i32.eq
                                                br_if 21 (;@1;)
                                                drop
                                              end
                                              global.get 1
                                              i32.eqz
                                              br_if 17 (;@4;)
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 0
                                              i32.load8_u offset=28
                                              i32.eqz
                                              local.tee 2
                                              br_if 8 (;@13;)
                                              local.get 0
                                              i32.const 4
                                              i32.add
                                              local.set 7
                                            end
                                            global.get 1
                                            i32.eqz
                                            local.get 5
                                            i32.const 12
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              local.get 7
                                              i32.const 12
                                              call $fn_22
                                              i32.const 12
                                              global.get 1
                                              i32.const 1
                                              i32.eq
                                              br_if 20 (;@1;)
                                              drop
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 1
                                              i32.wrap_i64
                                              local.tee 2
                                              i32.load16_u offset=17 align=1
                                              local.tee 3
                                              i32.const 1
                                              i32.shr_u
                                              i32.const 2048
                                              i32.and
                                              local.tee 4
                                              local.get 3
                                              i32.const 2047
                                              i32.and
                                              i32.or
                                              local.set 3
                                            end
                                            global.get 1
                                            i32.eqz
                                            local.get 5
                                            i32.const 13
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              local.get 7
                                              local.get 3
                                              call $via_QTS_bjson_encode_27
                                              i32.const 13
                                              global.get 1
                                              i32.const 1
                                              i32.eq
                                              br_if 20 (;@1;)
                                              drop
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 2
                                              i32.load8_u offset=16
                                              local.set 3
                                            end
                                            global.get 1
                                            i32.eqz
                                            local.get 5
                                            i32.const 14
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              local.get 7
                                              local.get 3
                                              call $fn_22
                                              i32.const 14
                                              global.get 1
                                              i32.const 1
                                              i32.eq
                                              br_if 20 (;@1;)
                                              drop
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 2
                                              i32.load offset=28
                                              local.set 3
                                            end
                                            global.get 1
                                            i32.eqz
                                            local.get 5
                                            i32.const 15
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              local.get 0
                                              local.get 3
                                              call $via_QTS_bjson_encode_185
                                              i32.const 15
                                              global.get 1
                                              i32.const 1
                                              i32.eq
                                              br_if 20 (;@1;)
                                              drop
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 2
                                              i32.load16_u offset=40
                                              local.set 3
                                            end
                                            global.get 1
                                            i32.eqz
                                            local.get 5
                                            i32.const 16
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              local.get 7
                                              local.get 3
                                              call $via_QTS_bjson_encode_43
                                              i32.const 16
                                              global.get 1
                                              i32.const 1
                                              i32.eq
                                              br_if 20 (;@1;)
                                              drop
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 2
                                              i32.load16_u offset=42
                                              local.set 3
                                            end
                                            global.get 1
                                            i32.eqz
                                            local.get 5
                                            i32.const 17
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              local.get 7
                                              local.get 3
                                              call $via_QTS_bjson_encode_43
                                              i32.const 17
                                              global.get 1
                                              i32.const 1
                                              i32.eq
                                              br_if 20 (;@1;)
                                              drop
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 2
                                              i32.load16_u offset=44
                                              local.set 3
                                            end
                                            global.get 1
                                            i32.eqz
                                            local.get 5
                                            i32.const 18
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              local.get 7
                                              local.get 3
                                              call $via_QTS_bjson_encode_43
                                              i32.const 18
                                              global.get 1
                                              i32.const 1
                                              i32.eq
                                              br_if 20 (;@1;)
                                              drop
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 2
                                              i32.load16_u offset=46
                                              local.set 3
                                            end
                                            global.get 1
                                            i32.eqz
                                            local.get 5
                                            i32.const 19
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              local.get 7
                                              local.get 3
                                              call $via_QTS_bjson_encode_43
                                              i32.const 19
                                              global.get 1
                                              i32.const 1
                                              i32.eq
                                              br_if 20 (;@1;)
                                              drop
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 2
                                              i32.load16_u offset=48
                                              local.set 3
                                            end
                                            global.get 1
                                            i32.eqz
                                            local.get 5
                                            i32.const 20
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              local.get 7
                                              local.get 3
                                              call $via_QTS_bjson_encode_43
                                              i32.const 20
                                              global.get 1
                                              i32.const 1
                                              i32.eq
                                              br_if 20 (;@1;)
                                              drop
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 2
                                              i32.load offset=64
                                              local.set 3
                                            end
                                            global.get 1
                                            i32.eqz
                                            local.get 5
                                            i32.const 21
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              local.get 7
                                              local.get 3
                                              call $via_QTS_bjson_encode_43
                                              i32.const 21
                                              global.get 1
                                              i32.const 1
                                              i32.eq
                                              br_if 20 (;@1;)
                                              drop
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 2
                                              i32.load offset=60
                                              local.set 3
                                            end
                                            global.get 1
                                            i32.eqz
                                            local.get 5
                                            i32.const 22
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              local.get 7
                                              local.get 3
                                              call $via_QTS_bjson_encode_43
                                              i32.const 22
                                              global.get 1
                                              i32.const 1
                                              i32.eq
                                              br_if 20 (;@1;)
                                              drop
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 2
                                              i32.load offset=24
                                              local.set 3
                                            end
                                            global.get 1
                                            i32.eqz
                                            local.get 5
                                            i32.const 23
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              local.get 7
                                              local.get 3
                                              call $via_QTS_bjson_encode_43
                                              i32.const 23
                                              global.get 1
                                              i32.const 1
                                              i32.eq
                                              br_if 20 (;@1;)
                                              drop
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 2
                                              i32.load offset=32
                                              local.set 3
                                            end
                                            block  ;; label = @21
                                              local.get 3
                                              global.get 1
                                              i32.const 2
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                global.get 1
                                                i32.eqz
                                                if  ;; label = @23
                                                  local.get 2
                                                  i32.load16_u offset=40
                                                  local.tee 4
                                                  local.get 2
                                                  i32.load16_u offset=42
                                                  i32.add
                                                  local.set 3
                                                end
                                                global.get 1
                                                i32.eqz
                                                local.get 5
                                                i32.const 24
                                                i32.eq
                                                i32.or
                                                if  ;; label = @23
                                                  local.get 7
                                                  local.get 3
                                                  call $via_QTS_bjson_encode_43
                                                  i32.const 24
                                                  global.get 1
                                                  i32.const 1
                                                  i32.eq
                                                  br_if 22 (;@1;)
                                                  drop
                                                end
                                                local.get 3
                                                i32.const 0
                                                global.get 1
                                                select
                                                local.set 3
                                                loop  ;; label = @23
                                                  global.get 1
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 3
                                                    local.get 2
                                                    i32.load16_u offset=40
                                                    local.tee 6
                                                    local.get 2
                                                    i32.load16_u offset=42
                                                    i32.add
                                                    i32.ge_u
                                                    local.tee 4
                                                    br_if 3 (;@21;)
                                                    local.get 2
                                                    i32.load offset=32
                                                    local.get 3
                                                    i32.const 12
                                                    i32.mul
                                                    i32.add
                                                    local.tee 4
                                                    i32.load
                                                    local.set 6
                                                  end
                                                  global.get 1
                                                  i32.eqz
                                                  local.get 5
                                                  i32.const 25
                                                  i32.eq
                                                  i32.or
                                                  if  ;; label = @24
                                                    local.get 0
                                                    local.get 6
                                                    call $via_QTS_bjson_encode_185
                                                    i32.const 25
                                                    global.get 1
                                                    i32.const 1
                                                    i32.eq
                                                    br_if 23 (;@1;)
                                                    drop
                                                  end
                                                  global.get 1
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 4
                                                    i32.load offset=4
                                                    i32.const 1
                                                    i32.add
                                                    local.set 6
                                                  end
                                                  global.get 1
                                                  i32.eqz
                                                  local.get 5
                                                  i32.const 26
                                                  i32.eq
                                                  i32.or
                                                  if  ;; label = @24
                                                    local.get 7
                                                    local.get 6
                                                    call $via_QTS_bjson_encode_43
                                                    i32.const 26
                                                    global.get 1
                                                    i32.const 1
                                                    i32.eq
                                                    br_if 23 (;@1;)
                                                    drop
                                                  end
                                                  global.get 1
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 4
                                                    i32.load16_u offset=10
                                                    local.set 6
                                                  end
                                                  global.get 1
                                                  i32.eqz
                                                  local.get 5
                                                  i32.const 27
                                                  i32.eq
                                                  i32.or
                                                  if  ;; label = @24
                                                    local.get 7
                                                    local.get 6
                                                    call $via_QTS_bjson_encode_43
                                                    i32.const 27
                                                    global.get 1
                                                    i32.const 1
                                                    i32.eq
                                                    br_if 23 (;@1;)
                                                    drop
                                                  end
                                                  global.get 1
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 4
                                                    i32.load8_u offset=8
                                                    local.tee 4
                                                    i32.const 4
                                                    i32.shl
                                                    local.set 6
                                                    local.get 6
                                                    local.get 4
                                                    i32.const 4
                                                    i32.shr_u
                                                    i32.or
                                                    i32.const 255
                                                    i32.and
                                                    local.set 4
                                                  end
                                                  global.get 1
                                                  i32.eqz
                                                  local.get 5
                                                  i32.const 28
                                                  i32.eq
                                                  i32.or
                                                  if  ;; label = @24
                                                    local.get 7
                                                    local.get 4
                                                    call $fn_22
                                                    i32.const 28
                                                    global.get 1
                                                    i32.const 1
                                                    i32.eq
                                                    br_if 23 (;@1;)
                                                    drop
                                                  end
                                                  global.get 1
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 3
                                                    i32.const 1
                                                    i32.add
                                                    local.set 3
                                                    br 1 (;@23;)
                                                  end
                                                end
                                              end
                                              global.get 1
                                              i32.eqz
                                              local.get 5
                                              i32.const 29
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 7
                                                i32.const 0
                                                call $via_QTS_bjson_encode_43
                                                i32.const 29
                                                global.get 1
                                                i32.const 1
                                                i32.eq
                                                br_if 21 (;@1;)
                                                drop
                                              end
                                            end
                                            local.get 3
                                            i32.const 0
                                            global.get 1
                                            select
                                            local.set 3
                                            loop  ;; label = @21
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 2
                                                i32.load offset=64
                                                local.get 3
                                                i32.gt_s
                                                local.set 4
                                              end
                                              local.get 4
                                              global.get 1
                                              i32.const 2
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                global.get 1
                                                i32.eqz
                                                if  ;; label = @23
                                                  local.get 2
                                                  i32.load offset=36
                                                  local.get 3
                                                  i32.const 3
                                                  i32.shl
                                                  i32.add
                                                  local.tee 4
                                                  i32.load offset=4
                                                  local.set 6
                                                end
                                                global.get 1
                                                i32.eqz
                                                local.get 5
                                                i32.const 30
                                                i32.eq
                                                i32.or
                                                if  ;; label = @23
                                                  local.get 0
                                                  local.get 6
                                                  call $via_QTS_bjson_encode_185
                                                  i32.const 30
                                                  global.get 1
                                                  i32.const 1
                                                  i32.eq
                                                  br_if 22 (;@1;)
                                                  drop
                                                end
                                                global.get 1
                                                i32.eqz
                                                if  ;; label = @23
                                                  local.get 4
                                                  i32.load16_u offset=2
                                                  local.set 6
                                                end
                                                global.get 1
                                                i32.eqz
                                                local.get 5
                                                i32.const 31
                                                i32.eq
                                                i32.or
                                                if  ;; label = @23
                                                  local.get 7
                                                  local.get 6
                                                  call $via_QTS_bjson_encode_43
                                                  i32.const 31
                                                  global.get 1
                                                  i32.const 1
                                                  i32.eq
                                                  br_if 22 (;@1;)
                                                  drop
                                                end
                                                global.get 1
                                                i32.eqz
                                                if  ;; label = @23
                                                  local.get 4
                                                  i32.load16_u
                                                  local.tee 4
                                                  i32.const 1
                                                  i32.shr_u
                                                  i32.const 8
                                                  i32.and
                                                  local.get 4
                                                  i32.const 7
                                                  i32.and
                                                  i32.or
                                                  local.get 4
                                                  i32.const 1
                                                  i32.shl
                                                  i32.const 16
                                                  i32.and
                                                  local.tee 9
                                                  i32.or
                                                  local.set 6
                                                  local.get 6
                                                  local.get 4
                                                  i32.const 3
                                                  i32.shr_u
                                                  i32.const 480
                                                  i32.and
                                                  i32.or
                                                  local.set 4
                                                end
                                                global.get 1
                                                i32.eqz
                                                local.get 5
                                                i32.const 32
                                                i32.eq
                                                i32.or
                                                if  ;; label = @23
                                                  local.get 7
                                                  local.get 4
                                                  call $via_QTS_bjson_encode_27
                                                  i32.const 32
                                                  global.get 1
                                                  i32.const 1
                                                  i32.eq
                                                  br_if 22 (;@1;)
                                                  drop
                                                end
                                                global.get 1
                                                i32.eqz
                                                if  ;; label = @23
                                                  local.get 3
                                                  i32.const 1
                                                  i32.add
                                                  local.set 3
                                                  br 2 (;@21;)
                                                end
                                              end
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 2
                                              i32.load offset=20
                                              local.set 6
                                              local.get 0
                                              i32.load
                                              local.set 3
                                              local.get 2
                                              i32.load offset=24
                                              local.set 4
                                            end
                                            global.get 1
                                            i32.eqz
                                            local.get 5
                                            i32.const 33
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              local.get 3
                                              local.get 4
                                              call $fn_40
                                              i32.const 33
                                              global.get 1
                                              i32.const 1
                                              i32.eq
                                              br_if 20 (;@1;)
                                              drop
                                              local.set 3
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 3
                                              i32.eqz
                                              local.tee 9
                                              br_if 18 (;@3;)
                                              local.get 4
                                              if  ;; label = @22
                                                local.get 3
                                                local.get 6
                                                local.get 4
                                                memory.copy
                                              end
                                            end
                                            block  ;; label = @21
                                              loop  ;; label = @22
                                                local.get 6
                                                local.get 4
                                                local.get 10
                                                i32.gt_s
                                                global.get 1
                                                select
                                                local.tee 6
                                                global.get 1
                                                i32.const 2
                                                i32.eq
                                                i32.or
                                                if  ;; label = @23
                                                  global.get 1
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 3
                                                    local.get 10
                                                    i32.add
                                                    local.tee 6
                                                    i32.load8_u
                                                    local.tee 9
                                                    i32.const 19
                                                    i32.add
                                                    local.get 9
                                                    local.get 9
                                                    i32.const 177
                                                    i32.gt_u
                                                    local.tee 13
                                                    select
                                                    i32.const 2
                                                    i32.shl
                                                    local.tee 9
                                                    i32.load8_u offset=27968
                                                    local.set 11
                                                    local.get 9
                                                    i32.load8_u offset=27971
                                                    i32.const 23
                                                    i32.sub
                                                    i32.const 255
                                                    i32.and
                                                    i32.const 4
                                                    i32.le_u
                                                    local.set 9
                                                  end
                                                  local.get 9
                                                  global.get 1
                                                  i32.const 2
                                                  i32.eq
                                                  i32.or
                                                  if  ;; label = @24
                                                    global.get 1
                                                    i32.eqz
                                                    if  ;; label = @25
                                                      local.get 6
                                                      i32.load offset=1 align=1
                                                      local.set 13
                                                      local.get 12
                                                      i32.const 16
                                                      i32.add
                                                      local.set 9
                                                    end
                                                    global.get 1
                                                    i32.eqz
                                                    local.get 5
                                                    i32.const 34
                                                    i32.eq
                                                    i32.or
                                                    if  ;; label = @25
                                                      local.get 0
                                                      local.get 9
                                                      local.get 13
                                                      call $via_QTS_bjson_encode_822
                                                      i32.const 34
                                                      global.get 1
                                                      i32.const 1
                                                      i32.eq
                                                      br_if 24 (;@1;)
                                                      drop
                                                      local.set 9
                                                    end
                                                    global.get 1
                                                    i32.eqz
                                                    if  ;; label = @25
                                                      local.get 9
                                                      br_if 4 (;@21;)
                                                      local.get 6
                                                      local.get 12
                                                      i32.load offset=16
                                                      local.tee 9
                                                      i32.store offset=1 align=1
                                                    end
                                                  end
                                                  global.get 1
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 10
                                                    local.get 11
                                                    i32.add
                                                    local.set 10
                                                    br 2 (;@22;)
                                                  end
                                                end
                                              end
                                              global.get 1
                                              i32.eqz
                                              local.get 5
                                              i32.const 35
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 7
                                                local.get 3
                                                local.get 4
                                                call $fn_97
                                                i32.const 35
                                                global.get 1
                                                i32.const 1
                                                i32.eq
                                                br_if 21 (;@1;)
                                                drop
                                                local.set 6
                                              end
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 0
                                              i32.load
                                              i32.load offset=16
                                              local.tee 6
                                              i32.const 16
                                              i32.add
                                              local.set 9
                                              local.get 6
                                              i32.load offset=4
                                              local.set 6
                                            end
                                            global.get 1
                                            i32.eqz
                                            local.get 5
                                            i32.const 36
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              local.get 9
                                              local.get 3
                                              local.get 6
                                              call_indirect (type 0)
                                              i32.const 36
                                              global.get 1
                                              i32.const 1
                                              i32.eq
                                              br_if 20 (;@1;)
                                              drop
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              i32.const -1
                                              local.set 3
                                              local.get 4
                                              local.get 10
                                              i32.gt_s
                                              br_if 19 (;@2;)
                                              local.get 2
                                              i32.load8_u offset=18
                                              i32.const 4
                                              i32.and
                                              i32.eqz
                                              local.set 4
                                            end
                                            block  ;; label = @21
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 4
                                                br_if 1 (;@21;)
                                                local.get 2
                                                i32.load offset=68
                                                local.set 4
                                              end
                                              global.get 1
                                              i32.eqz
                                              local.get 5
                                              i32.const 37
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 0
                                                local.get 4
                                                call $via_QTS_bjson_encode_185
                                                i32.const 37
                                                global.get 1
                                                i32.const 1
                                                i32.eq
                                                br_if 21 (;@1;)
                                                drop
                                              end
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 2
                                                i32.load offset=76
                                                local.set 4
                                              end
                                              global.get 1
                                              i32.eqz
                                              local.get 5
                                              i32.const 38
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 7
                                                local.get 4
                                                call $via_QTS_bjson_encode_43
                                                i32.const 38
                                                global.get 1
                                                i32.const 1
                                                i32.eq
                                                br_if 21 (;@1;)
                                                drop
                                              end
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 2
                                                i32.load offset=76
                                                local.set 6
                                                local.get 2
                                                i32.load offset=80
                                                local.set 4
                                              end
                                              global.get 1
                                              i32.eqz
                                              local.get 5
                                              i32.const 39
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 7
                                                local.get 4
                                                local.get 6
                                                call $fn_97
                                                i32.const 39
                                                global.get 1
                                                i32.const 1
                                                i32.eq
                                                br_if 21 (;@1;)
                                                drop
                                                local.set 4
                                              end
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 2
                                                i32.load offset=84
                                                local.set 4
                                              end
                                              local.get 4
                                              global.get 1
                                              i32.const 2
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                global.get 1
                                                i32.eqz
                                                if  ;; label = @23
                                                  local.get 2
                                                  i32.load offset=72
                                                  local.set 4
                                                end
                                                global.get 1
                                                i32.eqz
                                                local.get 5
                                                i32.const 40
                                                i32.eq
                                                i32.or
                                                if  ;; label = @23
                                                  local.get 7
                                                  local.get 4
                                                  call $via_QTS_bjson_encode_43
                                                  i32.const 40
                                                  global.get 1
                                                  i32.const 1
                                                  i32.eq
                                                  br_if 22 (;@1;)
                                                  drop
                                                end
                                                global.get 1
                                                i32.eqz
                                                if  ;; label = @23
                                                  local.get 2
                                                  i32.load offset=72
                                                  local.set 6
                                                  local.get 2
                                                  i32.load offset=84
                                                  local.set 4
                                                end
                                                global.get 1
                                                i32.eqz
                                                local.get 5
                                                i32.const 41
                                                i32.eq
                                                i32.or
                                                if  ;; label = @23
                                                  local.get 7
                                                  local.get 4
                                                  local.get 6
                                                  call $fn_97
                                                  i32.const 41
                                                  global.get 1
                                                  i32.const 1
                                                  i32.eq
                                                  br_if 22 (;@1;)
                                                  drop
                                                  local.set 7
                                                end
                                                global.get 1
                                                i32.eqz
                                                br_if 1 (;@21;)
                                              end
                                              global.get 1
                                              i32.eqz
                                              local.get 5
                                              i32.const 42
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 7
                                                i32.const 0
                                                call $via_QTS_bjson_encode_43
                                                i32.const 42
                                                global.get 1
                                                i32.const 1
                                                i32.eq
                                                br_if 21 (;@1;)
                                                drop
                                              end
                                            end
                                            local.get 6
                                            i32.const 0
                                            global.get 1
                                            select
                                            local.set 6
                                            loop  ;; label = @21
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 2
                                                i32.load offset=60
                                                local.get 6
                                                i32.le_s
                                                br_if 18 (;@4;)
                                                local.get 6
                                                i32.const 3
                                                i32.shl
                                                local.get 6
                                                i32.const 1
                                                i32.add
                                                local.set 6
                                                local.get 2
                                                i32.load offset=56
                                                local.tee 4
                                                i32.add
                                                local.tee 7
                                                i64.load
                                                local.set 1
                                              end
                                              global.get 1
                                              i32.eqz
                                              local.get 5
                                              i32.const 43
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 0
                                                local.get 1
                                                call $via_QTS_bjson_encode_119
                                                i32.const 43
                                                global.get 1
                                                i32.const 1
                                                i32.eq
                                                br_if 21 (;@1;)
                                                drop
                                                local.set 7
                                              end
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 7
                                                i32.eqz
                                                local.tee 7
                                                br_if 1 (;@21;)
                                              end
                                            end
                                            global.get 1
                                            i32.eqz
                                            br_if 18 (;@2;)
                                          end
                                          global.get 1
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 0
                                            i32.load8_u offset=28
                                            i32.eqz
                                            local.tee 2
                                            br_if 7 (;@13;)
                                            local.get 0
                                            i32.const 4
                                            i32.add
                                            local.set 7
                                          end
                                          global.get 1
                                          i32.eqz
                                          local.get 5
                                          i32.const 44
                                          i32.eq
                                          i32.or
                                          if  ;; label = @20
                                            local.get 7
                                            i32.const 13
                                            call $fn_22
                                            i32.const 44
                                            global.get 1
                                            i32.const 1
                                            i32.eq
                                            br_if 19 (;@1;)
                                            drop
                                          end
                                          global.get 1
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 1
                                            i32.wrap_i64
                                            local.tee 2
                                            i32.load offset=16
                                            local.set 4
                                          end
                                          global.get 1
                                          i32.eqz
                                          local.get 5
                                          i32.const 45
                                          i32.eq
                                          i32.or
                                          if  ;; label = @20
                                            local.get 0
                                            local.get 4
                                            call $via_QTS_bjson_encode_185
                                            i32.const 45
                                            global.get 1
                                            i32.const 1
                                            i32.eq
                                            br_if 19 (;@1;)
                                            drop
                                          end
                                          global.get 1
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 2
                                            i32.load offset=32
                                            local.set 4
                                          end
                                          global.get 1
                                          i32.eqz
                                          local.get 5
                                          i32.const 46
                                          i32.eq
                                          i32.or
                                          if  ;; label = @20
                                            local.get 7
                                            local.get 4
                                            call $via_QTS_bjson_encode_43
                                            i32.const 46
                                            global.get 1
                                            i32.const 1
                                            i32.eq
                                            br_if 19 (;@1;)
                                            drop
                                          end
                                          loop  ;; label = @20
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 3
                                              local.get 2
                                              i32.load offset=32
                                              i32.lt_s
                                              local.set 4
                                            end
                                            local.get 4
                                            global.get 1
                                            i32.const 2
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 2
                                                i32.load offset=28
                                                local.get 3
                                                i32.const 4
                                                i32.shl
                                                i32.add
                                                local.tee 4
                                                i32.load
                                                local.set 6
                                              end
                                              global.get 1
                                              i32.eqz
                                              local.get 5
                                              i32.const 47
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 0
                                                local.get 6
                                                call $via_QTS_bjson_encode_185
                                                i32.const 47
                                                global.get 1
                                                i32.const 1
                                                i32.eq
                                                br_if 21 (;@1;)
                                                drop
                                              end
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 3
                                                i32.const 1
                                                i32.add
                                                local.set 3
                                                local.get 4
                                                i64.load offset=8
                                                local.set 1
                                              end
                                              global.get 1
                                              i32.eqz
                                              local.get 5
                                              i32.const 48
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 0
                                                local.get 1
                                                call $via_QTS_bjson_encode_119
                                                i32.const 48
                                                global.get 1
                                                i32.const 1
                                                i32.eq
                                                br_if 21 (;@1;)
                                                drop
                                                local.set 4
                                              end
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 4
                                                i32.eqz
                                                local.tee 4
                                                br_if 2 (;@20;)
                                                br 19 (;@3;)
                                              end
                                            end
                                          end
                                          global.get 1
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 2
                                            i32.load offset=44
                                            local.set 3
                                          end
                                          global.get 1
                                          i32.eqz
                                          local.get 5
                                          i32.const 49
                                          i32.eq
                                          i32.or
                                          if  ;; label = @20
                                            local.get 7
                                            local.get 3
                                            call $via_QTS_bjson_encode_43
                                            i32.const 49
                                            global.get 1
                                            i32.const 1
                                            i32.eq
                                            br_if 19 (;@1;)
                                            drop
                                          end
                                          loop  ;; label = @20
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 10
                                              local.get 2
                                              i32.load offset=44
                                              i32.lt_s
                                              local.set 3
                                            end
                                            local.get 3
                                            global.get 1
                                            i32.const 2
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 2
                                                i32.load offset=40
                                                local.get 10
                                                i32.const 20
                                                i32.mul
                                                i32.add
                                                local.tee 3
                                                i32.load8_u offset=8
                                                local.set 4
                                              end
                                              global.get 1
                                              i32.eqz
                                              local.get 5
                                              i32.const 50
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 7
                                                local.get 4
                                                call $fn_22
                                                i32.const 50
                                                global.get 1
                                                i32.const 1
                                                i32.eq
                                                br_if 21 (;@1;)
                                                drop
                                              end
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 3
                                                i32.load
                                                local.set 6
                                                local.get 3
                                                i32.load offset=8
                                                local.set 4
                                              end
                                              global.get 1
                                              i32.eqz
                                              local.get 5
                                              i32.const 51
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 7
                                                local.get 6
                                                call $via_QTS_bjson_encode_43
                                                i32.const 51
                                                global.get 1
                                                i32.const 1
                                                i32.eq
                                                br_if 21 (;@1;)
                                                drop
                                              end
                                              local.get 4
                                              global.get 1
                                              i32.const 2
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                global.get 1
                                                i32.eqz
                                                if  ;; label = @23
                                                  local.get 3
                                                  i32.load offset=12
                                                  local.set 4
                                                end
                                                global.get 1
                                                i32.eqz
                                                local.get 5
                                                i32.const 52
                                                i32.eq
                                                i32.or
                                                if  ;; label = @23
                                                  local.get 0
                                                  local.get 4
                                                  call $via_QTS_bjson_encode_185
                                                  i32.const 52
                                                  global.get 1
                                                  i32.const 1
                                                  i32.eq
                                                  br_if 22 (;@1;)
                                                  drop
                                                end
                                              end
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 3
                                                i32.load offset=16
                                                local.set 3
                                              end
                                              global.get 1
                                              i32.eqz
                                              local.get 5
                                              i32.const 53
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 0
                                                local.get 3
                                                call $via_QTS_bjson_encode_185
                                                i32.const 53
                                                global.get 1
                                                i32.const 1
                                                i32.eq
                                                br_if 21 (;@1;)
                                                drop
                                              end
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 10
                                                i32.const 1
                                                i32.add
                                                local.set 10
                                                br 2 (;@20;)
                                              end
                                            end
                                          end
                                          global.get 1
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 2
                                            i32.load offset=56
                                            local.set 3
                                          end
                                          global.get 1
                                          i32.eqz
                                          local.get 5
                                          i32.const 54
                                          i32.eq
                                          i32.or
                                          if  ;; label = @20
                                            local.get 7
                                            local.get 3
                                            call $via_QTS_bjson_encode_43
                                            i32.const 54
                                            global.get 1
                                            i32.const 1
                                            i32.eq
                                            br_if 19 (;@1;)
                                            drop
                                          end
                                          local.get 3
                                          i32.const 0
                                          global.get 1
                                          select
                                          local.set 3
                                          loop  ;; label = @20
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 2
                                              i32.load offset=56
                                              local.get 3
                                              i32.gt_s
                                              local.set 4
                                            end
                                            local.get 4
                                            global.get 1
                                            i32.const 2
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 3
                                                i32.const 2
                                                i32.shl
                                                local.tee 6
                                                local.get 2
                                                i32.load offset=52
                                                i32.add
                                                i32.load
                                                local.set 4
                                              end
                                              global.get 1
                                              i32.eqz
                                              local.get 5
                                              i32.const 55
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 7
                                                local.get 4
                                                call $via_QTS_bjson_encode_43
                                                i32.const 55
                                                global.get 1
                                                i32.const 1
                                                i32.eq
                                                br_if 21 (;@1;)
                                                drop
                                              end
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 3
                                                i32.const 1
                                                i32.add
                                                local.set 3
                                                br 2 (;@20;)
                                              end
                                            end
                                          end
                                          global.get 1
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 2
                                            i32.load offset=68
                                            local.set 3
                                          end
                                          global.get 1
                                          i32.eqz
                                          local.get 5
                                          i32.const 56
                                          i32.eq
                                          i32.or
                                          if  ;; label = @20
                                            local.get 7
                                            local.get 3
                                            call $via_QTS_bjson_encode_43
                                            i32.const 56
                                            global.get 1
                                            i32.const 1
                                            i32.eq
                                            br_if 19 (;@1;)
                                            drop
                                          end
                                          local.get 3
                                          i32.const 0
                                          global.get 1
                                          select
                                          local.set 3
                                          loop  ;; label = @20
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 2
                                              i32.load offset=68
                                              local.get 3
                                              i32.gt_s
                                              local.set 4
                                            end
                                            local.get 4
                                            global.get 1
                                            i32.const 2
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 2
                                                i32.load offset=64
                                                local.get 3
                                                i32.const 4
                                                i32.shl
                                                i32.add
                                                local.tee 4
                                                i32.load
                                                local.set 6
                                              end
                                              global.get 1
                                              i32.eqz
                                              local.get 5
                                              i32.const 57
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 7
                                                local.get 6
                                                call $via_QTS_bjson_encode_43
                                                i32.const 57
                                                global.get 1
                                                i32.const 1
                                                i32.eq
                                                br_if 21 (;@1;)
                                                drop
                                              end
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 4
                                                i32.load8_u offset=4
                                                local.set 6
                                              end
                                              global.get 1
                                              i32.eqz
                                              local.get 5
                                              i32.const 58
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 7
                                                local.get 6
                                                call $fn_22
                                                i32.const 58
                                                global.get 1
                                                i32.const 1
                                                i32.eq
                                                br_if 21 (;@1;)
                                                drop
                                              end
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 4
                                                i32.load offset=8
                                                local.set 6
                                              end
                                              global.get 1
                                              i32.eqz
                                              local.get 5
                                              i32.const 59
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 0
                                                local.get 6
                                                call $via_QTS_bjson_encode_185
                                                i32.const 59
                                                global.get 1
                                                i32.const 1
                                                i32.eq
                                                br_if 21 (;@1;)
                                                drop
                                              end
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 4
                                                i32.load offset=12
                                                local.set 4
                                              end
                                              global.get 1
                                              i32.eqz
                                              local.get 5
                                              i32.const 60
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 7
                                                local.get 4
                                                call $via_QTS_bjson_encode_43
                                                i32.const 60
                                                global.get 1
                                                i32.const 1
                                                i32.eq
                                                br_if 21 (;@1;)
                                                drop
                                              end
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 3
                                                i32.const 1
                                                i32.add
                                                local.set 3
                                                br 2 (;@20;)
                                              end
                                            end
                                          end
                                          global.get 1
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 2
                                            i32.load8_u offset=100
                                            local.set 3
                                          end
                                          global.get 1
                                          i32.eqz
                                          local.get 5
                                          i32.const 61
                                          i32.eq
                                          i32.or
                                          if  ;; label = @20
                                            local.get 7
                                            local.get 3
                                            call $fn_22
                                            i32.const 61
                                            global.get 1
                                            i32.const 1
                                            i32.eq
                                            br_if 19 (;@1;)
                                            drop
                                          end
                                          global.get 1
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 2
                                            i64.load offset=88
                                            local.set 1
                                          end
                                          global.get 1
                                          i32.eqz
                                          local.get 5
                                          i32.const 62
                                          i32.eq
                                          i32.or
                                          if  ;; label = @20
                                            local.get 0
                                            local.get 1
                                            call $via_QTS_bjson_encode_119
                                            i32.const 62
                                            global.get 1
                                            i32.const 1
                                            i32.eq
                                            br_if 19 (;@1;)
                                            drop
                                            local.set 0
                                          end
                                          global.get 1
                                          i32.eqz
                                          if  ;; label = @20
                                            i32.const -1
                                            i32.const 0
                                            local.get 0
                                            select
                                            local.set 3
                                            br 18 (;@2;)
                                          end
                                        end
                                        global.get 1
                                        i32.eqz
                                        if  ;; label = @19
                                          local.get 1
                                          i32.wrap_i64
                                          local.set 9
                                          local.get 0
                                          i32.load8_u offset=30
                                          i32.eqz
                                          local.tee 2
                                          br_if 3 (;@16;)
                                          local.get 0
                                          i32.const 68
                                          i32.add
                                          local.set 7
                                          local.get 0
                                          i32.load offset=72
                                          local.tee 4
                                          i32.eqz
                                          local.set 2
                                        end
                                        block  ;; label = @19
                                          global.get 1
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 2
                                            br_if 1 (;@19;)
                                            local.get 0
                                            i32.load offset=80
                                            local.get 9
                                            i32.const 3163
                                            i32.mul
                                            local.tee 10
                                            local.get 0
                                            i32.load offset=84
                                            i32.const 1
                                            i32.sub
                                            i32.and
                                            i32.const 2
                                            i32.shl
                                            i32.add
                                            local.set 3
                                            loop  ;; label = @21
                                              local.get 3
                                              i32.load
                                              local.tee 2
                                              i32.const -1
                                              i32.eq
                                              local.tee 3
                                              br_if 2 (;@19;)
                                              local.get 7
                                              i32.load
                                              local.get 2
                                              i32.const 3
                                              i32.shl
                                              i32.add
                                              local.tee 10
                                              i32.const 4
                                              i32.add
                                              local.set 3
                                              local.get 10
                                              i32.load
                                              local.get 9
                                              i32.ne
                                              local.tee 10
                                              br_if 0 (;@21;)
                                            end
                                            local.get 2
                                            i32.const 0
                                            i32.lt_s
                                            local.tee 3
                                            br_if 1 (;@19;)
                                            local.get 0
                                            i32.const 4
                                            i32.add
                                            local.set 0
                                          end
                                          global.get 1
                                          i32.eqz
                                          local.get 5
                                          i32.const 63
                                          i32.eq
                                          i32.or
                                          if  ;; label = @20
                                            local.get 0
                                            i32.const 19
                                            call $fn_22
                                            i32.const 63
                                            global.get 1
                                            i32.const 1
                                            i32.eq
                                            br_if 19 (;@1;)
                                            drop
                                          end
                                          global.get 1
                                          i32.eqz
                                          local.get 5
                                          i32.const 64
                                          i32.eq
                                          i32.or
                                          if  ;; label = @20
                                            local.get 0
                                            local.get 2
                                            call $via_QTS_bjson_encode_43
                                            i32.const 64
                                            global.get 1
                                            i32.const 1
                                            i32.eq
                                            br_if 19 (;@1;)
                                            drop
                                          end
                                          global.get 1
                                          i32.eqz
                                          br_if 15 (;@4;)
                                        end
                                        global.get 1
                                        i32.eqz
                                        if  ;; label = @19
                                          i32.const -1
                                          local.set 3
                                          local.get 4
                                          i32.const 1
                                          i32.add
                                          local.set 4
                                          local.get 0
                                          i32.const 76
                                          i32.add
                                          local.set 2
                                        end
                                        global.get 1
                                        i32.eqz
                                        local.get 5
                                        i32.const 65
                                        i32.eq
                                        i32.or
                                        if  ;; label = @19
                                          local.get 6
                                          local.get 7
                                          i32.const 8
                                          local.get 2
                                          local.get 4
                                          call $fn_85
                                          i32.const 65
                                          global.get 1
                                          i32.const 1
                                          i32.eq
                                          br_if 18 (;@1;)
                                          drop
                                          local.set 2
                                        end
                                        global.get 1
                                        i32.eqz
                                        if  ;; label = @19
                                          local.get 2
                                          br_if 17 (;@2;)
                                          local.get 0
                                          i32.load offset=84
                                          local.tee 7
                                          local.get 0
                                          i32.load offset=72
                                          local.tee 10
                                          i32.const 1
                                          i32.add
                                          local.tee 11
                                          i32.gt_u
                                          local.tee 2
                                          if  ;; label = @20
                                            local.get 0
                                            i32.load offset=80
                                            local.set 4
                                            br 5 (;@15;)
                                          end
                                          i32.const 4
                                          local.get 7
                                          local.get 7
                                          i32.const 4
                                          i32.le_u
                                          select
                                          local.set 4
                                          loop  ;; label = @20
                                            local.get 4
                                            local.set 7
                                            local.get 4
                                            i32.const 1
                                            i32.shl
                                            local.set 4
                                            local.get 7
                                            local.get 10
                                            i32.le_u
                                            br_if 0 (;@20;)
                                          end
                                          local.get 7
                                          i32.const 2
                                          i32.shl
                                          local.set 2
                                        end
                                        global.get 1
                                        i32.eqz
                                        local.get 5
                                        i32.const 66
                                        i32.eq
                                        i32.or
                                        if  ;; label = @19
                                          local.get 6
                                          local.get 2
                                          call $fn_40
                                          i32.const 66
                                          global.get 1
                                          i32.const 1
                                          i32.eq
                                          br_if 18 (;@1;)
                                          drop
                                          local.set 4
                                        end
                                        global.get 1
                                        i32.eqz
                                        if  ;; label = @19
                                          local.get 4
                                          i32.eqz
                                          br_if 17 (;@2;)
                                          local.get 6
                                          i32.load offset=16
                                          local.tee 2
                                          i32.const 16
                                          i32.add
                                          local.set 3
                                          local.get 0
                                          i32.load offset=80
                                          local.set 6
                                          local.get 2
                                          i32.load offset=4
                                          local.set 2
                                        end
                                        global.get 1
                                        i32.eqz
                                        local.get 5
                                        i32.const 67
                                        i32.eq
                                        i32.or
                                        if  ;; label = @19
                                          local.get 3
                                          local.get 6
                                          local.get 2
                                          call_indirect (type 0)
                                          i32.const 67
                                          global.get 1
                                          i32.const 1
                                          i32.eq
                                          br_if 18 (;@1;)
                                          drop
                                        end
                                        global.get 1
                                        i32.eqz
                                        if  ;; label = @19
                                          local.get 0
                                          local.get 7
                                          i32.store offset=84
                                          local.get 0
                                          local.get 4
                                          i32.store offset=80
                                          i32.const 0
                                          local.set 6
                                          i32.const 0
                                          local.set 3
                                          loop  ;; label = @20
                                            local.get 3
                                            local.get 7
                                            i32.ge_u
                                            if  ;; label = @21
                                              loop  ;; label = @22
                                                local.get 6
                                                local.get 0
                                                i32.load offset=72
                                                local.tee 10
                                                i32.lt_u
                                                local.tee 2
                                                if  ;; label = @23
                                                  local.get 0
                                                  i32.load offset=68
                                                  local.get 6
                                                  i32.const 3
                                                  i32.shl
                                                  i32.add
                                                  local.tee 2
                                                  local.tee 3
                                                  local.get 4
                                                  local.get 0
                                                  i32.load offset=84
                                                  i32.const 1
                                                  i32.sub
                                                  local.get 2
                                                  i32.load
                                                  i32.const 3163
                                                  i32.mul
                                                  i32.and
                                                  i32.const 2
                                                  i32.shl
                                                  i32.add
                                                  local.tee 2
                                                  i32.load
                                                  i32.store offset=4
                                                  local.get 2
                                                  local.get 6
                                                  i32.store
                                                  local.get 6
                                                  i32.const 1
                                                  i32.add
                                                  local.set 6
                                                  br 1 (;@22;)
                                                end
                                              end
                                              local.get 10
                                              i32.const 1
                                              i32.add
                                              local.set 11
                                              local.get 0
                                              i32.load offset=84
                                              local.set 7
                                              br 6 (;@15;)
                                            else
                                              local.get 4
                                              local.get 3
                                              i32.const 2
                                              i32.shl
                                              i32.add
                                              i32.const -1
                                              i32.store
                                              local.get 3
                                              i32.const 1
                                              i32.add
                                              local.set 3
                                              local.get 0
                                              i32.load offset=84
                                              local.set 7
                                              br 1 (;@20;)
                                            end
                                            unreachable
                                          end
                                          unreachable
                                        end
                                      end
                                      local.get 4
                                      local.get 0
                                      i32.const 4
                                      i32.add
                                      global.get 1
                                      select
                                      local.set 4
                                      global.get 1
                                      i32.eqz
                                      local.get 5
                                      i32.const 68
                                      i32.eq
                                      i32.or
                                      if  ;; label = @18
                                        local.get 4
                                        i32.const 10
                                        call $fn_22
                                        i32.const 68
                                        global.get 1
                                        i32.const 1
                                        i32.eq
                                        br_if 17 (;@1;)
                                        drop
                                      end
                                      global.get 1
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 1
                                        i32.wrap_i64
                                        local.set 2
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              local.get 1
                                              i64.const -4294967296
                                              i64.and
                                              local.tee 1
                                              i64.const 30064771072
                                              i64.eq
                                              if  ;; label = @22
                                                local.get 12
                                                local.get 2
                                                i32.store offset=24
                                                local.get 12
                                                i64.const 4294967296
                                                i64.store offset=16 align=4
                                                local.get 12
                                                i32.const 20
                                                i32.add
                                                local.set 6
                                                local.get 12
                                                i32.const 16
                                                i32.add
                                                local.set 0
                                                br 1 (;@21;)
                                              end
                                              local.get 2
                                              i32.const 4
                                              i32.add
                                              local.set 6
                                              local.get 2
                                              i32.load offset=4
                                              local.tee 3
                                              i32.const 1
                                              i32.ne
                                              br_if 1 (;@20;)
                                              local.get 2
                                              local.set 0
                                              local.get 2
                                              i32.load offset=8
                                              local.set 2
                                            end
                                            i32.const 1
                                            local.set 3
                                            local.get 2
                                            i32.eqz
                                            local.tee 2
                                            br_if 1 (;@19;)
                                            local.get 0
                                            local.set 2
                                          end
                                          local.get 3
                                          i32.const 2
                                          i32.shl
                                          local.tee 3
                                          i32.const 3
                                          i32.sub
                                          local.set 7
                                          local.get 3
                                          local.get 6
                                          i32.add
                                          i32.load
                                          local.set 9
                                          i32.const 24
                                          local.set 0
                                          loop  ;; label = @20
                                            local.get 0
                                            i32.eqz
                                            local.tee 10
                                            if  ;; label = @21
                                              local.get 2
                                              local.set 0
                                              br 2 (;@19;)
                                            end
                                            local.get 9
                                            local.get 0
                                            i32.shr_u
                                            local.tee 10
                                            i32.const 255
                                            i32.and
                                            i32.const 1
                                            i32.sub
                                            i32.const 254
                                            i32.lt_u
                                            local.set 11
                                            local.get 11
                                            local.get 9
                                            local.get 0
                                            i32.const 1
                                            i32.sub
                                            i32.shr_u
                                            local.tee 13
                                            local.get 10
                                            i32.xor
                                            i32.const 1
                                            i32.and
                                            i32.or
                                            local.tee 10
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 3
                                              i32.const 1
                                              i32.sub
                                              local.set 3
                                              local.get 0
                                              i32.const 8
                                              i32.sub
                                              local.set 0
                                              br 1 (;@20;)
                                            end
                                          end
                                          local.get 2
                                          local.set 0
                                          local.get 3
                                          local.set 7
                                        end
                                      end
                                      global.get 1
                                      i32.eqz
                                      local.get 5
                                      i32.const 69
                                      i32.eq
                                      i32.or
                                      if  ;; label = @18
                                        local.get 4
                                        local.get 7
                                        call $via_QTS_bjson_encode_43
                                        i32.const 69
                                        global.get 1
                                        i32.const 1
                                        i32.eq
                                        br_if 17 (;@1;)
                                        drop
                                      end
                                      global.get 1
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 7
                                        i32.eqz
                                        br_if 14 (;@4;)
                                        local.get 0
                                        i32.const 8
                                        i32.add
                                        local.set 2
                                        local.get 7
                                        i32.const 2
                                        i32.shr_u
                                        local.set 3
                                        i32.const 0
                                        local.set 0
                                      end
                                      loop  ;; label = @18
                                        local.get 15
                                        local.get 9
                                        local.get 0
                                        local.get 3
                                        i32.eq
                                        global.get 1
                                        select
                                        local.tee 9
                                        global.get 1
                                        select
                                        local.tee 15
                                        global.get 1
                                        i32.const 2
                                        i32.eq
                                        i32.or
                                        if  ;; label = @19
                                          global.get 1
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 7
                                            i32.const 3
                                            i32.and
                                            local.set 2
                                            i32.const 0
                                            local.set 0
                                          end
                                          loop  ;; label = @20
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 0
                                              local.get 2
                                              i32.eq
                                              local.tee 3
                                              br_if 17 (;@4;)
                                              local.get 6
                                              local.get 6
                                              i32.load
                                              i32.const 2
                                              i32.shl
                                              i32.add
                                              i32.load
                                              local.get 0
                                              i32.const 3
                                              i32.shl
                                              local.tee 7
                                              i32.shr_u
                                              i32.const 255
                                              i32.and
                                              local.set 3
                                            end
                                            global.get 1
                                            i32.eqz
                                            local.get 5
                                            i32.const 70
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              local.get 4
                                              local.get 3
                                              call $fn_22
                                              i32.const 70
                                              global.get 1
                                              i32.const 1
                                              i32.eq
                                              br_if 20 (;@1;)
                                              drop
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 0
                                              i32.const 1
                                              i32.add
                                              local.set 0
                                              br 1 (;@20;)
                                            end
                                          end
                                        end
                                        local.get 15
                                        i32.eqz
                                        global.get 1
                                        i32.const 2
                                        i32.eq
                                        i32.or
                                        if  ;; label = @19
                                          global.get 1
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 0
                                            i32.const 2
                                            i32.shl
                                            local.get 2
                                            i32.add
                                            i32.load
                                            local.set 9
                                          end
                                          global.get 1
                                          i32.eqz
                                          local.get 5
                                          i32.const 71
                                          i32.eq
                                          i32.or
                                          if  ;; label = @20
                                            local.get 4
                                            local.get 9
                                            call $via_QTS_bjson_encode_32
                                            i32.const 71
                                            global.get 1
                                            i32.const 1
                                            i32.eq
                                            br_if 19 (;@1;)
                                            drop
                                          end
                                          global.get 1
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 0
                                            i32.const 1
                                            i32.add
                                            local.set 0
                                            br 2 (;@18;)
                                          end
                                        end
                                      end
                                    end
                                    local.get 0
                                    local.get 0
                                    i32.const 4
                                    i32.add
                                    global.get 1
                                    select
                                    local.set 0
                                    global.get 1
                                    i32.eqz
                                    local.get 5
                                    i32.const 72
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      local.get 0
                                      i32.const 1
                                      call $fn_22
                                      i32.const 72
                                      global.get 1
                                      i32.const 1
                                      i32.eq
                                      br_if 16 (;@1;)
                                      drop
                                    end
                                    global.get 1
                                    i32.eqz
                                    br_if 12 (;@4;)
                                  end
                                  global.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 9
                                    i32.load16_u offset=4
                                    local.tee 2
                                    i32.const 16384
                                    i32.and
                                    local.set 3
                                  end
                                  local.get 3
                                  global.get 1
                                  i32.const 2
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    global.get 1
                                    i32.eqz
                                    local.get 5
                                    i32.const 73
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      local.get 6
                                      i32.const 16695
                                      i32.const 0
                                      call $fn_23
                                      i32.const 73
                                      global.get 1
                                      i32.const 1
                                      i32.eq
                                      br_if 16 (;@1;)
                                      drop
                                    end
                                    global.get 1
                                    i32.eqz
                                    br_if 13 (;@3;)
                                  end
                                  global.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 9
                                    local.get 2
                                    i32.const 16384
                                    i32.or
                                    local.tee 2
                                    i32.store16 offset=4
                                    br 2 (;@14;)
                                  end
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 0
                                  local.get 11
                                  i32.store offset=72
                                  local.get 0
                                  i32.load offset=68
                                  local.get 10
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  local.tee 2
                                  local.get 9
                                  i32.store
                                  local.get 2
                                  local.tee 3
                                  local.get 4
                                  local.get 7
                                  i32.const 1
                                  i32.sub
                                  local.get 9
                                  i32.const 3163
                                  i32.mul
                                  i32.and
                                  i32.const 2
                                  i32.shl
                                  i32.add
                                  local.tee 2
                                  i32.load
                                  local.tee 7
                                  i32.store offset=4
                                  local.get 2
                                  local.get 10
                                  i32.store
                                end
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 9
                                i32.load16_u offset=6
                                local.tee 2
                                i32.const 1
                                i32.sub
                                local.set 3
                              end
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        global.get 1
                                        i32.eqz
                                        if  ;; label = @19
                                          block  ;; label = @20
                                            local.get 3
                                            br_table 10 (;@10;) 0 (;@20;) 3 (;@17;) 4 (;@16;) 4 (;@16;) 4 (;@16;) 3 (;@17;) 3 (;@17;) 3 (;@17;) 5 (;@15;) 3 (;@17;) 3 (;@17;) 3 (;@17;) 3 (;@17;) 3 (;@17;) 3 (;@17;) 3 (;@17;) 3 (;@17;) 9 (;@11;) 6 (;@14;) 2 (;@18;)
                                          end
                                          local.get 0
                                          i32.load
                                          local.set 7
                                          local.get 0
                                          i32.const 4
                                          i32.add
                                          local.set 3
                                          block (result i32)  ;; label = @20
                                            block  ;; label = @21
                                              local.get 0
                                              i32.load8_u offset=28
                                              i32.eqz
                                              br_if 0 (;@21;)
                                              local.get 9
                                              i32.load8_u offset=5
                                              i32.const 1
                                              i32.and
                                              br_if 0 (;@21;)
                                              i32.const 0
                                              local.set 13
                                              i32.const 11
                                              br 1 (;@20;)
                                            end
                                            i32.const 1
                                            local.set 13
                                            i32.const 9
                                          end
                                          local.set 2
                                        end
                                        global.get 1
                                        i32.eqz
                                        local.get 5
                                        i32.const 74
                                        i32.eq
                                        i32.or
                                        if  ;; label = @19
                                          local.get 3
                                          local.get 2
                                          call $fn_22
                                          i32.const 74
                                          global.get 1
                                          i32.const 1
                                          i32.eq
                                          br_if 18 (;@1;)
                                          drop
                                        end
                                        local.get 2
                                        local.get 12
                                        i32.const 16
                                        i32.add
                                        global.get 1
                                        select
                                        local.set 2
                                        global.get 1
                                        i32.eqz
                                        local.get 5
                                        i32.const 75
                                        i32.eq
                                        i32.or
                                        if  ;; label = @19
                                          local.get 7
                                          local.get 2
                                          local.get 1
                                          call $fn_220
                                          i32.const 75
                                          global.get 1
                                          i32.const 1
                                          i32.eq
                                          br_if 18 (;@1;)
                                          drop
                                          local.set 2
                                        end
                                        global.get 1
                                        i32.eqz
                                        if  ;; label = @19
                                          local.get 2
                                          br_if 13 (;@6;)
                                          local.get 3
                                          local.set 2
                                          local.get 12
                                          i32.load offset=16
                                          local.set 3
                                        end
                                        global.get 1
                                        i32.eqz
                                        local.get 5
                                        i32.const 76
                                        i32.eq
                                        i32.or
                                        if  ;; label = @19
                                          local.get 2
                                          local.get 3
                                          call $via_QTS_bjson_encode_43
                                          i32.const 76
                                          global.get 1
                                          i32.const 1
                                          i32.eq
                                          br_if 18 (;@1;)
                                          drop
                                        end
                                        global.get 1
                                        i32.eqz
                                        if  ;; label = @19
                                          local.get 9
                                          i32.load8_u offset=5
                                          i32.const 8
                                          i32.and
                                          i32.eqz
                                          local.tee 2
                                          br_if 10 (;@9;)
                                          i32.const 0
                                          local.set 2
                                        end
                                        loop  ;; label = @19
                                          global.get 1
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 9
                                            i32.load offset=40
                                            local.tee 6
                                            local.get 2
                                            i32.le_u
                                            local.set 4
                                          end
                                          local.get 4
                                          global.get 1
                                          i32.const 2
                                          i32.eq
                                          i32.or
                                          if  ;; label = @20
                                            local.get 2
                                            local.get 6
                                            local.get 3
                                            local.get 3
                                            local.get 6
                                            i32.lt_u
                                            select
                                            global.get 1
                                            select
                                            local.set 2
                                            loop  ;; label = @21
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 2
                                                local.get 6
                                                i32.eq
                                                local.tee 3
                                                br_if 14 (;@8;)
                                                local.get 6
                                                i32.const 1
                                                i32.add
                                                local.set 6
                                              end
                                              global.get 1
                                              i32.eqz
                                              local.get 5
                                              i32.const 77
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 0
                                                i64.const 12884901888
                                                call $via_QTS_bjson_encode_119
                                                i32.const 77
                                                global.get 1
                                                i32.const 1
                                                i32.eq
                                                br_if 21 (;@1;)
                                                drop
                                                local.set 3
                                              end
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 3
                                                i32.eqz
                                                local.tee 3
                                                br_if 1 (;@21;)
                                              end
                                            end
                                            global.get 1
                                            i32.eqz
                                            br_if 14 (;@6;)
                                          end
                                          global.get 1
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 2
                                            i32.const 3
                                            i32.shl
                                            local.set 4
                                            local.get 2
                                            i32.const 1
                                            i32.add
                                            local.set 2
                                            local.get 9
                                            i32.load offset=36
                                            local.tee 6
                                            local.get 4
                                            i32.add
                                            local.tee 4
                                            i64.load
                                            local.set 1
                                          end
                                          global.get 1
                                          i32.eqz
                                          local.get 5
                                          i32.const 78
                                          i32.eq
                                          i32.or
                                          if  ;; label = @20
                                            local.get 0
                                            local.get 1
                                            call $via_QTS_bjson_encode_119
                                            i32.const 78
                                            global.get 1
                                            i32.const 1
                                            i32.eq
                                            br_if 19 (;@1;)
                                            drop
                                            local.set 4
                                          end
                                          global.get 1
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 4
                                            i32.eqz
                                            local.tee 4
                                            br_if 1 (;@19;)
                                          end
                                        end
                                        global.get 1
                                        i32.eqz
                                        br_if 12 (;@6;)
                                      end
                                      global.get 1
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 2
                                        i32.const 34
                                        i32.eq
                                        local.tee 3
                                        br_if 2 (;@16;)
                                      end
                                    end
                                    global.get 1
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 2
                                      i32.const 21
                                      i32.sub
                                      i32.const 65535
                                      i32.and
                                      i32.const 11
                                      i32.le_u
                                      local.set 2
                                    end
                                    local.get 2
                                    global.get 1
                                    i32.const 2
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      global.get 1
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 9
                                        i32.load offset=32
                                        local.set 7
                                        local.get 0
                                        i32.const 4
                                        i32.add
                                        local.set 2
                                      end
                                      global.get 1
                                      i32.eqz
                                      local.get 5
                                      i32.const 79
                                      i32.eq
                                      i32.or
                                      if  ;; label = @18
                                        local.get 2
                                        i32.const 14
                                        call $fn_22
                                        i32.const 79
                                        global.get 1
                                        i32.const 1
                                        i32.eq
                                        br_if 17 (;@1;)
                                        drop
                                      end
                                      global.get 1
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 9
                                        i32.load8_u offset=6
                                        i32.const 21
                                        i32.sub
                                        i32.const 255
                                        i32.and
                                        local.set 3
                                      end
                                      global.get 1
                                      i32.eqz
                                      local.get 5
                                      i32.const 80
                                      i32.eq
                                      i32.or
                                      if  ;; label = @18
                                        local.get 2
                                        local.get 3
                                        call $fn_22
                                        i32.const 80
                                        global.get 1
                                        i32.const 1
                                        i32.eq
                                        br_if 17 (;@1;)
                                        drop
                                      end
                                      global.get 1
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 9
                                        i32.load offset=40
                                        local.set 3
                                      end
                                      global.get 1
                                      i32.eqz
                                      local.get 5
                                      i32.const 81
                                      i32.eq
                                      i32.or
                                      if  ;; label = @18
                                        local.get 2
                                        local.get 3
                                        call $via_QTS_bjson_encode_43
                                        i32.const 81
                                        global.get 1
                                        i32.const 1
                                        i32.eq
                                        br_if 17 (;@1;)
                                        drop
                                      end
                                      global.get 1
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 7
                                        i32.load offset=16
                                        local.set 3
                                      end
                                      global.get 1
                                      i32.eqz
                                      local.get 5
                                      i32.const 82
                                      i32.eq
                                      i32.or
                                      if  ;; label = @18
                                        local.get 2
                                        local.get 3
                                        call $via_QTS_bjson_encode_43
                                        i32.const 82
                                        global.get 1
                                        i32.const 1
                                        i32.eq
                                        br_if 17 (;@1;)
                                        drop
                                      end
                                      global.get 1
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 7
                                        i64.load32_u offset=12
                                        i64.const -4294967296
                                        i64.or
                                        local.set 1
                                      end
                                      global.get 1
                                      i32.eqz
                                      local.get 5
                                      i32.const 83
                                      i32.eq
                                      i32.or
                                      if  ;; label = @18
                                        local.get 0
                                        local.get 1
                                        call $via_QTS_bjson_encode_119
                                        i32.const 83
                                        global.get 1
                                        i32.const 1
                                        i32.eq
                                        br_if 17 (;@1;)
                                        drop
                                        local.set 0
                                      end
                                      global.get 1
                                      i32.eqz
                                      if  ;; label = @18
                                        i32.const -1
                                        i32.const 0
                                        local.get 0
                                        select
                                        local.set 11
                                        br 13 (;@5;)
                                      end
                                    end
                                    global.get 1
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 0
                                      i32.load
                                      local.set 0
                                    end
                                    global.get 1
                                    i32.eqz
                                    local.get 5
                                    i32.const 84
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      local.get 0
                                      i32.const 7354
                                      i32.const 0
                                      call $fn_23
                                      i32.const 84
                                      global.get 1
                                      i32.const 1
                                      i32.eq
                                      br_if 16 (;@1;)
                                      drop
                                    end
                                    global.get 1
                                    i32.eqz
                                    br_if 10 (;@6;)
                                  end
                                  local.get 2
                                  local.get 0
                                  i32.const 4
                                  i32.add
                                  global.get 1
                                  select
                                  local.set 2
                                  global.get 1
                                  i32.eqz
                                  local.get 5
                                  i32.const 85
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    local.get 2
                                    i32.const 18
                                    call $fn_22
                                    i32.const 85
                                    global.get 1
                                    i32.const 1
                                    i32.eq
                                    br_if 15 (;@1;)
                                    drop
                                  end
                                  global.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 9
                                    i64.load offset=32
                                    local.set 1
                                  end
                                  global.get 1
                                  i32.eqz
                                  local.get 5
                                  i32.const 86
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    local.get 0
                                    local.get 1
                                    call $via_QTS_bjson_encode_119
                                    i32.const 86
                                    global.get 1
                                    i32.const 1
                                    i32.eq
                                    br_if 15 (;@1;)
                                    drop
                                    local.set 11
                                  end
                                  global.get 1
                                  i32.eqz
                                  br_if 10 (;@5;)
                                end
                                local.get 2
                                local.get 0
                                i32.const 4
                                i32.add
                                global.get 1
                                select
                                local.set 2
                                global.get 1
                                i32.eqz
                                local.get 5
                                i32.const 87
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 2
                                  i32.const 17
                                  call $fn_22
                                  i32.const 87
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 9
                                  i64.load offset=32
                                  local.set 1
                                end
                                global.get 1
                                i32.eqz
                                local.get 5
                                i32.const 88
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 1
                                  call $via_QTS_bjson_encode_119
                                  i32.const 88
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                  local.set 11
                                end
                                global.get 1
                                i32.eqz
                                br_if 9 (;@5;)
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 0
                                i32.load8_u offset=29
                                local.tee 2
                                br_if 2 (;@12;)
                                local.get 0
                                i32.load
                                local.set 6
                              end
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 12
                              local.get 13
                              i32.store
                            end
                            global.get 1
                            i32.eqz
                            local.get 5
                            i32.const 89
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 6
                              i32.const 23147
                              local.get 12
                              call $fn_55
                              i32.const 89
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                            end
                            global.get 1
                            i32.eqz
                            br_if 9 (;@3;)
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 9
                            i32.load offset=32
                            local.tee 2
                            i32.load8_u offset=8
                            i32.eqz
                            local.set 3
                          end
                          local.get 3
                          global.get 1
                          i32.const 2
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 7
                            local.get 0
                            i32.const 4
                            i32.add
                            global.get 1
                            select
                            local.set 7
                            global.get 1
                            i32.eqz
                            local.get 5
                            i32.const 90
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 7
                              i32.const 16
                              call $fn_22
                              i32.const 90
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 2
                              i32.load
                              local.set 3
                            end
                            global.get 1
                            i32.eqz
                            local.get 5
                            i32.const 91
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 7
                              local.get 3
                              call $via_QTS_bjson_encode_43
                              i32.const 91
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 2
                              i32.load offset=4
                              local.set 3
                            end
                            global.get 1
                            i32.eqz
                            local.get 5
                            i32.const 92
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 7
                              local.get 3
                              call $via_QTS_bjson_encode_43
                              i32.const 92
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 2
                              i64.load32_u offset=12
                              local.set 1
                            end
                            global.get 1
                            i32.eqz
                            local.get 5
                            i32.const 93
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              local.get 1
                              call $via_QTS_bjson_encode_823
                              i32.const 93
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 0
                              i32.const 56
                              i32.add
                              local.set 7
                              local.get 0
                              i32.load offset=60
                              i32.const 1
                              i32.add
                              local.set 6
                              local.get 0
                              i32.load
                              local.set 3
                              local.get 0
                              i32.const -64
                              i32.sub
                              local.set 4
                            end
                            global.get 1
                            i32.eqz
                            local.get 5
                            i32.const 94
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 3
                              local.get 7
                              i32.const 4
                              local.get 4
                              local.get 6
                              call $fn_85
                              i32.const 94
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                              local.set 3
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 3
                              br_if 7 (;@6;)
                              local.get 2
                              i32.load offset=12
                              local.set 2
                              local.get 0
                              local.get 0
                              i32.load offset=60
                              local.tee 7
                              i32.const 1
                              i32.add
                              i32.store offset=60
                              local.get 7
                              i32.const 2
                              i32.shl
                              local.tee 3
                              local.get 0
                              i32.load offset=56
                              i32.add
                              local.get 2
                              i32.store
                              i32.const 0
                              local.set 11
                              br 8 (;@5;)
                            end
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            i32.const 18345
                            i32.const 18527
                            i32.const 37521
                            i32.const 9877
                            call $host_b
                            unreachable
                          end
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 9
                          i32.load offset=32
                          local.tee 2
                          i32.load8_u offset=8
                          local.set 3
                        end
                        local.get 3
                        global.get 1
                        i32.const 2
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 0
                            i32.load
                            local.set 0
                          end
                          global.get 1
                          i32.eqz
                          local.get 5
                          i32.const 95
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            call $fn_132
                            i32.const 95
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                          end
                          global.get 1
                          i32.eqz
                          br_if 5 (;@6;)
                        end
                        local.get 0
                        local.get 0
                        i32.const 4
                        i32.add
                        global.get 1
                        select
                        local.set 0
                        global.get 1
                        i32.eqz
                        local.get 5
                        i32.const 96
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          i32.const 15
                          call $fn_22
                          i32.const 96
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 2
                          i32.load
                          local.set 3
                        end
                        global.get 1
                        i32.eqz
                        local.get 5
                        i32.const 97
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 3
                          call $via_QTS_bjson_encode_43
                          i32.const 97
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 2
                          i32.load offset=4
                          local.set 3
                        end
                        global.get 1
                        i32.eqz
                        local.get 5
                        i32.const 98
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 3
                          call $via_QTS_bjson_encode_43
                          i32.const 98
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 2
                          i32.load offset=12
                          local.set 3
                          local.get 2
                          i32.load
                          local.set 2
                        end
                        global.get 1
                        i32.eqz
                        local.get 5
                        i32.const 99
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 3
                          local.get 2
                          call $fn_97
                          i32.const 99
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                          local.set 0
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          i32.const 0
                          local.set 11
                          br 6 (;@5;)
                        end
                      end
                      local.get 10
                      local.get 0
                      i32.const 4
                      i32.add
                      global.get 1
                      select
                      local.set 10
                      global.get 1
                      i32.eqz
                      local.get 5
                      i32.const 100
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 10
                        i32.const 8
                        call $fn_22
                        i32.const 100
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        i32.const 0
                        local.set 11
                        i32.const 0
                        local.set 13
                        i32.const 0
                        local.set 7
                        local.get 9
                        i32.load offset=20
                        local.tee 16
                        i32.const 48
                        i32.add
                        local.set 3
                      end
                      loop  ;; label = @10
                        local.get 2
                        local.get 7
                        i32.const 1
                        i32.sub
                        global.get 1
                        select
                        local.set 2
                        block  ;; label = @11
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            block  ;; label = @13
                              local.get 2
                              br_table 0 (;@13;) 8 (;@5;) 2 (;@11;)
                            end
                          end
                          global.get 1
                          i32.eqz
                          local.get 5
                          i32.const 101
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 10
                            local.get 13
                            call $via_QTS_bjson_encode_43
                            i32.const 101
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                          end
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          i32.const 0
                          local.set 6
                          local.get 3
                          local.set 2
                        end
                        loop  ;; label = @11
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 6
                            local.get 16
                            i32.load offset=32
                            i32.lt_u
                            local.set 4
                          end
                          local.get 4
                          global.get 1
                          i32.const 2
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 2
                              i32.load offset=4
                              local.tee 4
                              i32.eqz
                              local.set 14
                            end
                            block  ;; label = @13
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 14
                                br_if 1 (;@13;)
                                local.get 0
                                i32.load
                                local.get 4
                                call $fn_333
                                local.tee 14
                                br_if 1 (;@13;)
                                local.get 2
                                i32.load
                                local.tee 14
                                i32.const 268435456
                                i32.and
                                i32.eqz
                                br_if 1 (;@13;)
                                local.get 14
                                i32.const 1073741824
                                i32.ge_u
                                local.set 14
                              end
                              local.get 14
                              global.get 1
                              i32.const 2
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 0
                                  i32.load
                                  local.set 0
                                end
                                global.get 1
                                i32.eqz
                                local.get 5
                                i32.const 102
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  i32.const 17588
                                  i32.const 0
                                  call $fn_23
                                  i32.const 102
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                end
                                global.get 1
                                i32.eqz
                                br_if 8 (;@6;)
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 7
                                i32.eqz
                                local.tee 14
                                if  ;; label = @15
                                  local.get 13
                                  i32.const 1
                                  i32.add
                                  local.set 13
                                  br 2 (;@13;)
                                end
                              end
                              global.get 1
                              i32.eqz
                              local.get 5
                              i32.const 103
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 0
                                local.get 4
                                call $via_QTS_bjson_encode_185
                                i32.const 103
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 6
                                i32.const 3
                                i32.shl
                                local.tee 14
                                local.get 9
                                i32.load offset=24
                                i32.add
                                local.tee 4
                                i64.load
                                local.set 1
                              end
                              global.get 1
                              i32.eqz
                              local.get 5
                              i32.const 104
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 0
                                local.get 1
                                call $via_QTS_bjson_encode_119
                                i32.const 104
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                                local.set 4
                              end
                              global.get 1
                              i32.const 1
                              local.get 4
                              select
                              i32.eqz
                              br_if 7 (;@6;)
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 2
                              i32.const 8
                              i32.add
                              local.set 2
                              local.get 6
                              i32.const 1
                              i32.add
                              local.set 6
                              br 2 (;@11;)
                            end
                          end
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 7
                          i32.const 1
                          i32.add
                          local.set 7
                          br 1 (;@10;)
                        end
                      end
                    end
                    local.get 2
                    i32.const 0
                    global.get 1
                    select
                    local.set 2
                    loop  ;; label = @9
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 2
                        local.get 3
                        i32.eq
                        local.tee 4
                        br_if 2 (;@8;)
                      end
                      global.get 1
                      i32.eqz
                      local.get 5
                      i32.const 105
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 7
                        local.get 2
                        call $fn_508
                        i32.const 105
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 6
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 6
                        i32.eqz
                        br_if 4 (;@6;)
                        local.get 9
                        i32.load offset=20
                        local.tee 4
                        i32.const 48
                        i32.add
                        local.set 11
                        local.get 4
                        i32.load offset=24
                        local.get 6
                        i32.and
                        i32.const -1
                        i32.xor
                        i32.const 2
                        i32.shl
                        local.get 4
                        i32.add
                        local.tee 4
                        i32.load
                        local.set 10
                      end
                      loop  ;; label = @10
                        local.get 4
                        local.get 10
                        i32.eqz
                        global.get 1
                        select
                        local.set 4
                        block  ;; label = @11
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            block (result i32)  ;; label = @13
                              local.get 4
                              if  ;; label = @14
                                i32.const 0
                                local.set 10
                                i32.const 0
                                br 1 (;@13;)
                              end
                              local.get 11
                              local.get 10
                              i32.const 1
                              i32.sub
                              i32.const 3
                              i32.shl
                              local.tee 4
                              i32.add
                              local.tee 10
                              i32.load offset=4
                              local.get 6
                              i32.ne
                              br_if 2 (;@11;)
                              local.get 9
                              i32.load offset=24
                              local.tee 11
                              local.get 4
                              i32.add
                            end
                            local.set 4
                          end
                          global.get 1
                          i32.eqz
                          local.get 5
                          i32.const 106
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 7
                            local.get 6
                            call $fn_26
                            i32.const 106
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                          end
                          local.get 6
                          local.get 10
                          i32.eqz
                          global.get 1
                          select
                          local.set 6
                          block  ;; label = @12
                            block  ;; label = @13
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 6
                                br_if 1 (;@13;)
                                local.get 10
                                i32.load
                                local.tee 6
                                i32.const 268435456
                                i32.and
                                i32.eqz
                                local.tee 10
                                br_if 1 (;@13;)
                                local.get 6
                                i32.const 1073741823
                                i32.gt_u
                                local.tee 6
                                br_if 7 (;@7;)
                                local.get 4
                                i64.load
                                local.set 1
                              end
                              global.get 1
                              i32.eqz
                              local.get 5
                              i32.const 107
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 0
                                local.get 1
                                call $via_QTS_bjson_encode_119
                                i32.const 107
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                                local.set 4
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 4
                                i32.eqz
                                local.tee 4
                                br_if 2 (;@12;)
                                br 8 (;@6;)
                              end
                            end
                            global.get 1
                            i32.eqz
                            local.get 5
                            i32.const 108
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              i64.const 12884901888
                              call $via_QTS_bjson_encode_119
                              i32.const 108
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                              local.set 4
                            end
                            global.get 1
                            i32.const 1
                            local.get 4
                            select
                            i32.eqz
                            br_if 6 (;@6;)
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 2
                            i32.const 1
                            i32.add
                            local.set 2
                            br 3 (;@9;)
                          end
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 10
                          i32.load
                          local.tee 4
                          i32.const 67108863
                          i32.and
                          local.set 10
                          br 1 (;@10;)
                        end
                      end
                    end
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    i32.const 0
                    local.set 11
                    local.get 13
                    br_if 3 (;@5;)
                    local.get 9
                    i32.load offset=20
                    local.tee 2
                    i32.const 48
                    i32.add
                    local.set 3
                    local.get 2
                    i32.load offset=24
                    i32.const -1
                    i32.xor
                    i32.const 2
                    i32.shl
                    i32.const -468
                    i32.or
                    local.get 2
                    i32.add
                    i32.load
                    local.set 2
                  end
                  block  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      loop  ;; label = @10
                        local.get 2
                        i32.eqz
                        br_if 2 (;@8;)
                        local.get 3
                        local.get 2
                        i32.const 1
                        i32.sub
                        local.tee 4
                        i32.const 3
                        i32.shl
                        i32.add
                        local.tee 6
                        i32.load
                        local.set 2
                        local.get 6
                        i32.load offset=4
                        i32.const 116
                        i32.ne
                        if  ;; label = @11
                          local.get 2
                          i32.const 67108863
                          i32.and
                          local.set 2
                          br 1 (;@10;)
                        end
                      end
                      local.get 2
                      i32.const 1073741823
                      i32.gt_u
                      br_if 2 (;@7;)
                      local.get 4
                      i32.const 3
                      i32.shl
                      local.tee 3
                      local.get 9
                      i32.load offset=24
                      i32.add
                      i64.load
                      local.set 1
                    end
                    global.get 1
                    i32.eqz
                    local.get 5
                    i32.const 109
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 1
                      call $via_QTS_bjson_encode_119
                      i32.const 109
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 0
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      br_if 3 (;@6;)
                      br 4 (;@5;)
                    end
                  end
                  global.get 1
                  i32.eqz
                  local.get 5
                  i32.const 110
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    i64.const 12884901888
                    call $via_QTS_bjson_encode_119
                    i32.const 110
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 0
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 0
                    br_if 2 (;@6;)
                    br 3 (;@5;)
                  end
                end
                global.get 1
                i32.eqz
                local.get 5
                i32.const 111
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 7
                  i32.const 17588
                  i32.const 0
                  call $fn_23
                  i32.const 111
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
              end
              local.get 11
              i32.const -1
              global.get 1
              select
              local.set 11
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 9
              local.get 9
              i32.load16_u offset=4
              i32.const 49151
              i32.and
              i32.store16 offset=4
              local.get 11
              br_if 2 (;@3;)
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 3
            br 2 (;@2;)
          end
        end
        local.get 3
        i32.const -1
        global.get 1
        select
        local.set 3
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 12
        i32.const 32
        i32.add
        global.set 0
        local.get 3
        return
      end
      unreachable
    end
    local.set 8
    global.get 2
    i32.load
    local.get 8
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 8
    local.get 0
    i32.store
    local.get 8
    local.get 1
    i64.store offset=4 align=4
    local.get 8
    local.get 2
    i32.store offset=12
    local.get 8
    local.get 3
    i32.store offset=16
    local.get 8
    local.get 4
    i32.store offset=20
    local.get 8
    local.get 6
    i32.store offset=24
    local.get 8
    local.get 7
    i32.store offset=28
    local.get 8
    local.get 9
    i32.store offset=32
    local.get 8
    local.get 10
    i32.store offset=36
    local.get 8
    local.get 11
    i32.store offset=40
    local.get 8
    local.get 12
    i32.store offset=44
    local.get 8
    local.get 13
    i32.store offset=48
    local.get 8
    local.get 14
    i32.store offset=52
    local.get 8
    local.get 15
    i32.store offset=56
    local.get 8
    local.get 16
    i32.store offset=60
    global.get 2
    global.get 2
    i32.load
    i32.const -64
    i32.sub
    i32.store
    i32.const 0)
  ;; Function 120
  ;; Direct callers in the API: QTS_GetOwnPropertyNames
  (func $fn_120 (type 16) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 92
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 5
      i32.load
      local.set 0
      local.get 5
      i32.load offset=8
      local.set 2
      local.get 5
      i32.load offset=12
      local.set 3
      local.get 5
      i32.load offset=16
      local.set 4
      local.get 5
      i32.load offset=20
      local.set 6
      local.get 5
      i32.load offset=24
      local.set 7
      local.get 5
      i32.load offset=28
      local.set 10
      local.get 5
      i32.load offset=32
      local.set 9
      local.get 5
      i32.load offset=36
      local.set 8
      local.get 5
      i32.load offset=40
      local.set 11
      local.get 5
      i32.load offset=44
      local.set 12
      local.get 5
      i32.load offset=48
      local.set 13
      local.get 5
      i32.load offset=52
      local.set 14
      local.get 5
      i32.load offset=56
      local.set 15
      local.get 5
      i32.load offset=60
      local.set 16
      local.get 5
      i64.load offset=64 align=4
      local.set 24
      local.get 5
      i32.load offset=72
      local.set 18
      local.get 5
      i32.load offset=76
      local.set 19
      local.get 5
      i32.load offset=80
      local.set 20
      local.get 5
      i32.load offset=84
      local.set 21
      local.get 5
      i32.load offset=88
      local.set 22
      local.get 5
      i32.load offset=4
      local.set 1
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
        local.set 17
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 48
        i32.sub
        local.tee 11
        global.set 0
        local.get 1
        i32.const 0
        i32.store
        local.get 2
        i32.const 0
        i32.store
        local.get 11
        i32.const 0
        i32.store offset=44
        local.get 11
        i32.const 0
        i32.store offset=40
        local.get 4
        i32.const 16
        i32.and
        local.set 21
        local.get 3
        i32.load offset=20
        local.tee 6
        i32.const 48
        i32.add
        local.set 9
        local.get 4
        i32.const 48
        i32.and
        local.set 10
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              loop  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 14
                  local.get 6
                  i32.load offset=32
                  i32.lt_s
                  local.set 8
                end
                local.get 8
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 9
                    i32.load offset=4
                    local.tee 8
                    i32.eqz
                    local.set 7
                  end
                  block  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 7
                      br_if 1 (;@8;)
                      i32.const 0
                      local.get 21
                      local.get 9
                      i32.load
                      i32.const 268435456
                      i32.and
                      select
                      local.get 4
                      local.get 0
                      local.get 8
                      call $fn_333
                      local.tee 7
                      i32.shr_u
                      i32.const 1
                      i32.and
                      i32.eqz
                      i32.or
                      local.tee 13
                      br_if 1 (;@8;)
                      local.get 10
                      i32.eqz
                      local.get 9
                      i32.load
                      i32.const -1073741825
                      i32.gt_s
                      i32.or
                      local.set 13
                    end
                    block  ;; label = @9
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 13
                        br_if 1 (;@9;)
                        local.get 3
                        i32.load offset=24
                        local.get 14
                        i32.const 3
                        i32.shl
                        i32.add
                        i32.load
                        i32.load offset=16
                        i64.load32_u offset=4
                        i64.const 32
                        i64.shl
                        local.tee 24
                        i64.const 17179869184
                        i64.ne
                        local.tee 13
                        br_if 1 (;@9;)
                        local.get 9
                        i32.load offset=4
                        local.set 1
                      end
                      global.get 1
                      i32.eqz
                      local.get 17
                      i32.eqz
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 1
                        call $fn_223
                        i32.const 0
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        i32.const -1
                        local.set 9
                        br 5 (;@5;)
                      end
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      local.get 11
                      i32.const 36
                      i32.add
                      local.tee 13
                      local.get 8
                      call $fn_178
                      local.tee 8
                      if  ;; label = @10
                        local.get 15
                        i32.const 1
                        i32.add
                        local.set 15
                        br 2 (;@8;)
                      end
                      local.get 7
                      i32.eqz
                      local.tee 8
                      if  ;; label = @10
                        local.get 12
                        i32.const 1
                        i32.add
                        local.set 12
                        br 2 (;@8;)
                      end
                      local.get 16
                      i32.const 1
                      i32.add
                      local.set 16
                    end
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 9
                    i32.const 8
                    i32.add
                    local.set 9
                    local.get 14
                    i32.const 1
                    i32.add
                    local.set 14
                    br 2 (;@6;)
                  end
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                i32.const 0
                local.set 14
                local.get 3
                i32.load16_u offset=4
                local.tee 8
                i32.const 1024
                i32.and
                i32.eqz
                local.set 6
              end
              block  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 6
                  br_if 1 (;@6;)
                  local.get 8
                  i32.const 2048
                  i32.and
                  local.tee 8
                  if  ;; label = @8
                    local.get 4
                    i32.const 1
                    i32.and
                    i32.eqz
                    local.tee 10
                    br_if 2 (;@6;)
                    local.get 15
                    local.get 3
                    i32.load offset=40
                    local.tee 10
                    i32.add
                    local.set 15
                    br 2 (;@6;)
                  end
                  local.get 3
                  i32.load16_u offset=6
                  local.tee 8
                  i32.const 5
                  i32.eq
                  local.tee 6
                  if  ;; label = @8
                    local.get 4
                    i32.const 1
                    i32.and
                    i32.eqz
                    local.tee 10
                    br_if 2 (;@6;)
                    local.get 15
                    local.get 3
                    i64.load offset=32
                    local.tee 24
                    i64.const -4294967296
                    i64.and
                    i64.const -30064771072
                    i64.eq
                    if (result i32)  ;; label = @9
                      local.get 24
                      i32.wrap_i64
                      i32.load offset=4
                      i32.const 2147483647
                      i32.and
                    else
                      i32.const 0
                    end
                    local.tee 10
                    i32.add
                    local.set 15
                    br 2 (;@6;)
                  end
                  local.get 0
                  i32.load offset=16
                  i32.load offset=68
                  local.get 8
                  i32.const 24
                  i32.mul
                  i32.add
                  i32.load offset=20
                  local.tee 8
                  i32.eqz
                  local.tee 6
                  br_if 1 (;@6;)
                  local.get 8
                  i32.load offset=4
                  local.tee 8
                  i32.eqz
                  local.tee 6
                  br_if 1 (;@6;)
                  i32.const -1
                  local.set 9
                  local.get 11
                  i32.const 40
                  i32.add
                  local.set 6
                  local.get 3
                  i64.extend_i32_u
                  i64.const -4294967296
                  i64.or
                  local.set 24
                  local.get 11
                  i32.const 44
                  i32.add
                  local.set 7
                end
                global.get 1
                i32.eqz
                local.get 17
                i32.const 1
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 7
                  local.get 6
                  local.get 24
                  local.get 8
                  call_indirect (type 36)
                  i32.const 1
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 8
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 8
                  br_if 2 (;@5;)
                  i32.const 0
                  local.set 6
                end
                loop  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 11
                    i32.load offset=40
                    local.get 6
                    i32.le_u
                    local.tee 8
                    br_if 2 (;@6;)
                    local.get 4
                    local.get 0
                    local.get 6
                    i32.const 3
                    i32.shl
                    local.tee 8
                    local.get 11
                    i32.load offset=44
                    i32.add
                    i32.load offset=4
                    local.tee 7
                    call $fn_333
                    i32.shr_u
                    i32.const 1
                    i32.and
                    local.set 13
                  end
                  block  ;; label = @8
                    local.get 13
                    global.get 1
                    i32.const 2
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      block  ;; label = @10
                        global.get 1
                        i32.const 1
                        local.get 13
                        local.get 10
                        i32.eqz
                        global.get 1
                        select
                        local.tee 13
                        select
                        i32.eqz
                        if  ;; label = @11
                          i32.const 0
                          local.set 7
                          br 1 (;@10;)
                        end
                        global.get 1
                        i32.eqz
                        local.get 17
                        i32.const 2
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 11
                          local.get 3
                          local.get 7
                          call $fn_75
                          i32.const 2
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                          local.set 7
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 7
                          i32.const 0
                          i32.lt_s
                          local.tee 13
                          br_if 3 (;@8;)
                        end
                        i32.const 0
                        local.get 18
                        local.get 7
                        global.get 1
                        select
                        local.tee 18
                        global.get 1
                        i32.const 2
                        i32.eq
                        i32.or
                        if (result i32)  ;; label = @11
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 11
                            i32.load
                            local.set 7
                          end
                          global.get 1
                          i32.eqz
                          local.get 17
                          i32.const 3
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 11
                            call $fn_79
                            i32.const 3
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                          end
                          local.get 7
                          local.get 7
                          i32.const 2
                          i32.shr_u
                          i32.const 1
                          i32.and
                          global.get 1
                          select
                        else
                          local.get 7
                        end
                        global.get 1
                        i32.eqz
                        local.get 18
                        i32.eqz
                        global.get 1
                        i32.const 2
                        i32.eq
                        i32.or
                        i32.and
                        select
                        local.set 7
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 11
                          i32.load offset=44
                          local.tee 13
                          local.get 8
                          i32.add
                          local.tee 8
                          local.get 7
                          i32.store
                        end
                      end
                      global.get 1
                      if (result i32)  ;; label = @10
                        local.get 14
                      else
                        local.get 14
                        local.get 7
                        local.get 21
                        i32.eqz
                        i32.or
                        i32.const 1
                        i32.and
                        local.tee 8
                        i32.add
                      end
                      local.set 14
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 6
                      i32.const 1
                      i32.add
                      local.set 6
                      br 2 (;@7;)
                    end
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 11
                  i32.load offset=44
                  local.set 2
                  local.get 11
                  i32.load offset=40
                  local.set 1
                end
                global.get 1
                i32.eqz
                local.get 17
                i32.const 4
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 2
                  local.get 1
                  call $fn_89
                  i32.const 4
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                br_if 1 (;@5;)
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 15
                local.get 12
                local.get 15
                i32.add
                local.tee 13
                i32.gt_u
                local.set 10
              end
              block  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  block  ;; label = @8
                    local.get 10
                    br_if 0 (;@8;)
                    local.get 13
                    local.get 16
                    i32.add
                    local.tee 12
                    local.get 13
                    i32.lt_u
                    local.tee 10
                    br_if 0 (;@8;)
                    local.get 12
                    local.get 14
                    i32.add
                    local.tee 20
                    local.get 12
                    i32.lt_u
                    local.tee 10
                    br_if 0 (;@8;)
                    local.get 20
                    i32.const 0
                    i32.ge_s
                    local.tee 10
                    br_if 2 (;@6;)
                  end
                end
                global.get 1
                i32.eqz
                local.get 17
                i32.const 5
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  call $fn_202
                  i32.const 5
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 11
                  i32.load offset=44
                  local.set 2
                  local.get 11
                  i32.load offset=40
                  local.set 1
                end
                global.get 1
                i32.eqz
                local.get 17
                i32.const 6
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 2
                  local.get 1
                  call $fn_89
                  i32.const 6
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  i32.const -1
                  local.set 9
                  br 2 (;@5;)
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                i32.const 1
                local.get 20
                local.get 20
                i32.const 1
                i32.le_u
                select
                i32.const 3
                i32.shl
                local.set 10
              end
              global.get 1
              i32.eqz
              local.get 17
              i32.const 7
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 10
                call $fn_40
                i32.const 7
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 19
              end
              local.get 10
              local.get 19
              i32.eqz
              global.get 1
              select
              local.tee 10
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 11
                  i32.load offset=44
                  local.set 2
                  local.get 11
                  i32.load offset=40
                  local.set 1
                end
                global.get 1
                i32.eqz
                local.get 17
                i32.const 8
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 2
                  local.get 1
                  call $fn_89
                  i32.const 8
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  i32.const -1
                  local.set 9
                  br 2 (;@5;)
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 3
                i32.load offset=20
                local.tee 23
                i32.const 48
                i32.add
                local.set 9
                i32.const 0
                local.set 12
                local.get 15
                local.set 8
                local.get 13
                local.set 10
                i32.const 1
                local.set 22
                i32.const 0
                local.set 14
                loop  ;; label = @7
                  local.get 23
                  i32.load offset=32
                  local.get 14
                  i32.gt_s
                  if  ;; label = @8
                    block  ;; label = @9
                      local.get 9
                      i32.load offset=4
                      local.tee 18
                      i32.eqz
                      br_if 0 (;@9;)
                      i32.const 0
                      local.get 21
                      local.get 9
                      i32.load
                      i32.const 268435456
                      i32.and
                      local.tee 7
                      select
                      local.get 4
                      local.get 0
                      local.get 18
                      call $fn_333
                      local.tee 16
                      i32.shr_u
                      i32.const 1
                      i32.and
                      i32.eqz
                      i32.or
                      br_if 0 (;@9;)
                      local.get 7
                      i32.const 28
                      i32.shr_u
                      local.set 5
                      block (result i32)  ;; label = @10
                        local.get 0
                        local.get 11
                        i32.const 36
                        i32.add
                        local.get 18
                        call $fn_178
                        if  ;; label = @11
                          local.get 12
                          i32.const 1
                          i32.add
                          local.set 7
                          i32.const 0
                          local.set 22
                          local.get 8
                          br 1 (;@10;)
                        end
                        local.get 16
                        i32.eqz
                        if  ;; label = @11
                          local.get 12
                          local.set 7
                          local.get 8
                          local.set 12
                          local.get 8
                          i32.const 1
                          i32.add
                          br 1 (;@10;)
                        end
                        local.get 12
                        local.set 7
                        local.get 10
                        local.tee 12
                        i32.const 1
                        i32.add
                        local.set 10
                        local.get 8
                      end
                      local.get 10
                      local.set 16
                      local.get 0
                      local.get 18
                      call $fn_33
                      local.set 10
                      local.get 19
                      local.get 12
                      i32.const 3
                      i32.shl
                      i32.add
                      local.tee 12
                      local.get 5
                      i32.store
                      local.get 12
                      local.get 10
                      i32.store offset=4
                      local.get 7
                      local.set 12
                      local.set 8
                      local.get 16
                      local.set 10
                    end
                    local.get 9
                    i32.const 8
                    i32.add
                    local.set 9
                    local.get 14
                    i32.const 1
                    i32.add
                    local.set 14
                    br 1 (;@7;)
                  end
                end
                local.get 3
                i32.load16_u offset=4
                local.tee 7
                i32.const 1024
                i32.and
                i32.eqz
                local.set 6
              end
              block  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 6
                  br_if 1 (;@6;)
                  local.get 7
                  i32.const 2048
                  i32.and
                  local.set 6
                end
                block (result i32)  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 6
                    if  ;; label = @9
                      local.get 4
                      i32.const 1
                      i32.and
                      i32.eqz
                      br_if 3 (;@6;)
                      local.get 3
                      i32.load offset=40
                      local.tee 3
                      i32.const 0
                      i32.gt_s
                      local.set 4
                      local.get 3
                      i32.const 0
                      local.get 4
                      select
                      br 2 (;@7;)
                    end
                    local.get 3
                    i32.load16_u offset=6
                    i32.const 5
                    i32.ne
                    local.set 6
                  end
                  local.get 6
                  global.get 1
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 9
                    i32.const 0
                    global.get 1
                    select
                    local.set 9
                    loop  ;; label = @9
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 11
                        i32.load offset=40
                        local.get 9
                        i32.gt_u
                        local.set 6
                        local.get 11
                        i32.load offset=44
                        local.set 3
                      end
                      local.get 6
                      global.get 1
                      i32.const 2
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          i32.const 0
                          local.get 21
                          local.get 9
                          i32.const 3
                          i32.shl
                          local.get 3
                          i32.add
                          local.tee 7
                          i32.load
                          local.tee 3
                          select
                          local.set 16
                          local.get 16
                          local.get 4
                          local.get 0
                          local.get 7
                          i32.load offset=4
                          local.tee 7
                          call $fn_333
                          i32.shr_u
                          i32.const 1
                          i32.and
                          i32.eqz
                          i32.or
                          i32.eqz
                          local.set 6
                        end
                        block  ;; label = @11
                          global.get 1
                          i32.const 1
                          local.get 6
                          select
                          i32.eqz
                          if  ;; label = @12
                            local.get 19
                            local.get 10
                            i32.const 3
                            i32.shl
                            local.tee 6
                            i32.add
                            local.tee 16
                            local.get 3
                            i32.store
                            local.get 16
                            local.get 7
                            i32.store offset=4
                            local.get 10
                            i32.const 1
                            i32.add
                            local.set 10
                            br 1 (;@11;)
                          end
                          global.get 1
                          i32.eqz
                          local.get 17
                          i32.const 9
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 7
                            call $fn_26
                            i32.const 9
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                          end
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 9
                          i32.const 1
                          i32.add
                          local.set 9
                          br 2 (;@9;)
                        end
                      end
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=16
                      local.tee 4
                      i32.const 16
                      i32.add
                      local.set 6
                      local.get 4
                      i32.load offset=4
                      local.set 4
                    end
                    global.get 1
                    i32.eqz
                    local.get 17
                    i32.const 10
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 6
                      local.get 3
                      local.get 4
                      call_indirect (type 0)
                      i32.const 10
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    br_if 2 (;@6;)
                  end
                  global.get 1
                  if (result i32)  ;; label = @8
                    local.get 6
                  else
                    local.get 4
                    i32.const 1
                    i32.and
                    i32.eqz
                    br_if 2 (;@6;)
                    i32.const 0
                    local.get 3
                    i64.load offset=32
                    local.tee 24
                    i64.const -4294967296
                    i64.and
                    i64.const -30064771072
                    i64.ne
                    local.tee 3
                    br_if 1 (;@7;)
                    drop
                    local.get 24
                    i32.wrap_i64
                    i32.load offset=4
                    local.tee 3
                    i32.const 2147483647
                    i32.and
                  end
                end
                local.set 6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  i32.const 0
                  local.set 9
                  loop  ;; label = @8
                    local.get 6
                    local.get 9
                    i32.eq
                    local.tee 3
                    br_if 2 (;@6;)
                    local.get 19
                    local.get 12
                    i32.const 3
                    i32.shl
                    i32.add
                    local.tee 3
                    i32.const 1
                    i32.store
                    local.get 3
                    local.get 9
                    i32.const -2147483648
                    i32.or
                    i32.store offset=4
                    local.get 9
                    i32.const 1
                    i32.add
                    local.set 9
                    local.get 12
                    i32.const 1
                    i32.add
                    local.set 12
                    br 0 (;@8;)
                  end
                  unreachable
                end
              end
              global.get 1
              if (result i32)  ;; label = @6
                local.get 3
              else
                local.get 12
                local.get 15
                i32.ne
                br_if 2 (;@4;)
                local.get 8
                local.get 13
                i32.ne
                br_if 3 (;@3;)
                local.get 10
                local.get 20
                i32.ne
                br_if 4 (;@2;)
                local.get 22
                local.get 15
                i32.eqz
                i32.or
                i32.eqz
              end
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                local.get 17
                i32.const 11
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 19
                  local.get 15
                  i32.const 8
                  i32.const 45
                  local.get 0
                  call $fn_218
                  i32.const 11
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 1
                local.get 19
                i32.store
                local.get 2
                local.get 20
                i32.store
                i32.const 0
                local.set 9
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 11
              i32.const 48
              i32.add
              global.set 0
              local.get 9
              return
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i32.const 5398
            i32.const 18527
            i32.const 8374
            i32.const 12579
            call $host_b
            unreachable
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i32.const 5353
          i32.const 18527
          i32.const 8375
          i32.const 12579
          call $host_b
          unreachable
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        i32.const 5470
        i32.const 18527
        i32.const 8376
        i32.const 12579
        call $host_b
        unreachable
      end
      unreachable
    end
    local.set 5
    global.get 2
    i32.load
    local.get 5
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 5
    local.get 0
    i32.store
    local.get 5
    local.get 1
    i32.store offset=4
    local.get 5
    local.get 2
    i32.store offset=8
    local.get 5
    local.get 3
    i32.store offset=12
    local.get 5
    local.get 4
    i32.store offset=16
    local.get 5
    local.get 6
    i32.store offset=20
    local.get 5
    local.get 7
    i32.store offset=24
    local.get 5
    local.get 10
    i32.store offset=28
    local.get 5
    local.get 9
    i32.store offset=32
    local.get 5
    local.get 8
    i32.store offset=36
    local.get 5
    local.get 11
    i32.store offset=40
    local.get 5
    local.get 12
    i32.store offset=44
    local.get 5
    local.get 13
    i32.store offset=48
    local.get 5
    local.get 14
    i32.store offset=52
    local.get 5
    local.get 15
    i32.store offset=56
    local.get 5
    local.get 16
    i32.store offset=60
    local.get 5
    local.get 24
    i64.store offset=64 align=4
    local.get 5
    local.get 18
    i32.store offset=72
    local.get 5
    local.get 19
    i32.store offset=76
    local.get 5
    local.get 20
    i32.store offset=80
    local.get 5
    local.get 21
    i32.store offset=84
    local.get 5
    local.get 22
    i32.store offset=88
    global.get 2
    global.get 2
    i32.load
    i32.const 92
    i32.add
    i32.store
    i32.const 0)
  ;; Function 121
  ;; Direct callers in the API: QTS_DefineProp
  (func $fn_121 (type 34) (param i32 i64 i32 i64 i64 i64 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 96
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 8
      i32.load
      local.set 0
      local.get 8
      i32.load offset=12
      local.set 2
      local.get 8
      i64.load offset=16 align=4
      local.set 3
      local.get 8
      i64.load offset=24 align=4
      local.set 4
      local.get 8
      i64.load offset=32 align=4
      local.set 5
      local.get 8
      i32.load offset=40
      local.set 6
      local.get 8
      i32.load offset=44
      local.set 7
      local.get 8
      i32.load offset=48
      local.set 10
      local.get 8
      i32.load offset=52
      local.set 11
      local.get 8
      i32.load offset=56
      local.set 12
      local.get 8
      i32.load offset=60
      local.set 13
      local.get 8
      i32.load offset=64
      local.set 14
      local.get 8
      i32.load offset=68
      local.set 15
      local.get 8
      i32.load offset=72
      local.set 16
      local.get 8
      i32.load offset=76
      local.set 17
      local.get 8
      i32.load offset=80
      local.set 18
      local.get 8
      i32.load offset=84
      local.set 19
      local.get 8
      i32.load offset=88
      local.set 20
      local.get 8
      i32.load offset=92
      local.set 21
      local.get 8
      i64.load offset=4 align=4
      local.set 1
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
        local.set 9
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 13
        global.set 0
        local.get 1
        i64.const -4294967297
        i64.le_u
        local.set 7
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 7
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            local.get 9
            i32.eqz
            i32.or
            if  ;; label = @5
              local.get 0
              call $fn_38
              i32.const 0
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 6
            i32.const 8
            i32.shr_u
            local.tee 19
            local.get 6
            i32.const -1
            i32.xor
            i32.and
            i32.const -1
            i32.xor
            i32.const 7
            i32.and
            local.tee 20
            i32.const 7
            i32.eq
            local.tee 7
            local.get 6
            i32.const 6144
            i32.and
            local.tee 17
            i32.eqz
            local.tee 10
            i32.and
            local.set 21
            local.get 6
            i32.const 8192
            i32.and
            local.set 15
            local.get 2
            i32.const 2147483647
            i32.and
            local.set 16
            local.get 1
            i32.wrap_i64
            local.set 11
          end
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  loop  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 11
                      i32.load offset=20
                      local.tee 7
                      i32.const 48
                      i32.add
                      local.set 12
                      local.get 7
                      i32.load offset=24
                      local.get 2
                      i32.and
                      i32.const -1
                      i32.xor
                      i32.const 2
                      i32.shl
                      local.tee 10
                      local.get 7
                      i32.add
                      i32.load
                      local.set 7
                    end
                    block  ;; label = @9
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        loop  ;; label = @11
                          local.get 7
                          i32.eqz
                          local.tee 10
                          br_if 2 (;@9;)
                          local.get 7
                          i32.const 1
                          i32.sub
                          i32.const 3
                          i32.shl
                          local.tee 14
                          local.get 12
                          i32.add
                          local.tee 7
                          i32.load offset=4
                          local.get 2
                          i32.ne
                          if  ;; label = @12
                            local.get 7
                            i32.load
                            i32.const 67108863
                            i32.and
                            local.set 7
                            br 1 (;@11;)
                          end
                        end
                        local.get 14
                        local.get 11
                        i32.load offset=24
                        i32.add
                        local.set 12
                        local.get 13
                        local.get 7
                        i32.store offset=12
                        local.get 15
                        i32.eqz
                        local.tee 18
                        local.get 7
                        i32.load
                        local.tee 14
                        i32.const 536870912
                        i32.and
                        i32.eqz
                        i32.or
                        i32.eqz
                        local.set 10
                      end
                      local.get 10
                      global.get 1
                      i32.const 2
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 3
                          i64.const -38654705664
                          i64.ge_u
                          if  ;; label = @12
                            local.get 3
                            i32.wrap_i64
                            local.tee 7
                            i32.load
                            i32.const 1
                            i32.add
                            local.set 10
                            local.get 7
                            local.get 10
                            i32.store
                          end
                          local.get 13
                          i32.const 8
                          i32.add
                          local.set 7
                        end
                        global.get 1
                        i32.eqz
                        local.get 9
                        i32.const 1
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 7
                          local.get 3
                          i32.const 0
                          call $fn_332
                          i32.const 1
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                          local.set 7
                        end
                        global.get 1
                        if (result i32)  ;; label = @11
                          local.get 14
                        else
                          local.get 7
                          br_if 8 (;@3;)
                          block (result i64)  ;; label = @12
                            local.get 13
                            i32.load offset=8
                            local.tee 7
                            i32.const 0
                            i32.ge_s
                            if  ;; label = @13
                              local.get 7
                              i64.extend_i32_u
                              br 1 (;@12;)
                            end
                            i64.const -42949672960
                            local.get 7
                            f64.convert_i32_u
                            i64.reinterpret_f64
                            local.tee 3
                            i64.const 9221120279990763520
                            i64.sub
                            local.get 3
                            i64.const 9218868437227405312
                            i64.gt_u
                            select
                          end
                          local.set 3
                          local.get 11
                          i32.load offset=20
                          local.tee 7
                          i32.const 48
                          i32.add
                          local.set 12
                          local.get 7
                          i32.load offset=24
                          local.get 2
                          i32.and
                          i32.const -1
                          i32.xor
                          i32.const 2
                          i32.shl
                          local.get 7
                          i32.add
                          i32.load
                          local.set 7
                          block  ;; label = @12
                            loop  ;; label = @13
                              local.get 7
                              if  ;; label = @14
                                local.get 7
                                i32.const 1
                                i32.sub
                                i32.const 3
                                i32.shl
                                local.tee 14
                                local.get 12
                                i32.add
                                local.tee 7
                                i32.load offset=4
                                local.get 2
                                i32.eq
                                br_if 2 (;@12;)
                                local.get 7
                                i32.load
                                i32.const 67108863
                                i32.and
                                local.set 7
                                br 1 (;@13;)
                              end
                            end
                            i32.const 19912
                            i32.const 18527
                            i32.const 9958
                            i32.const 3639
                            call $host_b
                            unreachable
                          end
                          local.get 14
                          local.get 11
                          i32.load offset=24
                          local.tee 10
                          i32.add
                          local.set 12
                          local.get 13
                          local.get 7
                          i32.store offset=12
                          local.get 7
                          i32.load
                        end
                        local.set 14
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 14
                        i32.const 26
                        i32.shr_u
                        local.tee 18
                        local.get 6
                        call $fn_415
                        i32.eqz
                        br_if 6 (;@4;)
                        local.get 18
                        i32.const 48
                        i32.and
                        local.tee 18
                        i32.const 48
                        i32.eq
                        local.set 10
                      end
                      local.get 10
                      global.get 1
                      i32.const 2
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        global.get 1
                        i32.eqz
                        local.get 9
                        i32.const 2
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 11
                          local.get 2
                          local.get 12
                          local.get 7
                          call $fn_251
                          i32.const 2
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                          local.set 7
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 7
                          i32.eqz
                          local.tee 7
                          br_if 3 (;@8;)
                          br 8 (;@3;)
                        end
                      end
                      block  ;; label = @10
                        global.get 1
                        i32.const 1
                        local.get 7
                        local.get 6
                        i32.const 14848
                        i32.and
                        i32.eqz
                        global.get 1
                        select
                        local.tee 7
                        select
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 17
                        global.get 1
                        i32.const 2
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 4
                            i32.wrap_i64
                            local.tee 16
                            i32.const 0
                            local.get 0
                            local.get 4
                            call $fn_49
                            select
                            local.set 2
                            local.get 5
                            i32.wrap_i64
                            local.tee 17
                            i32.const 0
                            local.get 0
                            local.get 5
                            call $fn_49
                            select
                            local.set 15
                            local.get 14
                            i32.const -1073741824
                            i32.and
                            i32.const 1073741824
                            i32.ne
                            local.set 7
                          end
                          block  ;; label = @12
                            local.get 7
                            global.get 1
                            i32.const 2
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 13
                                i32.const 12
                                i32.add
                                local.set 10
                                i32.const -1
                                local.set 7
                              end
                              global.get 1
                              i32.eqz
                              local.get 9
                              i32.const 3
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 0
                                local.get 11
                                local.get 10
                                call $fn_217
                                i32.const 3
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                                local.set 10
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 10
                                br_if 12 (;@2;)
                                local.get 13
                                i32.load offset=12
                                local.tee 14
                                i32.load
                                i32.const -1073741825
                                i32.le_s
                                local.set 10
                              end
                              block  ;; label = @14
                                local.get 10
                                global.get 1
                                i32.const 2
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  global.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 11
                                    i32.load16_u offset=6
                                    i32.const 49
                                    i32.eq
                                    local.set 10
                                  end
                                  local.get 10
                                  global.get 1
                                  i32.const 2
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    global.get 1
                                    i32.eqz
                                    local.get 9
                                    i32.const 4
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      local.get 0
                                      local.get 11
                                      local.get 14
                                      local.get 12
                                      call $fn_723
                                      i32.const 4
                                      global.get 1
                                      i32.const 1
                                      i32.eq
                                      br_if 16 (;@1;)
                                      drop
                                      local.set 10
                                    end
                                    global.get 1
                                    i32.const 1
                                    local.get 10
                                    select
                                    i32.eqz
                                    br_if 14 (;@2;)
                                  end
                                  global.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 0
                                    i32.load offset=16
                                    local.set 10
                                    local.get 12
                                    i32.load
                                    local.set 7
                                  end
                                  global.get 1
                                  i32.eqz
                                  local.get 9
                                  i32.const 5
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    local.get 10
                                    local.get 7
                                    call $fn_142
                                    i32.const 5
                                    global.get 1
                                    i32.const 1
                                    i32.eq
                                    br_if 15 (;@1;)
                                    drop
                                  end
                                  global.get 1
                                  i32.eqz
                                  br_if 1 (;@14;)
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 12
                                  i64.load
                                  local.set 1
                                end
                                global.get 1
                                i32.eqz
                                local.get 9
                                i32.const 6
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 1
                                  call $fn_20
                                  i32.const 6
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                end
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 13
                                i32.load offset=12
                                local.tee 7
                                i32.load
                                i32.const 402653183
                                i32.and
                                i32.const 1073741824
                                i32.or
                                local.set 10
                                local.get 7
                                local.get 10
                                i32.store
                                local.get 12
                                i64.const 0
                                i64.store
                                br 2 (;@12;)
                              end
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 14
                              i32.const 67108864
                              i32.and
                              local.tee 7
                              br_if 1 (;@12;)
                              local.get 6
                              i32.const 2048
                              i32.and
                              if  ;; label = @14
                                local.get 12
                                i32.load
                                local.get 2
                                i32.ne
                                local.tee 7
                                br_if 10 (;@4;)
                              end
                              local.get 6
                              i32.const 4096
                              i32.and
                              i32.eqz
                              local.tee 7
                              br_if 1 (;@12;)
                              local.get 15
                              local.get 12
                              i32.load offset=4
                              i32.ne
                              local.tee 7
                              br_if 9 (;@4;)
                            end
                          end
                          local.get 7
                          local.get 6
                          i32.const 2048
                          i32.and
                          global.get 1
                          select
                          local.tee 7
                          global.get 1
                          i32.const 2
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 12
                              i32.load
                              local.set 7
                            end
                            local.get 7
                            global.get 1
                            i32.const 2
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 1
                              local.get 7
                              i64.extend_i32_u
                              i64.const -4294967296
                              i64.or
                              global.get 1
                              select
                              local.set 1
                              global.get 1
                              i32.eqz
                              local.get 9
                              i32.const 7
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 0
                                local.get 1
                                call $fn_20
                                i32.const 7
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                              end
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 2
                              i32.eqz
                              local.tee 10
                              local.get 4
                              i64.const -38654705664
                              i64.lt_u
                              i32.or
                              i32.eqz
                              local.tee 7
                              if  ;; label = @14
                                local.get 16
                                local.get 16
                                i32.load
                                i32.const 1
                                i32.add
                                local.tee 7
                                i32.store
                              end
                              local.get 12
                              local.get 2
                              i32.store
                            end
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 6
                            i32.const 4096
                            i32.and
                            i32.eqz
                            local.tee 2
                            br_if 2 (;@10;)
                            local.get 12
                            i32.load offset=4
                            local.set 2
                          end
                          local.get 2
                          global.get 1
                          i32.const 2
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 1
                            local.get 2
                            i64.extend_i32_u
                            i64.const -4294967296
                            i64.or
                            global.get 1
                            select
                            local.set 1
                            global.get 1
                            i32.eqz
                            local.get 9
                            i32.const 8
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              local.get 1
                              call $fn_20
                              i32.const 8
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                            end
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 15
                            i32.eqz
                            local.tee 7
                            local.get 5
                            i64.const -38654705664
                            i64.lt_u
                            i32.or
                            i32.eqz
                            local.tee 2
                            if  ;; label = @13
                              local.get 17
                              local.get 17
                              i32.load
                              i32.const 1
                              i32.add
                              local.tee 2
                              i32.store
                            end
                            local.get 12
                            local.get 15
                            i32.store offset=4
                            br 2 (;@10;)
                          end
                        end
                        local.get 7
                        local.get 18
                        i32.const 32
                        i32.eq
                        global.get 1
                        select
                        local.set 7
                        block  ;; label = @11
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 7
                            br_if 1 (;@11;)
                            local.get 18
                            i32.const 16
                            i32.eq
                            local.set 7
                          end
                          block  ;; label = @12
                            local.get 7
                            global.get 1
                            i32.const 2
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                i32.const 0
                                local.set 14
                                local.get 11
                                i32.load16_u offset=6
                                i32.const 49
                                i32.eq
                                local.set 7
                              end
                              local.get 7
                              global.get 1
                              i32.const 2
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 11
                                  i64.load offset=32
                                  local.set 1
                                end
                                global.get 1
                                i32.eqz
                                local.get 9
                                i32.const 9
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 1
                                  local.get 2
                                  i32.const 0
                                  call $fn_722
                                  i32.const 9
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                  local.set 14
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 14
                                  i32.eqz
                                  local.tee 2
                                  br_if 12 (;@3;)
                                end
                              end
                              local.get 2
                              local.get 13
                              i32.const 12
                              i32.add
                              global.get 1
                              select
                              local.set 2
                              global.get 1
                              i32.eqz
                              local.get 9
                              i32.const 10
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 0
                                local.get 11
                                local.get 2
                                call $fn_217
                                i32.const 10
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                                local.set 2
                              end
                              local.get 2
                              global.get 1
                              i32.const 2
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  i32.const -1
                                  local.set 7
                                  local.get 14
                                  i32.eqz
                                  local.tee 2
                                  br_if 13 (;@2;)
                                  local.get 0
                                  i32.load offset=16
                                  local.set 0
                                end
                                global.get 1
                                i32.eqz
                                local.get 9
                                i32.const 11
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 14
                                  call $fn_142
                                  i32.const 11
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                end
                                global.get 1
                                i32.eqz
                                br_if 12 (;@2;)
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 12
                                i32.load
                                local.set 2
                              end
                              local.get 2
                              global.get 1
                              i32.const 2
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 1
                                local.get 2
                                i64.extend_i32_u
                                i64.const -4294967296
                                i64.or
                                global.get 1
                                select
                                local.set 1
                                global.get 1
                                i32.eqz
                                local.get 9
                                i32.const 12
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 1
                                  call $fn_20
                                  i32.const 12
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                end
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 12
                                i32.load offset=4
                                local.set 2
                              end
                              local.get 2
                              global.get 1
                              i32.const 2
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 1
                                local.get 2
                                i64.extend_i32_u
                                i64.const -4294967296
                                i64.or
                                global.get 1
                                select
                                local.set 1
                                global.get 1
                                i32.eqz
                                local.get 9
                                i32.const 13
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 1
                                  call $fn_20
                                  i32.const 13
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                end
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 13
                                i32.load offset=12
                                local.tee 2
                                i32.load
                                i32.const 939524095
                                i32.and
                                local.set 7
                                local.get 14
                                i32.eqz
                                local.tee 10
                                br_if 2 (;@12;)
                                local.get 2
                                local.get 7
                                i32.const -2013265920
                                i32.or
                                local.tee 7
                                i32.store
                                local.get 12
                                local.get 14
                                i32.store
                                br 3 (;@11;)
                              end
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 15
                              i32.eqz
                              local.tee 7
                              local.get 14
                              i32.const 201326592
                              i32.and
                              i32.or
                              local.tee 2
                              br_if 2 (;@11;)
                              local.get 12
                              i64.load
                              local.set 1
                            end
                            global.get 1
                            i32.eqz
                            local.get 9
                            i32.const 14
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              local.get 3
                              local.get 1
                              call $fn_70
                              i32.const 14
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                              local.set 2
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 2
                              i32.eqz
                              br_if 9 (;@4;)
                              br 8 (;@5;)
                            end
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 2
                            local.get 7
                            i32.store
                            local.get 12
                            i64.const 12884901888
                            i64.store
                          end
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 13
                          i32.load offset=12
                          i32.load
                          local.tee 2
                          i32.const -1073741825
                          i32.le_s
                          local.set 7
                        end
                        local.get 7
                        global.get 1
                        i32.const 2
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 2
                          local.get 15
                          i32.eqz
                          global.get 1
                          select
                          local.set 2
                          block  ;; label = @12
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 2
                              br_if 1 (;@12;)
                              local.get 11
                              i32.load16_u offset=6
                              i32.const 11
                              i32.eq
                              local.set 7
                              local.get 12
                              i32.load
                              i32.load offset=16
                              local.set 2
                            end
                            local.get 7
                            global.get 1
                            i32.const 2
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 2
                                i64.load
                                local.set 1
                              end
                              global.get 1
                              i32.eqz
                              local.get 9
                              i32.const 15
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 0
                                local.get 3
                                local.get 1
                                call $fn_70
                                i32.const 15
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                                local.set 2
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 2
                                i32.eqz
                                local.tee 2
                                br_if 10 (;@4;)
                                br 2 (;@12;)
                              end
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 3
                              i64.const -38654705664
                              i64.ge_u
                              local.tee 7
                              if  ;; label = @14
                                local.get 3
                                i32.wrap_i64
                                local.tee 7
                                i32.load
                                i32.const 1
                                i32.add
                                local.set 10
                                local.get 7
                                local.get 10
                                i32.store
                              end
                            end
                            global.get 1
                            i32.eqz
                            local.get 9
                            i32.const 16
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              local.get 2
                              local.get 3
                              call $fn_34
                              i32.const 16
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                            end
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 6
                            i32.const 514
                            i32.and
                            i32.const 512
                            i32.ne
                            local.tee 2
                            br_if 2 (;@10;)
                            local.get 11
                            i32.load16_u offset=6
                            i32.const 11
                            i32.eq
                            local.set 2
                          end
                          local.get 2
                          global.get 1
                          i32.const 2
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            global.get 1
                            i32.eqz
                            local.get 9
                            i32.const 17
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              local.get 6
                              i32.const 14540
                              call $fn_136
                              i32.const 17
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                              local.set 7
                            end
                            global.get 1
                            i32.eqz
                            br_if 10 (;@2;)
                          end
                          local.get 2
                          local.get 13
                          i32.const 12
                          i32.add
                          global.get 1
                          select
                          local.set 2
                          global.get 1
                          i32.eqz
                          local.get 9
                          i32.const 18
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 11
                            local.get 2
                            call $fn_217
                            i32.const 18
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                            local.set 2
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 2
                            br_if 9 (;@3;)
                            local.get 12
                            i32.load
                            local.set 7
                            local.get 11
                            i32.load16_u offset=6
                            i32.const 49
                            i32.eq
                            if  ;; label = @13
                              local.get 7
                              i32.const 1
                              i32.store8 offset=7
                              local.get 13
                              i32.load offset=12
                              local.tee 2
                              i32.load
                              i32.const -134217729
                              i32.and
                              local.set 7
                              local.get 2
                              local.get 7
                              i32.store
                              br 3 (;@10;)
                            end
                            local.get 7
                            i32.load offset=16
                            i64.load
                            local.tee 1
                            i64.const -38654705664
                            i64.ge_u
                            if  ;; label = @13
                              local.get 1
                              i32.wrap_i64
                              local.tee 2
                              i32.load
                              i32.const 1
                              i32.add
                              local.set 7
                              local.get 2
                              local.get 7
                              i32.store
                              local.get 12
                              i32.load
                              local.set 7
                            end
                            local.get 0
                            i32.load offset=16
                            local.set 2
                          end
                          global.get 1
                          i32.eqz
                          local.get 9
                          i32.const 19
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 2
                            local.get 7
                            call $fn_142
                            i32.const 19
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 12
                            local.get 1
                            i64.store
                            local.get 13
                            i32.load offset=12
                            local.tee 2
                            i32.load
                            i32.const 939524095
                            i32.and
                            local.set 7
                            local.get 2
                            local.get 7
                            i32.store
                            br 2 (;@10;)
                          end
                        end
                        local.get 2
                        local.get 2
                        i32.const 536870912
                        i32.and
                        global.get 1
                        select
                        local.tee 2
                        global.get 1
                        i32.const 2
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 7
                          i32.const 1
                          global.get 1
                          select
                          local.set 7
                          local.get 15
                          global.get 1
                          i32.const 2
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 3
                              i64.const -38654705664
                              i64.ge_u
                              local.tee 2
                              if  ;; label = @14
                                local.get 3
                                i32.wrap_i64
                                local.tee 2
                                i32.load
                                i32.const 1
                                i32.add
                                local.set 7
                                local.get 2
                                local.get 7
                                i32.store
                              end
                            end
                            global.get 1
                            i32.eqz
                            local.get 9
                            i32.const 20
                            i32.eq
                            i32.or
                            if (result i32)  ;; label = @13
                              local.get 0
                              local.get 11
                              local.get 3
                              local.get 6
                              call $fn_726
                              i32.const 20
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                            else
                              local.get 7
                            end
                            local.set 7
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 6
                            i32.const 514
                            i32.and
                            i32.const 512
                            i32.ne
                            br_if 10 (;@2;)
                            local.get 13
                            local.get 11
                            i32.load offset=20
                            local.tee 2
                            i32.const 48
                            i32.add
                            i32.store offset=12
                            local.get 13
                            i32.const 12
                            i32.add
                            local.set 6
                            local.get 2
                            i32.load offset=48
                            i32.const 26
                            i32.shr_u
                            i32.const 61
                            i32.and
                            local.set 2
                          end
                          global.get 1
                          i32.eqz
                          local.get 9
                          i32.const 21
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 11
                            local.get 6
                            local.get 2
                            call $fn_414
                            i32.const 21
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                            local.set 0
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 0
                            br_if 9 (;@3;)
                            br 10 (;@2;)
                          end
                        end
                        local.get 15
                        global.get 1
                        i32.const 2
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 12
                            i64.load
                            local.set 1
                          end
                          global.get 1
                          i32.eqz
                          local.get 9
                          i32.const 22
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 1
                            call $fn_20
                            i32.const 22
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 3
                            i64.const -38654705664
                            i64.ge_u
                            local.tee 2
                            if  ;; label = @13
                              local.get 3
                              i32.wrap_i64
                              local.tee 2
                              i32.load
                              i32.const 1
                              i32.add
                              local.set 7
                              local.get 2
                              local.get 7
                              i32.store
                            end
                            local.get 12
                            local.get 3
                            i64.store
                          end
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 6
                          i32.const 512
                          i32.and
                          i32.eqz
                          local.tee 2
                          br_if 1 (;@10;)
                          local.get 13
                          i32.const 12
                          i32.add
                          local.set 10
                          local.get 13
                          i32.load offset=12
                          i32.load
                          i32.const 26
                          i32.shr_u
                          i32.const 61
                          i32.and
                          local.tee 7
                          local.get 6
                          i32.const 2
                          i32.and
                          i32.or
                          local.set 2
                        end
                        global.get 1
                        i32.eqz
                        local.get 9
                        i32.const 23
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 11
                          local.get 10
                          local.get 2
                          call $fn_414
                          i32.const 23
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                          local.set 2
                        end
                        global.get 1
                        i32.const 1
                        local.get 2
                        select
                        i32.eqz
                        br_if 7 (;@3;)
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 0
                        local.set 2
                        local.get 13
                        i32.const 12
                        i32.add
                        local.set 7
                        local.get 19
                        local.get 6
                        local.get 13
                        i32.load offset=12
                        i32.load
                        i32.const 26
                        i32.shr_u
                        local.tee 0
                        i32.xor
                        i32.and
                        i32.const 5
                        i32.and
                        local.set 6
                        local.get 0
                        local.get 6
                        i32.xor
                        local.set 0
                      end
                      global.get 1
                      i32.eqz
                      local.get 9
                      i32.const 24
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 2
                        local.get 11
                        local.get 7
                        local.get 0
                        call $fn_414
                        i32.const 24
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 0
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        i32.const -1
                        i32.const 1
                        local.get 0
                        select
                        local.set 7
                        br 8 (;@2;)
                      end
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 13
                      i32.const 0
                      i32.store offset=12
                      local.get 11
                      i32.load8_u offset=5
                      i32.const 8
                      i32.and
                      i32.eqz
                      local.tee 7
                      br_if 3 (;@6;)
                      local.get 11
                      i32.load16_u offset=6
                      local.tee 7
                      i32.const 2
                      i32.ne
                      local.tee 10
                      br_if 2 (;@7;)
                      local.get 2
                      i32.const 0
                      i32.ge_s
                      local.tee 7
                      br_if 3 (;@6;)
                      local.get 16
                      local.get 11
                      i32.load offset=40
                      i32.ge_u
                      local.tee 7
                      br_if 3 (;@6;)
                      local.get 21
                      i32.eqz
                      local.set 7
                    end
                    local.get 7
                    global.get 1
                    i32.const 2
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      global.get 1
                      i32.eqz
                      local.get 9
                      i32.const 25
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 11
                        call $fn_413
                        i32.const 25
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 7
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 7
                        i32.eqz
                        local.tee 7
                        br_if 2 (;@8;)
                        br 7 (;@3;)
                      end
                    end
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    i32.const 1
                    local.set 7
                    local.get 15
                    i32.eqz
                    br_if 6 (;@2;)
                    local.get 11
                    i32.load offset=36
                    local.get 16
                    i32.const 3
                    i32.shl
                    i32.add
                    local.set 2
                    local.get 3
                    i64.const -38654705664
                    i64.ge_u
                    local.tee 6
                    if  ;; label = @9
                      local.get 3
                      i32.wrap_i64
                      local.tee 6
                      i32.load
                      i32.const 1
                      i32.add
                      local.set 10
                      local.get 6
                      local.get 10
                      i32.store
                    end
                  end
                  global.get 1
                  i32.eqz
                  local.get 9
                  i32.const 26
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 2
                    local.get 3
                    call $fn_34
                    i32.const 26
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  br_if 5 (;@2;)
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 7
                  i32.const 21
                  i32.sub
                  i32.const 65535
                  i32.and
                  i32.const 11
                  i32.gt_u
                  local.tee 7
                  br_if 1 (;@6;)
                  local.get 2
                  i32.const 0
                  i32.ge_s
                  local.set 7
                end
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 7
                    global.get 1
                    i32.const 2
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      global.get 1
                      i32.eqz
                      local.get 9
                      i32.const 27
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 2
                        call $fn_721
                        i32.const 27
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 1
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 1
                        i64.const -4294967296
                        i64.and
                        local.tee 22
                        i64.const 12884901888
                        i64.eq
                        local.tee 7
                        br_if 4 (;@6;)
                        local.get 22
                        i64.const 25769803776
                        i64.eq
                        local.tee 2
                        br_if 7 (;@3;)
                        i32.const -1
                        local.set 7
                      end
                      global.get 1
                      i32.eqz
                      local.get 9
                      i32.const 28
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 1
                        call $fn_720
                        i32.const 28
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 2
                      end
                      global.get 1
                      i32.const 2
                      i32.eq
                      local.get 10
                      local.get 2
                      i32.const 0
                      i32.lt_s
                      global.get 1
                      select
                      i32.or
                      if  ;; label = @10
                        global.get 1
                        i32.eqz
                        local.get 9
                        i32.const 29
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 1
                          call $fn_20
                          i32.const 29
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                        end
                        global.get 1
                        i32.eqz
                        br_if 8 (;@2;)
                      end
                      local.get 2
                      local.get 2
                      i32.eqz
                      global.get 1
                      select
                      local.tee 2
                      global.get 1
                      i32.const 2
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        global.get 1
                        i32.eqz
                        local.get 9
                        i32.const 30
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 1
                          call $fn_20
                          i32.const 30
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                        end
                        global.get 1
                        i32.eqz
                        local.get 9
                        i32.const 31
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 6
                          i32.const 3942
                          call $fn_136
                          i32.const 31
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                          local.set 7
                        end
                        global.get 1
                        i32.eqz
                        br_if 8 (;@2;)
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 1
                        i64.const 32
                        i64.shr_u
                        local.tee 3
                        i32.wrap_i64
                        local.tee 2
                        i32.const 8
                        i32.sub
                        i32.const -17
                        i32.lt_u
                        local.set 7
                        block (result i32)  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  i32.const 8
                                  local.get 2
                                  local.get 7
                                  select
                                  local.tee 2
                                  i32.const 7
                                  i32.sub
                                  br_table 2 (;@13;) 1 (;@14;) 0 (;@15;)
                                end
                                local.get 2
                                i32.const -9
                                i32.eq
                                br_if 2 (;@12;)
                                i32.const 0
                                local.get 2
                                br_if 3 (;@11;)
                                drop
                                local.get 1
                                i64.const 2147483648
                                i64.and
                                i64.const 31
                                i64.shr_u
                                local.tee 3
                                i32.wrap_i64
                                br 3 (;@11;)
                              end
                              local.get 1
                              i64.const 9221120279990763520
                              i64.add
                              i64.const 63
                              i64.shr_u
                              local.tee 3
                              i32.wrap_i64
                              br 2 (;@11;)
                            end
                            local.get 1
                            i64.const 2147483648
                            i64.and
                            i64.const 31
                            i64.shr_u
                            local.tee 3
                            i32.wrap_i64
                            br 1 (;@11;)
                          end
                          local.get 1
                          i32.wrap_i64
                          local.tee 2
                          i32.const 4
                          i32.add
                          local.get 2
                          i32.load offset=4
                          i32.const 2
                          i32.shl
                          i32.add
                          i32.load
                          local.tee 2
                          i32.const 31
                          i32.shr_u
                        end
                        local.set 7
                      end
                      global.get 1
                      i32.eqz
                      local.get 9
                      i32.const 32
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 1
                        call $fn_20
                        i32.const 32
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 7
                        i32.eqz
                        local.tee 2
                        br_if 2 (;@8;)
                      end
                      global.get 1
                      i32.eqz
                      local.get 9
                      i32.const 33
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 6
                        i32.const 3975
                        call $fn_136
                        i32.const 33
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 7
                      end
                      global.get 1
                      i32.eqz
                      br_if 7 (;@2;)
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 16
                      local.get 11
                      i32.load offset=40
                      i32.lt_u
                      local.tee 2
                      br_if 2 (;@7;)
                    end
                  end
                  global.get 1
                  i32.eqz
                  local.get 9
                  i32.const 34
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 6
                    i32.const 4005
                    call $fn_136
                    i32.const 34
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 7
                  end
                  global.get 1
                  i32.eqz
                  br_if 5 (;@2;)
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 17
                  i32.eqz
                  local.tee 7
                  local.get 20
                  i32.const 7
                  i32.eq
                  i32.and
                  i32.eqz
                  local.set 2
                end
                local.get 2
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  local.get 9
                  i32.const 35
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 6
                    i32.const 7965
                    call $fn_136
                    i32.const 35
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 7
                  end
                  global.get 1
                  i32.eqz
                  br_if 5 (;@2;)
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 15
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 3
                  i64.const -38654705664
                  i64.ge_u
                  local.tee 2
                  if  ;; label = @8
                    local.get 3
                    i32.wrap_i64
                    local.tee 2
                    i32.load
                    i32.const 1
                    i32.add
                    local.set 7
                    local.get 2
                    local.get 7
                    i32.store
                  end
                  local.get 16
                  i64.extend_i32_u
                  local.set 4
                end
                global.get 1
                i32.eqz
                local.get 9
                i32.const 36
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  local.get 4
                  local.get 3
                  local.get 6
                  call $fn_249
                  i32.const 36
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 7
                end
                global.get 1
                i32.eqz
                br_if 4 (;@2;)
              end
              global.get 1
              i32.eqz
              local.get 9
              i32.const 37
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 11
                local.get 2
                local.get 3
                local.get 4
                local.get 5
                local.get 6
                call $fn_725
                i32.const 37
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 7
              end
              global.get 1
              i32.eqz
              br_if 3 (;@2;)
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              i32.const 1
              local.set 7
              br 3 (;@2;)
            end
          end
          global.get 1
          i32.eqz
          local.get 9
          i32.const 38
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 6
            i32.const 15666
            call $fn_136
            i32.const 38
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 7
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 7
        i32.const -1
        global.get 1
        select
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 13
        i32.const 16
        i32.add
        global.set 0
        local.get 7
        return
      end
      unreachable
    end
    local.set 8
    global.get 2
    i32.load
    local.get 8
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 8
    local.get 0
    i32.store
    local.get 8
    local.get 1
    i64.store offset=4 align=4
    local.get 8
    local.get 2
    i32.store offset=12
    local.get 8
    local.get 3
    i64.store offset=16 align=4
    local.get 8
    local.get 4
    i64.store offset=24 align=4
    local.get 8
    local.get 5
    i64.store offset=32 align=4
    local.get 8
    local.get 6
    i32.store offset=40
    local.get 8
    local.get 7
    i32.store offset=44
    local.get 8
    local.get 10
    i32.store offset=48
    local.get 8
    local.get 11
    i32.store offset=52
    local.get 8
    local.get 12
    i32.store offset=56
    local.get 8
    local.get 13
    i32.store offset=60
    local.get 8
    local.get 14
    i32.store offset=64
    local.get 8
    local.get 15
    i32.store offset=68
    local.get 8
    local.get 16
    i32.store offset=72
    local.get 8
    local.get 17
    i32.store offset=76
    local.get 8
    local.get 18
    i32.store offset=80
    local.get 8
    local.get 19
    i32.store offset=84
    local.get 8
    local.get 20
    i32.store offset=88
    local.get 8
    local.get 21
    i32.store offset=92
    global.get 2
    global.get 2
    i32.load
    i32.const 96
    i32.add
    i32.store
    i32.const 0)
  ;; Function 122
  (func $fn_122 (type 9) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 24
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 1
      i32.load
      local.set 0
      local.get 1
      i32.load offset=4
      local.set 2
      local.get 1
      i32.load offset=12
      local.set 4
      local.get 1
      i32.load offset=16
      local.set 5
      local.get 1
      i32.load offset=20
      local.set 6
      local.get 1
      i32.load offset=8
      local.set 3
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
        local.set 7
      end
      loop  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load offset=24
          local.get 5
          i32.gt_u
          local.set 2
        end
        local.get 2
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.load offset=32
            local.get 5
            i32.const 2
            i32.shl
            i32.add
            local.tee 2
            i32.load
            local.set 3
          end
          loop  ;; label = @4
            local.get 3
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 0
                i32.load offset=12
                i32.load offset=16
                local.tee 4
                i32.const 16
                i32.add
                local.set 6
                local.get 4
                i32.load offset=8
                local.set 4
                local.get 3
                i32.load
                local.set 2
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.eqz
              i32.or
              if  ;; label = @6
                local.get 6
                local.get 3
                i32.const 0
                local.get 4
                call_indirect (type 1)
                i32.const 0
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 3
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                local.set 3
                br 2 (;@4;)
              end
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 5
            i32.const 1
            i32.add
            local.set 5
            br 2 (;@2;)
          end
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=12
        i32.load offset=16
        local.tee 3
        i32.const 16
        i32.add
        local.set 6
        local.get 0
        i32.load offset=32
        local.set 4
        local.get 3
        i32.load offset=8
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 6
        local.get 4
        i32.const 0
        local.get 2
        call_indirect (type 1)
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 2
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=12
        local.set 3
        local.get 0
        i32.load offset=8
        local.set 2
        local.get 0
        i32.load offset=16
        local.set 0
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 3
        local.get 2
        i32.const 0
        local.get 0
        call_indirect (type 1)
        drop
        i32.const 2
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      return
    end
    local.set 1
    global.get 2
    i32.load
    local.get 1
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 1
    local.get 0
    i32.store
    local.get 1
    local.get 2
    i32.store offset=4
    local.get 1
    local.get 3
    i32.store offset=8
    local.get 1
    local.get 4
    i32.store offset=12
    local.get 1
    local.get 5
    i32.store offset=16
    local.get 1
    local.get 6
    i32.store offset=20
    global.get 2
    global.get 2
    i32.load
    i32.const 24
    i32.add
    i32.store)
  ;; Function 123
  ;; Direct call path from QTS_Dump
  (func $via_QTS_Dump_123 (type 19) (param i32 i32 i32 i32)
    (local i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 20
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=4
      local.set 1
      local.get 4
      i32.load offset=8
      local.set 2
      local.get 4
      i32.load offset=12
      local.set 3
      local.get 4
      i32.load offset=16
      local.set 4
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
        local.set 5
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 4
        global.set 0
        local.get 4
        local.get 3
        i32.store offset=12
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        local.get 3
        call $via_QTS_Dump_621
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 4
        i32.const 16
        i32.add
        global.set 0
      end
      return
    end
    local.set 5
    global.get 2
    i32.load
    local.get 5
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 5
    local.get 0
    i32.store
    local.get 5
    local.get 1
    i32.store offset=4
    local.get 5
    local.get 2
    i32.store offset=8
    local.get 5
    local.get 3
    i32.store offset=12
    local.get 5
    local.get 4
    i32.store offset=16
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store)
  ;; Function 124
  ;; Direct callers in the API: QTS_NewContext
  (func $fn_124 (type 0) (param i32 i32)
    (local i32)
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 8
        i32.sub
        i32.store
        global.get 2
        i32.load
        local.tee 1
        i32.load
        local.set 0
        local.get 1
        i32.load offset=4
        local.set 1
      end
      global.get 1
      i32.const 2
      i32.eq
      local.get 2
      local.get 1
      i32.const 238
      i32.ge_s
      global.get 1
      select
      i32.or
      i32.const 0
      global.get 1
      i32.eqz
      global.get 1
      i32.const 2
      i32.eq
      if (result i32)  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
      else
        local.get 2
      end
      i32.eqz
      i32.or
      select
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_763
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      return
    end
    local.set 2
    global.get 2
    i32.load
    local.get 2
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 2
    local.get 0
    i32.store
    local.get 2
    local.get 1
    i32.store offset=4
    global.get 2
    global.get 2
    i32.load
    i32.const 8
    i32.add
    i32.store)
  ;; Function 125
  ;; Direct call path from QTS_Dump
  (func $via_QTS_Dump_125 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 12
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i32.load offset=4
      local.set 1
      local.get 3
      i32.load offset=8
      local.set 3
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
        local.set 2
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        call $fn_66
        local.set 3
      end
      global.get 1
      i32.eqz
      local.get 2
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 3
        call $fn_278
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 0
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        return
      end
      unreachable
    end
    local.set 2
    global.get 2
    i32.load
    local.get 2
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 2
    local.get 0
    i32.store
    local.get 2
    local.get 1
    i32.store offset=4
    local.get 2
    local.get 3
    i32.store offset=8
    global.get 2
    global.get 2
    i32.load
    i32.const 12
    i32.add
    i32.store
    i32.const 0)
  ;; Function 126
  (func $fn_126 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        i32.load8_u
        local.tee 4
        local.get 1
        i32.load8_u
        local.tee 5
        i32.eq
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.add
          local.set 1
          local.get 0
          i32.const 1
          i32.add
          local.set 0
          local.get 2
          i32.const 1
          i32.sub
          local.tee 2
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      local.get 4
      local.get 5
      i32.sub
      local.set 3
    end
    local.get 3)
  ;; Function 127
  (func $fn_127 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 36
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=8
      local.set 2
      local.get 4
      i32.load offset=12
      local.set 3
      local.get 4
      i32.load offset=16
      local.set 5
      local.get 4
      i32.load offset=20
      local.set 6
      local.get 4
      i32.load offset=24
      local.set 7
      local.get 4
      i32.load offset=28
      local.set 8
      local.get 4
      i32.load offset=32
      local.set 10
      local.get 4
      i32.load offset=4
      local.set 1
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
        local.set 9
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.const 0
          i32.ge_s
          br_if 0 (;@3;)
          local.get 1
          i32.load16_u offset=4
          local.tee 5
          i32.const 128
          i32.and
          if  ;; label = @4
            local.get 1
            local.get 5
            i32.const 65407
            i32.and
            i32.store16 offset=4
            br 1 (;@3;)
          end
          local.get 5
          i32.const 8192
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=16
          local.tee 5
          i32.const 72
          i32.add
          local.set 7
          local.get 5
          i32.const 76
          i32.add
          local.set 5
          loop  ;; label = @4
            local.get 5
            i32.load
            local.tee 6
            local.get 7
            i32.eq
            br_if 1 (;@3;)
            local.get 6
            i32.const 4
            i32.add
            local.set 5
            local.get 6
            i32.load offset=36
            local.tee 6
            i64.load offset=8
            local.tee 16
            i64.const -4294967296
            i64.lt_u
            local.get 16
            i32.wrap_i64
            local.get 1
            i32.ne
            local.tee 8
            i32.or
            br_if 0 (;@4;)
          end
          local.get 6
          i64.load offset=16
          local.tee 16
          i64.const -4294967296
          i64.lt_u
          br_if 0 (;@3;)
          local.get 16
          i32.wrap_i64
          local.tee 5
          i32.load16_u offset=4
          i32.const 65407
          i32.and
          local.set 6
          local.get 5
          local.get 6
          i32.store16 offset=4
        end
        local.get 1
        i32.const 20
        i32.add
        local.set 10
        local.get 1
        i32.load offset=20
        local.tee 5
        i32.load8_u offset=16
        local.set 6
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 6
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 0
                i32.load offset=16
                local.tee 8
                i32.load offset=244
                local.set 6
                local.get 5
                i32.const 48
                i32.add
                local.set 13
                local.get 6
                local.get 5
                i32.load offset=20
                local.get 2
                i32.add
                i32.const -1640562687
                i32.mul
                local.get 3
                i32.add
                i32.const -1640562687
                i32.mul
                local.tee 14
                i32.const 32
                local.get 8
                i32.load offset=232
                i32.sub
                i32.shr_u
                i32.const 2
                i32.shl
                i32.add
                local.set 7
              end
              block  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  loop  ;; label = @8
                    local.get 7
                    i32.load
                    local.tee 6
                    i32.eqz
                    local.tee 7
                    br_if 2 (;@6;)
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 14
                        local.get 6
                        i32.load offset=20
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 6
                        i32.load offset=44
                        local.get 5
                        i32.load offset=44
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 6
                        i32.load offset=32
                        local.get 5
                        i32.load offset=32
                        local.tee 11
                        i32.const 1
                        i32.add
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 6
                        i32.const 48
                        i32.add
                        local.set 12
                        i32.const 0
                        local.set 7
                        loop  ;; label = @11
                          local.get 7
                          local.get 11
                          i32.ne
                          if  ;; label = @12
                            local.get 12
                            local.get 7
                            i32.const 3
                            i32.shl
                            local.tee 4
                            i32.add
                            local.tee 15
                            i32.load offset=4
                            local.get 4
                            local.get 13
                            i32.add
                            local.tee 4
                            i32.load offset=4
                            i32.ne
                            br_if 2 (;@10;)
                            local.get 7
                            i32.const 1
                            i32.add
                            local.set 7
                            local.get 4
                            i32.load
                            local.get 15
                            i32.load
                            i32.xor
                            i32.const 67108864
                            i32.lt_u
                            br_if 1 (;@11;)
                            br 2 (;@10;)
                          end
                        end
                        local.get 12
                        local.get 11
                        i32.const 3
                        i32.shl
                        i32.add
                        local.tee 7
                        i32.load offset=4
                        local.get 2
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 7
                        i32.load
                        i32.const 26
                        i32.shr_u
                        local.get 3
                        i32.eq
                        local.tee 7
                        br_if 1 (;@9;)
                      end
                      local.get 6
                      i32.const 40
                      i32.add
                      local.set 7
                      br 1 (;@8;)
                    end
                  end
                  local.get 6
                  i32.load offset=28
                  local.tee 2
                  local.get 5
                  i32.load offset=28
                  i32.ne
                  local.set 3
                end
                local.get 3
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 1
                    i32.load offset=24
                    local.set 3
                    local.get 2
                    i32.const 3
                    i32.shl
                    local.set 2
                  end
                  global.get 1
                  i32.eqz
                  local.get 9
                  i32.eqz
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 3
                    local.get 2
                    call $fn_181
                    i32.const 0
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 2
                  end
                  global.get 1
                  if (result i32)  ;; label = @8
                    local.get 8
                  else
                    local.get 2
                    i32.eqz
                    local.tee 3
                    br_if 6 (;@2;)
                    local.get 1
                    local.get 2
                    i32.store offset=24
                    local.get 0
                    i32.load offset=16
                  end
                  local.set 8
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 6
                  local.get 6
                  i32.load
                  i32.const 1
                  i32.add
                  local.tee 0
                  i32.store
                  local.get 1
                  local.get 6
                  i32.store offset=20
                end
                global.get 1
                i32.eqz
                local.get 9
                i32.const 1
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 8
                  local.get 5
                  call $fn_285
                  i32.const 1
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i32.load offset=24
                  local.get 6
                  i32.load offset=32
                  i32.const 3
                  i32.shl
                  i32.add
                  i32.const 8
                  i32.sub
                  return
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 5
                i32.load
                i32.const 1
                i32.eq
                local.tee 6
                br_if 2 (;@4;)
              end
              global.get 1
              i32.eqz
              local.get 9
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 5
                call $fn_730
                i32.const 2
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 5
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 5
                i32.eqz
                br_if 4 (;@2;)
                local.get 5
                i32.const 1
                i32.store8 offset=16
                local.get 0
                i32.load offset=16
                local.get 5
                call $fn_418
                local.get 10
                i32.load
                local.set 7
                local.get 0
                i32.load offset=16
                local.set 6
              end
              global.get 1
              i32.eqz
              local.get 9
              i32.const 3
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 6
                local.get 7
                call $fn_285
                i32.const 3
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 10
                local.get 5
                i32.store
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 5
              i32.load
              i32.const 1
              i32.ne
              br_if 2 (;@3;)
            end
          end
          global.get 1
          i32.eqz
          local.get 9
          i32.const 4
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 10
            local.get 1
            local.get 2
            local.get 3
            call $fn_138
            i32.const 4
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 0
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 0
            br_if 2 (;@2;)
            local.get 1
            i32.load offset=24
            local.get 1
            i32.load offset=20
            i32.load offset=32
            i32.const 3
            i32.shl
            i32.add
            i32.const 8
            i32.sub
            return
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i32.const 21988
          i32.const 18527
          i32.const 8819
          i32.const 3381
          call $host_b
          unreachable
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        i32.const 0
        return
      end
      unreachable
    end
    local.set 4
    global.get 2
    i32.load
    local.get 4
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 4
    local.get 0
    i32.store
    local.get 4
    local.get 1
    i32.store offset=4
    local.get 4
    local.get 2
    i32.store offset=8
    local.get 4
    local.get 3
    i32.store offset=12
    local.get 4
    local.get 5
    i32.store offset=16
    local.get 4
    local.get 6
    i32.store offset=20
    local.get 4
    local.get 7
    i32.store offset=24
    local.get 4
    local.get 8
    i32.store offset=28
    local.get 4
    local.get 10
    i32.store offset=32
    global.get 2
    global.get 2
    i32.load
    i32.const 36
    i32.add
    i32.store
    i32.const 0)
  ;; Function 128
  (func $fn_128 (type 4) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 24
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 1
      i32.load
      local.set 0
      local.get 1
      i32.load offset=4
      local.set 2
      local.get 1
      i32.load offset=12
      local.set 4
      local.get 1
      i32.load offset=16
      local.set 5
      local.get 1
      i32.load offset=20
      local.set 6
      local.get 1
      i32.load offset=8
      local.set 3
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
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load offset=232
        local.tee 2
        i32.const 1
        i32.sub
        local.tee 3
        i32.store offset=232
        local.get 2
        i32.const 1
        i32.le_s
        local.set 2
      end
      local.get 5
      local.get 2
      global.get 1
      select
      local.tee 5
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 10000
          i32.store offset=232
          local.get 0
          i32.load offset=16
          local.tee 3
          i32.load offset=152
          local.tee 6
          i32.eqz
          local.set 4
          i32.const 0
          local.set 2
        end
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 4
            br_if 1 (;@3;)
            local.get 3
            i32.load offset=156
            local.set 4
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 3
            local.get 4
            local.get 6
            call_indirect (type 3)
            i32.const 0
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 3
          end
          global.get 1
          local.get 3
          i32.or
          i32.eqz
          br_if 0 (;@3;)
          global.get 1
          i32.eqz
          local.get 7
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            call $fn_502
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          local.get 2
          i32.const -1
          global.get 1
          select
          local.set 2
        end
      end
      i32.const 0
      local.get 2
      global.get 1
      i32.eqz
      local.get 5
      i32.eqz
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      i32.and
      select
      local.set 2
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        return
      end
      unreachable
    end
    local.set 1
    global.get 2
    i32.load
    local.get 1
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 1
    local.get 0
    i32.store
    local.get 1
    local.get 2
    i32.store offset=4
    local.get 1
    local.get 3
    i32.store offset=8
    local.get 1
    local.get 4
    i32.store offset=12
    local.get 1
    local.get 5
    i32.store offset=16
    local.get 1
    local.get 6
    i32.store offset=20
    global.get 2
    global.get 2
    i32.load
    i32.const 24
    i32.add
    i32.store
    i32.const 0)
  ;; Function 129
  ;; Direct callers in the API: QTS_GetLength
  (func $fn_129 (type 14) (param i32 i32 i64) (result i32)
    (local i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 16
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i64.load offset=8 align=4
      local.set 2
      local.get 3
      i32.load offset=4
      local.set 1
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
        local.set 4
      end
      global.get 1
      i32.eqz
      local.get 2
      i64.const -38654705664
      i64.ge_u
      i32.and
      if  ;; label = @2
        local.get 2
        i32.wrap_i64
        local.tee 3
        i32.load
        i32.const 1
        i32.add
        local.set 5
        local.get 3
        local.get 5
        i32.store
      end
      global.get 1
      i32.eqz
      local.get 4
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        call $fn_159
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 0
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        return
      end
      unreachable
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
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i32.store offset=4
    local.get 3
    local.get 2
    i64.store offset=8 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store
    i32.const 0)
  ;; Function 130
  (func $fn_130 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 52
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i32.load offset=8
      local.set 3
      local.get 2
      i32.load offset=12
      local.set 4
      local.get 2
      i32.load offset=16
      local.set 5
      local.get 2
      i32.load offset=20
      local.set 6
      local.get 2
      i32.load offset=24
      local.set 7
      local.get 2
      i32.load offset=28
      local.set 9
      local.get 2
      i32.load offset=32
      local.set 10
      local.get 2
      i32.load offset=36
      local.set 11
      local.get 2
      i32.load offset=40
      local.set 12
      local.get 2
      i32.load offset=44
      local.set 13
      local.get 2
      i32.load offset=48
      local.set 14
      local.get 2
      i32.load offset=4
      local.set 1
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
        local.set 8
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        local.tee 3
        i32.const 96
        i32.sub
        local.tee 6
        global.set 0
        local.get 6
        local.get 1
        i32.store offset=92
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          loop  ;; label = @12
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 6
                              local.get 5
                              i32.const 20
                              i32.mul
                              i32.add
                              local.tee 1
                              i32.const 20
                              i32.sub
                              local.set 4
                            end
                            loop  ;; label = @13
                              block  ;; label = @14
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 6
                                  local.get 6
                                  i32.load offset=92
                                  local.tee 3
                                  i32.const 4
                                  i32.add
                                  i32.store offset=92
                                  local.get 3
                                  i32.load
                                  local.set 7
                                end
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          global.get 1
                                          i32.eqz
                                          if  ;; label = @20
                                            block  ;; label = @21
                                              local.get 7
                                              br_table 0 (;@21;) 2 (;@19;) 3 (;@18;) 5 (;@16;) 5 (;@16;) 5 (;@16;) 6 (;@15;) 10 (;@11;) 7 (;@14;)
                                            end
                                            local.get 5
                                            i32.const 4
                                            i32.ge_s
                                            local.tee 4
                                            br_if 10 (;@10;)
                                            local.get 6
                                            local.get 3
                                            i32.const 8
                                            i32.add
                                            i32.store offset=92
                                            local.get 3
                                            i32.load offset=4
                                            local.set 4
                                            local.get 0
                                            i32.load offset=16
                                            local.set 3
                                            local.get 1
                                            local.get 0
                                            i32.load offset=12
                                            local.tee 7
                                            i32.store offset=12
                                            local.get 1
                                            i32.const 0
                                            i32.store offset=8
                                            local.get 1
                                            i64.const 0
                                            i64.store align=4
                                            local.get 1
                                            local.get 3
                                            i32.const 84
                                            local.get 3
                                            select
                                            local.tee 3
                                            i32.store offset=16
                                            local.get 5
                                            i32.const 1
                                            i32.add
                                            local.set 5
                                          end
                                          global.get 1
                                          i32.eqz
                                          local.get 8
                                          i32.eqz
                                          i32.or
                                          if  ;; label = @20
                                            local.get 1
                                            local.get 4
                                            call $fn_795
                                            i32.const 0
                                            global.get 1
                                            i32.const 1
                                            i32.eq
                                            br_if 19 (;@1;)
                                            drop
                                            local.set 1
                                          end
                                          global.get 1
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 1
                                            i32.eqz
                                            local.tee 1
                                            br_if 8 (;@12;)
                                            br 3 (;@17;)
                                          end
                                        end
                                        global.get 1
                                        i32.eqz
                                        if  ;; label = @19
                                          local.get 5
                                          i32.const 4
                                          i32.ge_s
                                          local.tee 4
                                          br_if 10 (;@9;)
                                          local.get 6
                                          local.get 3
                                          i32.const 8
                                          i32.add
                                          i32.store offset=92
                                          local.get 3
                                          i32.load offset=4
                                          local.set 4
                                          local.get 0
                                          i32.load offset=16
                                          local.set 3
                                          local.get 1
                                          local.get 0
                                          i32.load offset=12
                                          local.tee 7
                                          i32.store offset=12
                                          local.get 1
                                          i32.const 0
                                          i32.store offset=8
                                          local.get 1
                                          i64.const 0
                                          i64.store align=4
                                          local.get 1
                                          local.get 3
                                          i32.const 84
                                          local.get 3
                                          select
                                          local.tee 3
                                          i32.store offset=16
                                          local.get 5
                                          i32.const 1
                                          i32.add
                                          local.set 5
                                        end
                                        global.get 1
                                        i32.eqz
                                        local.get 8
                                        i32.const 1
                                        i32.eq
                                        i32.or
                                        if  ;; label = @19
                                          local.get 1
                                          local.get 4
                                          call $fn_258
                                          i32.const 1
                                          global.get 1
                                          i32.const 1
                                          i32.eq
                                          br_if 18 (;@1;)
                                          drop
                                          local.set 1
                                        end
                                        global.get 1
                                        i32.eqz
                                        if  ;; label = @19
                                          local.get 1
                                          i32.eqz
                                          local.tee 1
                                          br_if 7 (;@12;)
                                          br 2 (;@17;)
                                        end
                                      end
                                      global.get 1
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 5
                                        i32.const 4
                                        i32.ge_s
                                        local.tee 4
                                        br_if 10 (;@8;)
                                        local.get 6
                                        local.get 3
                                        i32.const 8
                                        i32.add
                                        i32.store offset=92
                                        local.get 3
                                        i32.load offset=4
                                        local.set 4
                                        local.get 0
                                        i32.load offset=16
                                        local.set 3
                                        local.get 1
                                        local.get 0
                                        i32.load offset=12
                                        local.tee 7
                                        i32.store offset=12
                                        local.get 1
                                        i32.const 0
                                        i32.store offset=8
                                        local.get 1
                                        i64.const 0
                                        i64.store align=4
                                        local.get 1
                                        local.get 3
                                        i32.const 84
                                        local.get 3
                                        select
                                        local.tee 3
                                        i32.store offset=16
                                        local.get 5
                                        i32.const 1
                                        i32.add
                                        local.set 5
                                      end
                                      global.get 1
                                      i32.eqz
                                      local.get 8
                                      i32.const 2
                                      i32.eq
                                      i32.or
                                      if  ;; label = @18
                                        local.get 1
                                        local.get 4
                                        call $fn_357
                                        i32.const 2
                                        global.get 1
                                        i32.const 1
                                        i32.eq
                                        br_if 17 (;@1;)
                                        drop
                                        local.set 1
                                      end
                                      global.get 1
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 1
                                        i32.eqz
                                        local.tee 1
                                        br_if 6 (;@12;)
                                      end
                                    end
                                    global.get 1
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 5
                                      i32.const 0
                                      local.get 5
                                      i32.const 0
                                      i32.gt_s
                                      local.tee 0
                                      select
                                      local.set 5
                                      br 14 (;@3;)
                                    end
                                  end
                                  global.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 5
                                    i32.const 1
                                    i32.le_s
                                    local.tee 3
                                    br_if 9 (;@7;)
                                    local.get 5
                                    i32.const 4
                                    i32.ge_u
                                    local.tee 3
                                    br_if 10 (;@6;)
                                    local.get 0
                                    i32.load offset=16
                                    local.set 3
                                    local.get 1
                                    local.get 0
                                    i32.load offset=12
                                    i32.store offset=12
                                    local.get 1
                                    i32.const 0
                                    i32.store offset=8
                                    local.get 1
                                    i64.const 0
                                    i64.store align=4
                                    local.get 1
                                    local.get 3
                                    i32.const 84
                                    local.get 3
                                    select
                                    i32.store offset=16
                                    local.get 1
                                    i32.const 32
                                    i32.sub
                                    local.tee 9
                                    i32.load
                                    local.set 11
                                    local.get 1
                                    i32.const 40
                                    i32.sub
                                    local.tee 3
                                    i32.load
                                    local.set 12
                                    local.get 1
                                    i32.const 12
                                    i32.sub
                                    local.tee 13
                                    i32.load
                                    local.set 14
                                    local.get 7
                                    i32.const 3
                                    i32.sub
                                    local.set 7
                                    local.get 4
                                    i32.load
                                    local.set 4
                                  end
                                  global.get 1
                                  i32.eqz
                                  local.get 8
                                  i32.const 3
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    local.get 1
                                    local.get 11
                                    local.get 12
                                    local.get 14
                                    local.get 4
                                    local.get 7
                                    call $fn_259
                                    i32.const 3
                                    global.get 1
                                    i32.const 1
                                    i32.eq
                                    br_if 15 (;@1;)
                                    drop
                                    local.set 4
                                  end
                                  local.get 4
                                  local.get 4
                                  i32.eqz
                                  global.get 1
                                  select
                                  local.tee 4
                                  global.get 1
                                  i32.const 2
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    global.get 1
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 9
                                      i32.load
                                      local.set 7
                                      local.get 1
                                      i32.const 24
                                      i32.sub
                                      i32.load
                                      local.set 9
                                      local.get 1
                                      i32.const 28
                                      i32.sub
                                      i32.load
                                      local.set 4
                                    end
                                    global.get 1
                                    i32.eqz
                                    local.get 8
                                    i32.const 4
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      local.get 4
                                      local.get 7
                                      i32.const 0
                                      local.get 9
                                      call_indirect (type 1)
                                      i32.const 4
                                      global.get 1
                                      i32.const 1
                                      i32.eq
                                      br_if 16 (;@1;)
                                      drop
                                      local.set 4
                                    end
                                    global.get 1
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 13
                                      i32.load
                                      local.set 7
                                      local.get 1
                                      i32.const 4
                                      i32.sub
                                      i32.load
                                      local.set 9
                                      local.get 1
                                      i32.const 8
                                      i32.sub
                                      i32.load
                                      local.set 4
                                    end
                                    global.get 1
                                    i32.eqz
                                    local.get 8
                                    i32.const 5
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      local.get 4
                                      local.get 7
                                      i32.const 0
                                      local.get 9
                                      call_indirect (type 1)
                                      i32.const 5
                                      global.get 1
                                      i32.const 1
                                      i32.eq
                                      br_if 16 (;@1;)
                                      drop
                                      local.set 4
                                    end
                                    global.get 1
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 3
                                      local.get 1
                                      i32.load offset=16
                                      local.tee 4
                                      i32.store offset=16
                                      local.get 3
                                      local.get 1
                                      i64.load offset=8 align=4
                                      i64.store offset=8 align=4
                                      local.get 3
                                      local.get 1
                                      i64.load align=4
                                      i64.store align=4
                                      local.get 5
                                      i32.const 1
                                      i32.sub
                                      local.set 5
                                      br 5 (;@12;)
                                    end
                                  end
                                  global.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 5
                                    i32.const 1
                                    i32.add
                                    local.set 5
                                    br 13 (;@3;)
                                  end
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 5
                                  i32.const 0
                                  i32.le_s
                                  local.tee 3
                                  br_if 10 (;@5;)
                                end
                                global.get 1
                                i32.eqz
                                local.get 8
                                i32.const 6
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 4
                                  call $fn_260
                                  i32.const 6
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                  local.set 3
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 3
                                  i32.eqz
                                  local.tee 3
                                  br_if 2 (;@13;)
                                  br 12 (;@3;)
                                end
                              end
                            end
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            call $fn_47
                            unreachable
                          end
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 5
                          i32.const 1
                          i32.ne
                          local.tee 1
                          br_if 7 (;@4;)
                          local.get 6
                          i32.load offset=8
                          local.set 5
                          local.get 6
                          i32.load
                          local.set 3
                          i32.const -1
                          local.set 1
                        end
                        global.get 1
                        i32.eqz
                        local.get 8
                        i32.const 7
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 3
                          call $fn_292
                          i32.const 7
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                          local.set 4
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 4
                          i32.eqz
                          local.tee 4
                          if  ;; label = @12
                            local.get 3
                            i32.const 2
                            i32.shl
                            local.tee 1
                            if  ;; label = @13
                              local.get 0
                              i32.load offset=8
                              local.tee 4
                              local.get 5
                              local.get 1
                              memory.copy
                            end
                            local.get 0
                            local.get 3
                            i32.store
                            i32.const 0
                            local.set 1
                          end
                          local.get 6
                          i32.load offset=16
                          local.set 3
                          local.get 6
                          i32.load offset=12
                          local.set 0
                        end
                        global.get 1
                        i32.eqz
                        local.get 8
                        i32.const 8
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 5
                          i32.const 0
                          local.get 3
                          call_indirect (type 1)
                          i32.const 8
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                          local.set 0
                        end
                        global.get 1
                        i32.eqz
                        br_if 8 (;@2;)
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        i32.const 19261
                        i32.const 18591
                        i32.const 1531
                        i32.const 7606
                        call $host_b
                        unreachable
                      end
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      i32.const 19261
                      i32.const 18591
                      i32.const 1538
                      i32.const 7606
                      call $host_b
                      unreachable
                    end
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    i32.const 19261
                    i32.const 18591
                    i32.const 1545
                    i32.const 7606
                    call $host_b
                    unreachable
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  i32.const 21752
                  i32.const 18591
                  i32.const 1556
                  i32.const 7606
                  call $host_b
                  unreachable
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                i32.const 19261
                i32.const 18591
                i32.const 1557
                i32.const 7606
                call $host_b
                unreachable
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              i32.const 21960
              i32.const 18591
              i32.const 1573
              i32.const 7606
              call $host_b
              unreachable
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i32.const 22045
            i32.const 18591
            i32.const 1584
            i32.const 7606
            call $host_b
            unreachable
          end
        end
        local.get 1
        i32.const 0
        global.get 1
        select
        local.set 1
        loop  ;; label = @3
          i32.const -1
          local.get 1
          i32.const 0
          local.get 10
          local.get 0
          local.get 1
          local.get 5
          i32.eq
          global.get 1
          select
          local.tee 0
          global.get 1
          select
          local.tee 10
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          global.get 1
          select
          select
          local.set 1
          local.get 10
          i32.eqz
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 6
              local.get 1
              i32.const 20
              i32.mul
              i32.add
              local.tee 0
              i32.load offset=12
              local.set 3
              local.get 0
              i32.load offset=8
              local.set 4
              local.get 0
              i32.load offset=16
              local.set 0
            end
            global.get 1
            i32.eqz
            local.get 8
            i32.const 9
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 3
              local.get 4
              i32.const 0
              local.get 0
              call_indirect (type 1)
              i32.const 9
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 0
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 1
              i32.const 1
              i32.add
              local.set 1
              br 2 (;@3;)
            end
          end
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 6
        i32.const 96
        i32.add
        global.set 0
        local.get 1
        return
      end
      unreachable
    end
    local.set 2
    global.get 2
    i32.load
    local.get 2
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 2
    local.get 0
    i32.store
    local.get 2
    local.get 1
    i32.store offset=4
    local.get 2
    local.get 3
    i32.store offset=8
    local.get 2
    local.get 4
    i32.store offset=12
    local.get 2
    local.get 5
    i32.store offset=16
    local.get 2
    local.get 6
    i32.store offset=20
    local.get 2
    local.get 7
    i32.store offset=24
    local.get 2
    local.get 9
    i32.store offset=28
    local.get 2
    local.get 10
    i32.store offset=32
    local.get 2
    local.get 11
    i32.store offset=36
    local.get 2
    local.get 12
    i32.store offset=40
    local.get 2
    local.get 13
    i32.store offset=44
    local.get 2
    local.get 14
    i32.store offset=48
    global.get 2
    global.get 2
    i32.load
    i32.const 52
    i32.add
    i32.store
    i32.const 0)
  ;; Function 131
  (func $fn_131 (type 24) (param i32 i32 i64 i32) (result i32)
    (local i32 i32 i32 i32 i32 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 40
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i64.load offset=8 align=4
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 3
      local.get 4
      i32.load offset=20
      local.set 5
      local.get 4
      i32.load offset=24
      local.set 6
      local.get 4
      i32.load offset=28
      local.set 7
      local.get 4
      i64.load offset=32 align=4
      local.set 9
      local.get 4
      i32.load offset=4
      local.set 1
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
        local.set 8
      end
      block (result i32)  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          global.get 0
          local.set 7
          block  ;; label = @4
            local.get 2
            i64.const -4294967296
            i64.lt_u
            br_if 0 (;@4;)
            local.get 2
            i32.wrap_i64
            local.tee 5
            i32.load16_u offset=6
            i32.const 50
            i32.ne
            br_if 0 (;@4;)
            local.get 5
            i32.load offset=32
            local.set 6
          end
          local.get 7
          local.get 0
          i32.load offset=16
          i32.load offset=128
          i32.lt_u
          local.set 5
        end
        local.get 5
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 8
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            call $fn_117
            i32.const 0
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          i32.const 0
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
          drop
        end
        global.get 1
        if (result i32)  ;; label = @3
          local.get 5
        else
          local.get 6
          i32.load8_u offset=17
        end
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 8
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            call $fn_323
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          i32.const 0
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 6
          i64.load offset=8
          local.set 2
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 2
          local.get 3
          local.get 2
          i32.const 0
          call $fn_25
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 9
        end
        global.get 1
        if (result i32)  ;; label = @3
          local.get 0
        else
          i32.const 0
          local.get 9
          i64.const -4294967296
          i64.and
          local.tee 2
          i64.const 25769803776
          i64.eq
          br_if 1 (;@2;)
          drop
          local.get 1
          i64.const 12884901888
          local.get 9
          local.get 2
          i64.const 8589934592
          i64.eq
          select
          i64.store
          local.get 6
        end
      end
      local.set 0
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 7
        global.set 0
        local.get 0
        return
      end
      unreachable
    end
    local.set 4
    global.get 2
    i32.load
    local.get 4
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 4
    local.get 0
    i32.store
    local.get 4
    local.get 1
    i32.store offset=4
    local.get 4
    local.get 2
    i64.store offset=8 align=4
    local.get 4
    local.get 3
    i32.store offset=16
    local.get 4
    local.get 5
    i32.store offset=20
    local.get 4
    local.get 6
    i32.store offset=24
    local.get 4
    local.get 7
    i32.store offset=28
    local.get 4
    local.get 9
    i64.store offset=32 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 40
    i32.add
    i32.store
    i32.const 0)
  ;; Function 132
  (func $fn_132 (type 9) (param i32)
    (local i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 4
      i32.sub
      i32.store
      global.get 2
      i32.load
      i32.load
      local.set 0
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.eqz
      global.get 1
      i32.const 2
      i32.eq
      if (result i32)  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
      else
        local.get 1
      end
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        i32.const 18361
        i32.const 0
        call $fn_23
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      return
    end
    local.set 1
    global.get 2
    i32.load
    local.get 1
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.get 0
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store)
  ;; Function 133
  (func $fn_133 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 12
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i32.load offset=8
      local.set 2
      local.get 3
      i32.load offset=4
      local.set 1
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
        local.set 4
      end
      block (result i32)  ;; label = @2
        block  ;; label = @3
          global.get 1
          if (result i32)  ;; label = @4
            local.get 2
          else
            block  ;; label = @5
              local.get 0
              i32.load offset=8
              local.tee 2
              local.get 0
              i32.load offset=12
              i32.ge_s
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=16
              if  ;; label = @6
                local.get 0
                local.get 2
                i32.const 1
                i32.add
                i32.store offset=8
                local.get 0
                i32.load offset=4
                local.get 2
                i32.const 1
                i32.shl
                i32.add
                local.get 1
                i32.store16 offset=16
                i32.const 0
                return
              end
              local.get 1
              i32.const 255
              i32.gt_u
              br_if 0 (;@5;)
              local.get 0
              local.get 2
              i32.const 1
              i32.add
              i32.store offset=8
              local.get 2
              local.get 0
              i32.load offset=4
              i32.add
              local.get 1
              i32.store8 offset=16
              i32.const 0
              return
            end
            local.get 0
            i32.load offset=8
            local.tee 2
            local.get 0
            i32.load offset=12
            i32.ge_s
          end
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 2
            local.get 2
            i32.const 1
            i32.add
            global.get 1
            select
            local.set 2
            global.get 1
            i32.eqz
            local.get 4
            i32.eqz
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 2
              local.get 1
              call $fn_326
              i32.const 0
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 2
            end
            global.get 1
            i32.const 1
            local.get 2
            select
            i32.eqz
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.load offset=16
            local.set 2
          end
          block  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              if  ;; label = @6
                local.get 0
                local.get 0
                i32.load offset=8
                local.tee 2
                i32.const 1
                i32.add
                i32.store offset=8
                local.get 0
                i32.load offset=4
                local.get 2
                i32.const 1
                i32.shl
                i32.add
                local.tee 0
                local.get 1
                i32.store16 offset=16
                br 2 (;@4;)
              end
              local.get 1
              i32.const 255
              i32.le_u
              if  ;; label = @6
                local.get 0
                local.get 0
                i32.load offset=8
                local.tee 2
                i32.const 1
                i32.add
                i32.store offset=8
                local.get 2
                local.get 0
                i32.load offset=4
                i32.add
                local.tee 0
                local.get 1
                i32.store8 offset=16
                br 2 (;@4;)
              end
              local.get 0
              i32.load offset=12
              local.set 2
            end
            global.get 1
            i32.eqz
            local.get 4
            i32.const 1
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 2
              call $fn_509
              i32.const 1
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 2
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              br_if 2 (;@3;)
              local.get 0
              local.get 0
              i32.load offset=8
              local.tee 2
              i32.const 1
              i32.add
              i32.store offset=8
              local.get 0
              i32.load offset=4
              local.get 2
              i32.const 1
              i32.shl
              i32.add
              local.tee 0
              local.get 1
              i32.store16 offset=16
            end
          end
          i32.const 0
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
          drop
        end
        local.get 0
        i32.const -1
        global.get 1
        select
      end
      local.set 0
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        return
      end
      unreachable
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
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i32.store offset=4
    local.get 3
    local.get 2
    i32.store offset=8
    global.get 2
    global.get 2
    i32.load
    i32.const 12
    i32.add
    i32.store
    i32.const 0)
  ;; Function 134
  ;; Direct callers in the API: QTS_NewContext, QTS_RuntimeDumpMemoryUsage
  (func $fn_134 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 28
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=4
      local.set 1
      local.get 4
      i32.load offset=8
      local.set 2
      local.get 4
      i32.load offset=12
      local.set 5
      local.get 4
      i32.load offset=16
      local.set 6
      local.get 4
      i32.load offset=20
      local.set 7
      local.get 4
      i32.load offset=24
      local.set 4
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
        global.get 0
        i32.const 16
        i32.sub
        local.tee 7
        global.set 0
        local.get 2
        i32.const 0
        i32.lt_s
        local.set 5
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 5
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 7
                  local.get 2
                  i32.const 2147483647
                  i32.and
                  local.tee 0
                  i32.store
                end
                global.get 1
                i32.eqz
                local.get 3
                i32.eqz
                i32.or
                if  ;; label = @7
                  local.get 1
                  i32.const 64
                  i32.const 4554
                  local.get 7
                  call $fn_103
                  i32.const 0
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 0
                end
                global.get 1
                i32.eqz
                br_if 1 (;@5;)
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 0
                i32.load offset=44
                local.get 2
                i32.le_u
                br_if 3 (;@3;)
                local.get 2
                i32.eqz
                local.tee 5
                if  ;; label = @7
                  local.get 1
                  i32.const 21375
                  i32.load align=1
                  i32.store offset=3 align=1
                  local.get 1
                  i32.const 21372
                  i32.load align=1
                  i32.store align=1
                  br 2 (;@5;)
                end
                local.get 0
                i32.load offset=56
                local.get 2
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.tee 3
                i32.const 1
                i32.and
                br_if 4 (;@2;)
                local.get 1
                local.set 2
                block  ;; label = @7
                  local.get 3
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 3
                  i32.load offset=4
                  local.tee 0
                  i32.const 0
                  i32.ge_s
                  if  ;; label = @8
                    local.get 3
                    i32.const 16
                    i32.add
                    local.set 5
                    i32.const 0
                    local.set 2
                    loop  ;; label = @9
                      local.get 0
                      local.get 2
                      i32.ne
                      if  ;; label = @10
                        local.get 2
                        local.get 5
                        i32.add
                        i32.load8_u
                        local.get 4
                        i32.or
                        local.set 4
                        local.get 2
                        i32.const 1
                        i32.add
                        local.set 2
                        br 1 (;@9;)
                      end
                    end
                    local.get 4
                    i32.const 128
                    i32.lt_s
                    br_if 4 (;@4;)
                  end
                  local.get 3
                  i32.const 16
                  i32.add
                  local.set 5
                  local.get 1
                  local.set 2
                  loop  ;; label = @8
                    local.get 6
                    local.get 0
                    i32.const 2147483647
                    i32.and
                    i32.ge_u
                    br_if 1 (;@7;)
                    block (result i32)  ;; label = @9
                      local.get 0
                      i32.const 0
                      i32.lt_s
                      if  ;; label = @10
                        local.get 5
                        local.get 6
                        i32.const 1
                        i32.shl
                        i32.add
                        i32.load16_u
                        br 1 (;@9;)
                      end
                      local.get 5
                      local.get 6
                      i32.add
                      i32.load8_u
                    end
                    local.set 0
                    local.get 2
                    local.get 1
                    i32.sub
                    i32.const 57
                    i32.gt_s
                    br_if 1 (;@7;)
                    block (result i32)  ;; label = @9
                      local.get 0
                      i32.const 127
                      i32.le_u
                      if  ;; label = @10
                        local.get 2
                        local.get 0
                        i32.store8
                        local.get 2
                        i32.const 1
                        i32.add
                        br 1 (;@9;)
                      end
                      local.get 2
                      local.get 0
                      call $fn_431
                      local.get 2
                      i32.add
                    end
                    local.set 2
                    local.get 6
                    i32.const 1
                    i32.add
                    local.set 6
                    local.get 3
                    i32.load offset=4
                    local.set 0
                    br 0 (;@8;)
                  end
                  unreachable
                end
                local.get 2
                i32.const 0
                i32.store8
              end
            end
            local.get 5
            local.get 1
            global.get 1
            select
            local.set 5
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 7
            i32.const 16
            i32.add
            global.set 0
            local.get 5
            return
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i32.const 13990
          i32.const 18527
          i32.const 3123
          i32.const 19336
          call $host_b
          unreachable
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        i32.const 22727
        i32.const 18527
        i32.const 3133
        i32.const 19336
        call $host_b
        unreachable
      end
      unreachable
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
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i32.store offset=4
    local.get 3
    local.get 2
    i32.store offset=8
    local.get 3
    local.get 5
    i32.store offset=12
    local.get 3
    local.get 6
    i32.store offset=16
    local.get 3
    local.get 7
    i32.store offset=20
    local.get 3
    local.get 4
    i32.store offset=24
    global.get 2
    global.get 2
    i32.load
    i32.const 28
    i32.add
    i32.store
    i32.const 0)
  ;; Function 135
  (func $fn_135 (type 7) (param i32 i64) (result i64)
    (local i32 i32 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 12
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.eqz
      global.get 1
      i32.const 2
      i32.eq
      if (result i32)  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
      else
        local.get 3
      end
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 0
        call $fn_706
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 1
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        return
      end
      unreachable
    end
    local.set 2
    global.get 2
    i32.load
    local.get 2
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 2
    local.get 0
    i32.store
    local.get 2
    local.get 1
    i64.store offset=4 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 12
    i32.add
    i32.store
    i64.const 0)
  ;; Function 136
  (func $fn_136 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 16
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i32.load offset=4
      local.set 2
      local.get 3
      i32.load offset=8
      local.set 4
      local.get 3
      i32.load offset=12
      local.set 3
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
        local.set 5
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 4
        global.set 0
        local.get 1
        i32.const 16384
        i32.and
        i32.eqz
        local.set 6
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 6
          if  ;; label = @4
            local.get 1
            i32.const 32768
            i32.and
            i32.eqz
            br_if 2 (;@2;)
            local.get 0
            i32.load offset=16
            i32.load offset=148
            local.tee 1
            i32.eqz
            br_if 2 (;@2;)
            local.get 1
            i32.load8_u offset=36
            i32.const 1
            i32.and
            i32.eqz
            br_if 2 (;@2;)
          end
          local.get 4
          i32.const 0
          i32.store offset=12
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          i32.const 4
          local.get 2
          i32.const 0
          call $fn_552
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 3
        i32.const -1
        global.get 1
        select
        local.set 3
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 4
        i32.const 16
        i32.add
        global.set 0
        local.get 3
        return
      end
      unreachable
    end
    local.set 1
    global.get 2
    i32.load
    local.get 1
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 1
    local.get 0
    i32.store
    local.get 1
    local.get 2
    i32.store offset=4
    local.get 1
    local.get 4
    i32.store offset=8
    local.get 1
    local.get 3
    i32.store offset=12
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store
    i32.const 0)
  ;; Function 137
  ;; Direct callers in the API: QTS_NewError
  (func $fn_137 (type 13) (param i32 i32) (result i64)
    (local i64 i64 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 16
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 1
      i32.load
      local.set 0
      local.get 1
      i64.load offset=8 align=4
      local.set 2
      local.get 1
      i32.load offset=4
      local.set 1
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
        local.set 4
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=56
        local.get 1
        i32.const 3
        i32.shl
        i32.add
        i64.load
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 4
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 2
        local.get 1
        call $fn_106
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 2
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        return
      end
      unreachable
    end
    local.set 4
    global.get 2
    i32.load
    local.get 4
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 4
    local.get 0
    i32.store
    local.get 4
    local.get 1
    i32.store offset=4
    local.get 4
    local.get 2
    i64.store offset=8 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store
    i64.const 0)
  ;; Function 138
  ;; Direct callers in the API: QTS_NewContext
  (func $fn_138 (type 16) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 36
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 7
      i32.load
      local.set 0
      local.get 7
      i32.load offset=4
      local.set 1
      local.get 7
      i32.load offset=8
      local.set 2
      local.get 7
      i32.load offset=12
      local.set 3
      local.get 7
      i32.load offset=16
      local.set 4
      local.get 7
      i32.load offset=20
      local.set 5
      local.get 7
      i32.load offset=24
      local.set 8
      local.get 7
      i32.load offset=28
      local.set 9
      local.get 7
      i32.load offset=32
      local.set 7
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
        local.set 10
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        local.set 9
        local.get 1
        i32.load
        local.tee 5
        i32.load8_u offset=16
        if (result i32)  ;; label = @3
          local.get 9
          local.get 5
          call $fn_549
          local.get 5
          i32.load offset=20
          local.get 3
          i32.add
          i32.const -1640562687
          i32.mul
          local.get 4
          i32.add
          i32.const -1640562687
          i32.mul
        else
          i32.const 0
        end
        local.set 7
        local.get 5
        i32.load offset=32
        local.tee 8
        local.get 5
        i32.load offset=28
        i32.ge_s
        local.set 6
      end
      block (result i32)  ;; label = @2
        local.get 6
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 8
          local.get 8
          i32.const 1
          i32.add
          global.get 1
          select
          local.set 8
          global.get 1
          i32.eqz
          local.get 10
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            local.get 2
            local.get 8
            call $fn_711
            i32.const 0
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 2
          end
          global.get 1
          if (result i32)  ;; label = @4
            local.get 5
          else
            local.get 2
            if  ;; label = @5
              i32.const -1
              local.get 5
              i32.load8_u offset=16
              i32.eqz
              br_if 3 (;@2;)
              drop
              local.get 9
              local.get 5
              call $fn_418
              i32.const -1
              return
            end
            local.get 1
            i32.load
          end
          local.set 5
        end
        global.get 1
        if (result i32)  ;; label = @3
          local.get 0
        else
          local.get 5
          i32.load8_u offset=16
          if  ;; label = @4
            local.get 5
            local.get 7
            i32.store offset=20
            local.get 9
            local.get 5
            call $fn_418
          end
          local.get 5
          local.get 5
          i32.load offset=32
          local.tee 1
          i32.const 1
          i32.add
          i32.store offset=32
          local.get 5
          local.get 1
          i32.const 3
          i32.shl
          i32.add
          local.tee 1
          local.get 0
          local.get 3
          call $fn_33
          local.tee 0
          i32.store offset=52
          local.get 1
          local.get 4
          i32.const 26
          i32.shl
          local.tee 2
          local.get 1
          i32.load offset=48
          i32.const 67108863
          i32.and
          i32.or
          i32.store offset=48
          local.get 1
          local.get 5
          local.get 5
          i32.load offset=24
          local.get 0
          i32.and
          i32.const -1
          i32.xor
          i32.const 2
          i32.shl
          i32.add
          local.tee 0
          i32.load
          i32.const 67108863
          i32.and
          local.get 2
          i32.or
          i32.store offset=48
          local.get 0
          local.get 5
          i32.load offset=32
          i32.store
          i32.const 0
        end
      end
      local.set 0
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        return
      end
      unreachable
    end
    local.set 6
    global.get 2
    i32.load
    local.get 6
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 6
    local.get 0
    i32.store
    local.get 6
    local.get 1
    i32.store offset=4
    local.get 6
    local.get 2
    i32.store offset=8
    local.get 6
    local.get 3
    i32.store offset=12
    local.get 6
    local.get 4
    i32.store offset=16
    local.get 6
    local.get 5
    i32.store offset=20
    local.get 6
    local.get 8
    i32.store offset=24
    local.get 6
    local.get 9
    i32.store offset=28
    local.get 6
    local.get 7
    i32.store offset=32
    global.get 2
    global.get 2
    i32.load
    i32.const 36
    i32.add
    i32.store
    i32.const 0)
  ;; Function 139
  ;; Direct callers in the API: QTS_Eval, QTS_Throw
  (func $fn_139 (type 10) (param i32 i64)
    (local i32 i32 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 24
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i64.load offset=4 align=4
      local.set 1
      local.get 2
      i64.load offset=12 align=4
      local.set 4
      local.get 2
      i32.load offset=20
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
        local.get 0
        local.tee 2
        i32.load offset=16
        local.tee 0
        i64.load offset=136
        local.set 4
      end
      global.get 1
      i32.eqz
      local.get 3
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 2
        local.get 4
        call $fn_20
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 1
        i64.store offset=136
        local.get 0
        local.get 0
        i32.load8_u offset=145
        i32.const 8
        i32.shl
        i32.store16 offset=144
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
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i64.store offset=4 align=4
    local.get 3
    local.get 4
    i64.store offset=12 align=4
    local.get 3
    local.get 2
    i32.store offset=20
    global.get 2
    global.get 2
    i32.load
    i32.const 24
    i32.add
    i32.store)
  ;; Function 140
  ;; Direct callers in the API: QTS_Eval, QTS_GetLength
  (func $fn_140 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 12
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i32.load offset=4
      local.set 1
      local.get 3
      i32.load offset=8
      local.set 3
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
        local.set 2
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        call $fn_66
        local.set 3
      end
      global.get 1
      i32.eqz
      local.get 2
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 3
        call $fn_401
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 0
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        return
      end
      unreachable
    end
    local.set 2
    global.get 2
    i32.load
    local.get 2
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 2
    local.get 0
    i32.store
    local.get 2
    local.get 1
    i32.store offset=4
    local.get 2
    local.get 3
    i32.store offset=8
    global.get 2
    global.get 2
    i32.load
    i32.const 12
    i32.add
    i32.store
    i32.const 0)
  ;; Function 141
  (func $fn_141 (type 11) (param i32 i64) (result i32)
    (local i32 i32 i32 i32 i32 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 24
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i32.load offset=12
      local.set 3
      local.get 2
      i32.load offset=16
      local.set 4
      local.get 2
      i32.load offset=20
      local.set 6
      local.get 2
      i64.load offset=4 align=4
      local.set 1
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
        local.set 5
      end
      block  ;; label = @2
        block  ;; label = @3
          loop  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              i32.const -1
              local.set 3
              local.get 0
              i32.load offset=20
              br_if 3 (;@2;)
              local.get 1
              i64.const 32
              i64.shr_u
              i32.wrap_i64
              i32.const 7
              i32.add
              local.set 4
            end
            block  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                block  ;; label = @7
                  local.get 4
                  br_table 4 (;@3;) 0 (;@7;) 2 (;@5;)
                end
                local.get 1
                i32.wrap_i64
                local.tee 4
                i64.load offset=16
                local.set 1
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.eqz
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                call $fn_141
                i32.const 0
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 6
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 6
                br_if 4 (;@2;)
                local.get 4
                i64.load offset=24
                local.set 1
                br 2 (;@4;)
              end
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.load
            local.set 3
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 3
            local.get 1
            call $fn_41
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 1
          end
          local.get 3
          local.get 1
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          global.get 1
          select
          local.tee 3
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            local.get 5
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              call $fn_430
              i32.const 2
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              i32.const -1
              return
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.wrap_i64
            local.tee 3
            i32.load offset=4
            i32.const 2147483647
            i32.and
            local.set 4
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 3
            i32.const 0
            local.get 4
            call $fn_77
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 3
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.load
            local.set 0
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 4
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            call $fn_20
            i32.const 4
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 3
            return
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.set 3
          local.get 1
          i32.wrap_i64
          local.tee 0
          i32.load offset=4
          i32.const 2147483647
          i32.and
          local.set 4
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 5
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 3
          local.get 0
          i32.const 0
          local.get 4
          call $fn_77
          i32.const 5
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 3
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 3
        return
      end
      unreachable
    end
    local.set 2
    global.get 2
    i32.load
    local.get 2
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 2
    local.get 0
    i32.store
    local.get 2
    local.get 1
    i64.store offset=4 align=4
    local.get 2
    local.get 3
    i32.store offset=12
    local.get 2
    local.get 4
    i32.store offset=16
    local.get 2
    local.get 6
    i32.store offset=20
    global.get 2
    global.get 2
    i32.load
    i32.const 24
    i32.add
    i32.store
    i32.const 0)
  ;; Function 142
  (func $fn_142 (type 0) (param i32 i32)
    (local i32 i32 i32 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 20
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i32.load offset=8
      local.set 2
      local.get 3
      i64.load offset=12 align=4
      local.set 5
      local.get 3
      i32.load offset=4
      local.set 1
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
        local.set 4
      end
      local.get 2
      local.get 1
      i32.eqz
      global.get 1
      select
      local.set 2
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              br_if 1 (;@4;)
              local.get 1
              i32.load
              local.tee 2
              i32.const 0
              i32.le_s
              br_if 2 (;@3;)
              local.get 1
              local.get 2
              i32.const 1
              i32.sub
              local.tee 2
              i32.store
              local.get 2
              br_if 1 (;@4;)
              local.get 1
              i32.load8_u offset=5
              local.set 2
            end
            block  ;; label = @5
              local.get 2
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i64.load offset=24
                  local.set 5
                end
                global.get 1
                i32.eqz
                local.get 4
                i32.eqz
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 5
                  call $fn_35
                  i32.const 0
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                br_if 1 (;@5;)
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 1
                i32.load offset=28
                local.tee 2
                i32.load offset=24
                local.get 1
                i32.load16_u offset=24
                i32.const 2
                i32.shl
                i32.add
                local.tee 3
                i32.load
                local.get 1
                i32.ne
                br_if 4 (;@2;)
                local.get 3
                i32.const 0
                i32.store
                local.get 2
                i32.load8_u offset=36
                i32.const 4
                i32.and
                i32.eqz
                br_if 1 (;@5;)
                local.get 2
                i32.const 56
                i32.sub
                local.set 2
              end
              global.get 1
              i32.eqz
              local.get 4
              i32.const 1
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 2
                call $fn_253
                i32.const 1
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 1
              i32.load offset=8
              local.tee 2
              local.get 1
              i32.load offset=12
              local.tee 3
              i32.store offset=4
              local.get 3
              local.get 2
              i32.store
              local.get 1
              i64.const 0
              i64.store offset=8 align=4
              local.get 0
              i32.const 16
              i32.add
              local.set 2
              local.get 0
              i32.load offset=4
              local.set 0
            end
            global.get 1
            i32.eqz
            local.get 4
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 2
              local.get 1
              local.get 0
              call_indirect (type 0)
              i32.const 2
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            return
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i32.const 22103
          i32.const 18527
          i32.const 5751
          i32.const 13703
          call $host_b
          unreachable
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        i32.const 13716
        i32.const 18527
        i32.const 5757
        i32.const 13703
        call $host_b
        unreachable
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
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i32.store offset=4
    local.get 3
    local.get 2
    i32.store offset=8
    local.get 3
    local.get 5
    i64.store offset=12 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store)

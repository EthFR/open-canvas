  ;; Function 152
  (func $fn_152 (type 56) (param i64 i32)
    local.get 0
    i64.const -4294967296
    i64.and
    i64.const -30064771072
    i64.eq
    if  ;; label = @1
      local.get 0
      i32.wrap_i64
      local.get 1
      call $fn_579
    end)
  ;; Function 153
  (func $fn_153 (type 4) (param i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=280
      local.tee 2
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=268
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=256
      local.get 2
      i32.add
      i32.load8_u
      local.set 1
    end
    local.get 1)
  ;; Function 154
  (func $fn_154 (type 14) (param i32 i32 i64) (result i32)
    (local i32 i32 i32 i32 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 32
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
      i32.load offset=16
      local.set 4
      local.get 3
      i32.load offset=20
      local.set 5
      local.get 3
      i64.load offset=24 align=4
      local.set 7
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
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.load offset=16
        local.get 2
        local.get 1
        i32.load offset=20
        call $fn_321
        i32.const 2
        i32.shl
        local.tee 5
        i32.add
        local.set 4
      end
      loop  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 4
            i32.load
            local.tee 4
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 4
              br 2 (;@3;)
            end
            local.get 4
            i32.load8_u offset=4
            local.set 5
          end
          block  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 5
              br_if 1 (;@4;)
              local.get 1
              i32.load
              i32.eqz
              local.get 4
              i64.load offset=24
              local.tee 7
              i64.const -4294967296
              i64.and
              i64.const 12884901888
              i64.eq
              i32.or
              i32.eqz
              local.tee 5
              if  ;; label = @6
                local.get 7
                i32.wrap_i64
                i32.load
                i32.eqz
                local.tee 5
                br_if 2 (;@4;)
              end
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.eqz
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 7
              local.get 2
              call $via_QTS_IsEqual_554
              i32.const 0
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 5
            end
            global.get 1
            i32.const 1
            local.get 5
            select
            i32.eqz
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 4
            i32.const 16
            i32.add
            local.set 4
            br 2 (;@2;)
          end
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 4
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
    local.get 3
    local.get 4
    i32.store offset=16
    local.get 3
    local.get 5
    i32.store offset=20
    local.get 3
    local.get 7
    i64.store offset=24 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 32
    i32.add
    i32.store
    i32.const 0)
  ;; Function 155
  ;; Direct call path from QTS_Dump
  (func $via_QTS_Dump_155 (type 60) (param i32 i64 i64 i64) (result i32)
    (local i32 i32 i32 i32)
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
      i64.load offset=12 align=4
      local.set 2
      local.get 4
      i64.load offset=20 align=4
      local.set 3
      local.get 4
      i32.load offset=28
      local.set 5
      local.get 4
      i32.load offset=32
      local.set 6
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
        local.set 7
      end
      local.get 5
      local.get 2
      i64.const 2147483647
      i64.le_u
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
        local.get 7
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 2
          local.get 3
          i32.const 16384
          call $fn_249
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 0
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          return
        end
      end
      global.get 1
      i32.eqz
      local.get 7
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
        local.set 5
      end
      local.get 6
      local.get 5
      i32.eqz
      global.get 1
      select
      local.tee 6
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        local.get 7
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 3
          call $fn_20
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i32.const -1
          return
        end
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.const 3
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 5
        local.get 3
        call $fn_60
        i32.const 3
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 6
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.const 4
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 5
        call $fn_26
        i32.const 4
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 6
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
    local.get 4
    local.get 5
    i32.store offset=28
    local.get 4
    local.get 6
    i32.store offset=32
    global.get 2
    global.get 2
    i32.load
    i32.const 36
    i32.add
    i32.store
    i32.const 0)
  ;; Function 156
  (func $fn_156 (type 10) (param i32 i64)
    (local i32 i32 i32 i32 i64)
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
      i32.load offset=4
      local.set 3
      local.get 2
      i32.load offset=8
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
        local.set 5
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i64.const 32
        i64.shr_u
        local.tee 6
        i64.const 4294967288
        i64.ne
        local.set 3
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              block  ;; label = @6
                local.get 3
                if  ;; label = @7
                  local.get 6
                  i32.wrap_i64
                  i32.const -1
                  i32.ne
                  br_if 3 (;@4;)
                  local.get 1
                  i32.wrap_i64
                  local.tee 3
                  i32.load offset=16
                  local.tee 2
                  i32.eqz
                  br_if 4 (;@3;)
                  local.get 3
                  local.get 2
                  i32.const 1
                  i32.sub
                  local.tee 2
                  i32.store offset=16
                  local.get 2
                  br_if 3 (;@4;)
                  local.get 3
                  i32.load
                  br_if 3 (;@4;)
                  local.get 3
                  i32.load8_u offset=4
                  i32.const 16
                  i32.and
                  i32.eqz
                  br_if 1 (;@6;)
                  br 3 (;@4;)
                end
                local.get 1
                i32.wrap_i64
                local.tee 3
                i32.load offset=8
                local.tee 2
                i32.const 1073741823
                i32.and
                local.tee 4
                i32.eqz
                br_if 4 (;@2;)
                local.get 3
                local.get 4
                i32.const 1
                i32.sub
                local.tee 4
                local.get 2
                i32.const -1073741824
                i32.and
                i32.or
                i32.store offset=8
                local.get 4
                br_if 2 (;@4;)
                local.get 3
                i32.load
                br_if 2 (;@4;)
              end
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
            local.get 5
            i32.eqz
            i32.or
            if  ;; label = @5
              local.get 2
              local.get 3
              local.get 0
              call_indirect (type 0)
              i32.const 0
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
          i32.const 21938
          i32.const 18527
          i32.const 50696
          i32.const 15918
          call $host_b
          unreachable
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        i32.const 21975
        i32.const 18527
        i32.const 50707
        i32.const 15918
        call $host_b
        unreachable
      end
      return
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
    local.get 3
    i32.store offset=4
    local.get 4
    local.get 2
    i32.store offset=8
    global.get 2
    global.get 2
    i32.load
    i32.const 12
    i32.add
    i32.store)
  ;; Function 157
  (func $fn_157 (type 11) (param i32 i64) (result i32)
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
      i64.load offset=4 align=4
      local.set 1
      local.get 3
      i32.load offset=12
      local.set 4
      local.get 3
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
        local.set 5
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i64.const -4294967296
        i64.lt_u
        if  ;; label = @3
          i32.const 0
          return
        end
        local.get 1
        i32.wrap_i64
        local.tee 4
        i32.load16_u offset=4
        local.tee 3
        i32.const 1024
        i32.and
        i32.eqz
        local.set 2
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=16
          i32.load offset=68
          local.get 4
          i32.load16_u offset=6
          i32.const 24
          i32.mul
          i32.add
          i32.load offset=20
          local.tee 4
          i32.eqz
          br_if 1 (;@2;)
          local.get 4
          i32.load offset=36
          local.tee 4
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 4
          call_indirect (type 11)
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 0
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 3
        i32.const 8
        i32.shr_u
        i32.const 1
        i32.and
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
    local.get 4
    i32.store offset=12
    local.get 2
    local.get 3
    i32.store offset=16
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store
    i32.const 0)
  ;; Function 158
  ;; Direct call path from QTS_RuntimeDumpMemoryUsage
  ;; Direct callers in the API: QTS_RuntimeDumpMemoryUsage
  (func $via_QTS_RuntimeDumpMemoryUsage_158 (type 6) (param i32 i32 i32)
    (local i32 i32)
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
      local.set 1
      local.get 3
      i32.load offset=8
      local.set 2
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
        local.set 4
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 3
        global.set 0
        local.get 3
        local.get 2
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
        i32.const 0
        i32.const 0
        call $fn_560
        drop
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
        local.get 3
        i32.const 16
        i32.add
        global.set 0
      end
      return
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
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store)
  ;; Function 159
  (func $fn_159 (type 14) (param i32 i32 i64) (result i32)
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
      i32.load offset=4
      local.set 1
      local.get 3
      i64.load offset=8 align=4
      local.set 2
      local.get 3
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
        local.set 4
      end
      block (result i32)  ;; label = @2
        loop  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            local.tee 3
            i32.const 8
            i32.sub
            i32.const -17
            i32.lt_u
            local.set 5
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  i32.const 8
                  local.get 3
                  local.get 5
                  select
                  local.tee 3
                  br_table 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 2 (;@5;) 2 (;@5;) 2 (;@5;) 2 (;@5;) 1 (;@6;) 2 (;@5;)
                end
                local.get 2
                i32.wrap_i64
                local.set 3
                i32.const 0
                br 4 (;@2;)
              end
              local.get 2
              i64.const 9221120279990763520
              i64.add
              local.tee 2
              i64.const 52
              i64.shr_u
              i32.wrap_i64
              i32.const 2047
              i32.and
              local.tee 3
              i32.const 1053
              i32.le_u
              if  ;; label = @6
                local.get 2
                f64.reinterpret_i64
                i32.trunc_sat_f64_s
                local.set 3
                i32.const 0
                br 4 (;@2;)
              end
              local.get 3
              i32.const 1106
              i32.gt_u
              if  ;; label = @6
                i32.const 0
                local.set 3
                i32.const 0
                br 4 (;@2;)
              end
              i32.const 0
              local.get 2
              i64.const 4503599627370495
              i64.and
              i64.const 4503599627370496
              i64.or
              local.get 3
              i32.const 1043
              i32.sub
              i64.extend_i32_u
              i64.shl
              i64.const 32
              i64.shr_u
              i32.wrap_i64
              local.tee 3
              i32.sub
              local.get 3
              local.get 2
              i64.const 0
              i64.lt_s
              select
              local.set 3
              i32.const 0
              br 3 (;@2;)
            end
          end
          global.get 1
          i32.eqz
          local.get 4
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 2
            call $fn_135
            i32.const 0
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 2
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.ne
            local.tee 3
            br_if 1 (;@3;)
          end
        end
        global.get 1
        if (result i32)  ;; label = @3
          local.get 0
        else
          i32.const 0
          local.set 3
          i32.const -1
        end
      end
      local.set 0
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.store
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
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store
    i32.const 0)
  ;; Function 160
  (func $fn_160 (type 63) (param i64 i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i64.const -4294967296
      i64.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.wrap_i64
      local.tee 3
      i32.load16_u offset=6
      i32.const 2
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      i32.load8_u offset=5
      i32.const 8
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 3
      i32.load offset=40
      i32.store
      local.get 1
      local.get 3
      i32.load offset=36
      i32.store
      i32.const 1
      local.set 4
    end
    local.get 4)
  ;; Function 161
  (func $fn_161 (type 41) (param i32 i64 i64 i64 i32) (result i32)
    (local i32 i32 i32 i32)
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
      local.tee 5
      i32.load
      local.set 0
      local.get 5
      i64.load offset=12 align=4
      local.set 2
      local.get 5
      i64.load offset=20 align=4
      local.set 3
      local.get 5
      i32.load offset=28
      local.set 4
      local.get 5
      i32.load offset=32
      local.set 6
      local.get 5
      i32.load offset=36
      local.set 8
      local.get 5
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
        local.set 7
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 2
        call $fn_50
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 6
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 2
        call $fn_20
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.const 2
      i32.eq
      local.get 8
      local.get 6
      i32.eqz
      global.get 1
      select
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        local.get 7
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 3
          call $fn_20
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i32.const -1
          return
        end
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.const 3
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 6
        local.get 3
        local.get 4
        call $fn_31
        i32.const 3
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 4
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.const 4
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 6
        call $fn_26
        i32.const 4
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
        return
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
    i64.store offset=4 align=4
    local.get 5
    local.get 2
    i64.store offset=12 align=4
    local.get 5
    local.get 3
    i64.store offset=20 align=4
    local.get 5
    local.get 4
    i32.store offset=28
    local.get 5
    local.get 6
    i32.store offset=32
    local.get 5
    local.get 8
    i32.store offset=36
    global.get 2
    global.get 2
    i32.load
    i32.const 40
    i32.add
    i32.store
    i32.const 0)
  ;; Function 162
  (func $fn_162 (type 42) (param i32 i64 i32 i64 i64 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 76
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 7
      i32.load
      local.set 0
      local.get 7
      i32.load offset=12
      local.set 2
      local.get 7
      i64.load offset=16 align=4
      local.set 3
      local.get 7
      i64.load offset=24 align=4
      local.set 4
      local.get 7
      i32.load offset=32
      local.set 5
      local.get 7
      i32.load offset=36
      local.set 6
      local.get 7
      i32.load offset=40
      local.set 9
      local.get 7
      i32.load offset=44
      local.set 10
      local.get 7
      i32.load offset=48
      local.set 11
      local.get 7
      i32.load offset=52
      local.set 12
      local.get 7
      i32.load offset=56
      local.set 13
      local.get 7
      i64.load offset=60 align=4
      local.set 16
      local.get 7
      i32.load offset=68
      local.set 14
      local.get 7
      i32.load offset=72
      local.set 15
      local.get 7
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
        local.set 8
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block (result i32)  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      global.get 0
                      i32.const 48
                      i32.sub
                      local.tee 12
                      global.set 0
                      local.get 4
                      i64.const 32
                      i64.shr_u
                      local.tee 16
                      i64.const 4294967295
                      i64.ne
                      local.set 6
                    end
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 6
                        global.get 1
                        i32.const 2
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 1
                            i64.const -4294967296
                            i64.ge_u
                            local.tee 6
                            if  ;; label = @13
                              local.get 1
                              i32.wrap_i64
                              local.set 10
                              br 3 (;@10;)
                            end
                            local.get 16
                            i32.wrap_i64
                            i32.const 2
                            i32.sub
                            local.set 6
                          end
                          block  ;; label = @12
                            block  ;; label = @13
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                block  ;; label = @15
                                  local.get 6
                                  br_table 0 (;@15;) 2 (;@13;) 3 (;@12;)
                                end
                              end
                              global.get 1
                              i32.eqz
                              local.get 8
                              i32.eqz
                              i32.or
                              if  ;; label = @14
                                local.get 0
                                local.get 3
                                call $fn_20
                                i32.const 0
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                              end
                              global.get 1
                              i32.eqz
                              local.get 8
                              i32.const 1
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 0
                                local.get 2
                                i32.const 12203
                                call $fn_149
                                i32.const 1
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                              end
                              global.get 1
                              i32.eqz
                              br_if 10 (;@3;)
                            end
                            global.get 1
                            i32.eqz
                            local.get 8
                            i32.const 2
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              local.get 3
                              call $fn_20
                              i32.const 2
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                            end
                            global.get 1
                            i32.eqz
                            local.get 8
                            i32.const 3
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              local.get 2
                              i32.const 18038
                              call $fn_149
                              i32.const 3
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
                            local.get 0
                            local.get 1
                            call $fn_539
                            local.tee 16
                            i32.wrap_i64
                            local.set 10
                            br 2 (;@10;)
                          end
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 1
                          i32.wrap_i64
                          local.tee 10
                          local.get 4
                          i32.wrap_i64
                          local.tee 11
                          i32.ne
                          local.tee 6
                          br_if 2 (;@9;)
                        end
                        block  ;; label = @11
                          block  ;; label = @12
                            loop  ;; label = @13
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 10
                                i32.load offset=20
                                local.tee 6
                                i32.const 48
                                i32.add
                                local.set 14
                                local.get 6
                                i32.load offset=24
                                local.get 2
                                i32.and
                                i32.const -1
                                i32.xor
                                i32.const 2
                                i32.shl
                                local.get 6
                                i32.add
                                i32.load
                                local.set 6
                                loop  ;; label = @15
                                  local.get 6
                                  i32.eqz
                                  local.tee 9
                                  br_if 4 (;@11;)
                                  local.get 14
                                  local.get 6
                                  i32.const 1
                                  i32.sub
                                  i32.const 3
                                  i32.shl
                                  local.tee 6
                                  i32.add
                                  local.tee 13
                                  i32.load offset=4
                                  local.get 2
                                  i32.ne
                                  if  ;; label = @16
                                    local.get 13
                                    i32.load
                                    i32.const 67108863
                                    i32.and
                                    local.set 6
                                    br 1 (;@15;)
                                  end
                                end
                                local.get 13
                                i32.load
                                local.tee 14
                                i32.const -402653184
                                i32.and
                                i32.const 134217728
                                i32.eq
                                local.set 9
                                local.get 10
                                i32.load offset=24
                                local.get 6
                                i32.add
                                local.set 6
                              end
                              local.get 9
                              global.get 1
                              i32.const 2
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                global.get 1
                                i32.eqz
                                local.get 8
                                i32.const 4
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 6
                                  local.get 3
                                  call $fn_34
                                  i32.const 4
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                end
                                global.get 1
                                i32.eqz
                                br_if 9 (;@5;)
                              end
                              block  ;; label = @14
                                local.get 9
                                local.get 14
                                i32.const 536870912
                                i32.and
                                global.get 1
                                select
                                local.tee 9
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
                                    i32.const 2
                                    i32.ne
                                    local.tee 6
                                    br_if 2 (;@14;)
                                    local.get 2
                                    i32.const 50
                                    i32.ne
                                    local.tee 2
                                    br_if 4 (;@12;)
                                  end
                                  global.get 1
                                  i32.eqz
                                  local.get 8
                                  i32.const 5
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    local.get 0
                                    local.get 11
                                    local.get 3
                                    local.get 5
                                    call $fn_726
                                    i32.const 5
                                    global.get 1
                                    i32.const 1
                                    i32.eq
                                    br_if 15 (;@1;)
                                    drop
                                    local.set 6
                                  end
                                  global.get 1
                                  i32.eqz
                                  br_if 13 (;@2;)
                                end
                                local.get 9
                                local.get 14
                                i32.const 30
                                i32.shr_u
                                i32.const 1
                                i32.sub
                                global.get 1
                                select
                                local.set 9
                                block  ;; label = @15
                                  block  ;; label = @16
                                    global.get 1
                                    i32.eqz
                                    if  ;; label = @17
                                      block  ;; label = @18
                                        local.get 9
                                        br_table 0 (;@18;) 2 (;@16;) 3 (;@15;) 11 (;@7;)
                                      end
                                      local.get 6
                                      i32.load offset=4
                                      local.set 2
                                    end
                                    global.get 1
                                    i32.eqz
                                    local.get 8
                                    i32.const 6
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      local.get 0
                                      local.get 2
                                      local.get 4
                                      local.get 3
                                      local.get 5
                                      call $fn_526
                                      i32.const 6
                                      global.get 1
                                      i32.const 1
                                      i32.eq
                                      br_if 16 (;@1;)
                                      drop
                                      local.set 6
                                    end
                                    global.get 1
                                    i32.eqz
                                    br_if 14 (;@2;)
                                  end
                                  global.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 11
                                    i32.load16_u offset=6
                                    i32.const 11
                                    i32.eq
                                    br_if 9 (;@7;)
                                    local.get 6
                                    i32.load
                                    local.tee 6
                                    i32.load8_u offset=7
                                    local.tee 9
                                    br_if 9 (;@7;)
                                    local.get 6
                                    i32.load offset=16
                                    local.set 2
                                  end
                                  global.get 1
                                  i32.eqz
                                  local.get 8
                                  i32.const 7
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    local.get 0
                                    local.get 2
                                    local.get 3
                                    call $fn_34
                                    i32.const 7
                                    global.get 1
                                    i32.const 1
                                    i32.eq
                                    br_if 15 (;@1;)
                                    drop
                                  end
                                  global.get 1
                                  i32.eqz
                                  br_if 10 (;@5;)
                                end
                                global.get 1
                                i32.eqz
                                local.get 8
                                i32.const 8
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 11
                                  local.get 2
                                  local.get 6
                                  local.get 13
                                  call $fn_251
                                  i32.const 8
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                  local.set 6
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 6
                                  i32.eqz
                                  local.tee 6
                                  br_if 2 (;@13;)
                                  br 11 (;@4;)
                                end
                              end
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              i32.const 19156
                              i32.const 18527
                              i32.const 9294
                              i32.const 12556
                              call $host_b
                              unreachable
                            end
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            i32.const 12808
                            i32.const 18527
                            i32.const 9295
                            i32.const 12556
                            call $host_b
                            unreachable
                          end
                        end
                        i32.const 0
                        global.get 1
                        i32.eqz
                        br_if 2 (;@8;)
                        drop
                      end
                      i32.const 1
                      global.get 1
                      i32.eqz
                      br_if 1 (;@8;)
                      drop
                    end
                    local.get 6
                    i32.const 2
                    global.get 1
                    select
                  end
                  local.set 6
                  loop  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                block  ;; label = @15
                                  local.get 6
                                  br_table 0 (;@15;) 2 (;@13;) 3 (;@12;)
                                end
                                local.get 10
                                i32.load16_u offset=4
                                local.tee 6
                                i32.const 1024
                                i32.and
                                i32.eqz
                                local.set 9
                              end
                              block  ;; label = @14
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 9
                                  br_if 1 (;@14;)
                                  local.get 6
                                  i32.const 2048
                                  i32.and
                                  local.set 6
                                end
                                block  ;; label = @15
                                  local.get 6
                                  global.get 1
                                  i32.const 2
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    local.get 6
                                    local.get 2
                                    i32.const 0
                                    i32.lt_s
                                    global.get 1
                                    select
                                    local.tee 6
                                    global.get 1
                                    i32.const 2
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      global.get 1
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 2
                                        i32.const 2147483647
                                        i32.and
                                        local.tee 6
                                        local.get 10
                                        i32.load offset=40
                                        i32.ge_u
                                        local.tee 9
                                        br_if 3 (;@15;)
                                        local.get 10
                                        local.get 11
                                        i32.ne
                                        local.tee 9
                                        br_if 7 (;@11;)
                                        local.get 6
                                        i64.extend_i32_u
                                        local.set 1
                                      end
                                      global.get 1
                                      i32.eqz
                                      local.get 8
                                      i32.const 9
                                      i32.eq
                                      i32.or
                                      if  ;; label = @18
                                        local.get 0
                                        local.get 4
                                        local.get 1
                                        local.get 3
                                        local.get 5
                                        call $fn_249
                                        i32.const 9
                                        global.get 1
                                        i32.const 1
                                        i32.eq
                                        br_if 17 (;@1;)
                                        drop
                                        local.set 6
                                      end
                                      global.get 1
                                      i32.eqz
                                      br_if 15 (;@2;)
                                    end
                                    global.get 1
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 10
                                      i32.load16_u offset=6
                                      i32.const 21
                                      i32.sub
                                      i32.const 65535
                                      i32.and
                                      i32.const 11
                                      i32.gt_u
                                      local.tee 6
                                      br_if 3 (;@14;)
                                    end
                                    global.get 1
                                    i32.eqz
                                    local.get 8
                                    i32.const 10
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      local.get 0
                                      local.get 2
                                      call $fn_427
                                      i32.const 10
                                      global.get 1
                                      i32.const 1
                                      i32.eq
                                      br_if 16 (;@1;)
                                      drop
                                      local.set 13
                                    end
                                    global.get 1
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 13
                                      i32.eqz
                                      local.tee 6
                                      br_if 3 (;@14;)
                                      i32.const -1
                                      local.set 6
                                      local.get 13
                                      i32.const 0
                                      i32.lt_s
                                      local.tee 2
                                      br_if 7 (;@10;)
                                      br 11 (;@6;)
                                    end
                                  end
                                  global.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 0
                                    i32.load offset=16
                                    i32.load offset=68
                                    local.get 10
                                    i32.load16_u offset=6
                                    i32.const 24
                                    i32.mul
                                    i32.add
                                    i32.load offset=20
                                    local.tee 6
                                    i32.eqz
                                    local.tee 9
                                    br_if 2 (;@14;)
                                    local.get 6
                                    i32.load offset=24
                                    local.set 13
                                  end
                                  local.get 13
                                  global.get 1
                                  i32.const 2
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    global.get 1
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 10
                                      local.get 10
                                      i32.load
                                      i32.const 1
                                      i32.add
                                      local.tee 6
                                      i32.store
                                      local.get 10
                                      i64.extend_i32_u
                                      i64.const -4294967296
                                      i64.or
                                      local.set 1
                                    end
                                    global.get 1
                                    i32.eqz
                                    local.get 8
                                    i32.const 11
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      local.get 0
                                      local.get 1
                                      local.get 2
                                      local.get 3
                                      local.get 4
                                      local.get 5
                                      local.get 13
                                      call_indirect (type 42)
                                      i32.const 11
                                      global.get 1
                                      i32.const 1
                                      i32.eq
                                      br_if 16 (;@1;)
                                      drop
                                      local.set 6
                                    end
                                    global.get 1
                                    i32.eqz
                                    local.get 8
                                    i32.const 12
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      local.get 0
                                      local.get 1
                                      call $fn_20
                                      i32.const 12
                                      global.get 1
                                      i32.const 1
                                      i32.eq
                                      br_if 16 (;@1;)
                                      drop
                                    end
                                    global.get 1
                                    i32.eqz
                                    br_if 6 (;@10;)
                                  end
                                  global.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 6
                                    i32.load
                                    local.tee 6
                                    i32.eqz
                                    local.tee 9
                                    br_if 2 (;@14;)
                                    local.get 10
                                    local.get 10
                                    i32.load
                                    i32.const 1
                                    i32.add
                                    i32.store
                                    local.get 10
                                    i64.extend_i32_u
                                    i64.const -4294967296
                                    i64.or
                                    local.set 16
                                    local.get 12
                                    i32.const 16
                                    i32.add
                                    local.set 9
                                  end
                                  global.get 1
                                  i32.eqz
                                  local.get 8
                                  i32.const 13
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    local.get 0
                                    local.get 9
                                    local.get 16
                                    local.get 2
                                    local.get 6
                                    call_indirect (type 24)
                                    i32.const 13
                                    global.get 1
                                    i32.const 1
                                    i32.eq
                                    br_if 15 (;@1;)
                                    drop
                                    local.set 6
                                  end
                                  global.get 1
                                  i32.eqz
                                  local.get 8
                                  i32.const 14
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    local.get 0
                                    local.get 16
                                    call $fn_20
                                    i32.const 14
                                    global.get 1
                                    i32.const 1
                                    i32.eq
                                    br_if 15 (;@1;)
                                    drop
                                  end
                                  global.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 6
                                    i32.const 0
                                    i32.lt_s
                                    local.tee 9
                                    br_if 6 (;@10;)
                                    local.get 6
                                    i32.eqz
                                    local.tee 6
                                    br_if 2 (;@14;)
                                    local.get 12
                                    i32.load8_u offset=16
                                    i32.const 16
                                    i32.and
                                    local.set 6
                                  end
                                  local.get 6
                                  global.get 1
                                  i32.const 2
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    global.get 1
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 12
                                      i64.load offset=40
                                      local.tee 1
                                      i32.wrap_i64
                                      local.tee 6
                                      i32.const 0
                                      local.get 1
                                      i64.const -4294967296
                                      i64.and
                                      local.tee 1
                                      i64.const 12884901888
                                      i64.ne
                                      select
                                      local.set 2
                                    end
                                    global.get 1
                                    i32.eqz
                                    local.get 8
                                    i32.const 15
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      local.get 0
                                      local.get 2
                                      local.get 4
                                      local.get 3
                                      local.get 5
                                      call $fn_526
                                      i32.const 15
                                      global.get 1
                                      i32.const 1
                                      i32.eq
                                      br_if 16 (;@1;)
                                      drop
                                      local.set 6
                                    end
                                    global.get 1
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 12
                                      i64.load offset=32
                                      local.set 1
                                    end
                                    global.get 1
                                    i32.eqz
                                    local.get 8
                                    i32.const 16
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      local.get 0
                                      local.get 1
                                      call $fn_20
                                      i32.const 16
                                      global.get 1
                                      i32.const 1
                                      i32.eq
                                      br_if 16 (;@1;)
                                      drop
                                    end
                                    global.get 1
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 12
                                      i64.load offset=40
                                      local.set 1
                                    end
                                    global.get 1
                                    i32.eqz
                                    local.get 8
                                    i32.const 17
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      local.get 0
                                      local.get 1
                                      call $fn_20
                                      i32.const 17
                                      global.get 1
                                      i32.const 1
                                      i32.eq
                                      br_if 16 (;@1;)
                                      drop
                                    end
                                    global.get 1
                                    i32.eqz
                                    br_if 14 (;@2;)
                                  end
                                  global.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 12
                                    i64.load offset=24
                                    local.set 16
                                  end
                                  global.get 1
                                  i32.eqz
                                  local.get 8
                                  i32.const 18
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    local.get 0
                                    local.get 16
                                    call $fn_20
                                    i32.const 18
                                    global.get 1
                                    i32.const 1
                                    i32.eq
                                    br_if 15 (;@1;)
                                    drop
                                  end
                                  global.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 12
                                    i32.load8_u offset=16
                                    i32.const 2
                                    i32.and
                                    i32.eqz
                                    local.tee 6
                                    br_if 9 (;@7;)
                                    local.get 10
                                    local.get 11
                                    i32.ne
                                    local.tee 6
                                    br_if 5 (;@11;)
                                  end
                                  global.get 1
                                  i32.eqz
                                  local.get 8
                                  i32.const 19
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    local.get 0
                                    local.get 4
                                    local.get 2
                                    local.get 3
                                    i64.const 12884901888
                                    i64.const 12884901888
                                    i32.const 8192
                                    call $fn_121
                                    i32.const 19
                                    global.get 1
                                    i32.const 1
                                    i32.eq
                                    br_if 15 (;@1;)
                                    drop
                                    local.set 6
                                  end
                                  global.get 1
                                  i32.eqz
                                  br_if 5 (;@10;)
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 10
                                  i32.load16_u offset=6
                                  i32.const 21
                                  i32.sub
                                  i32.const 65535
                                  i32.and
                                  i32.const 12
                                  i32.lt_u
                                  local.tee 6
                                  br_if 9 (;@6;)
                                end
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 10
                                i32.load offset=20
                                i32.load offset=44
                                local.set 10
                                i32.const 1
                                local.set 6
                                br 6 (;@8;)
                              end
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 10
                              i32.eqz
                              local.tee 6
                              br_if 2 (;@11;)
                              i32.const 2
                              local.set 6
                              br 5 (;@8;)
                            end
                          end
                          loop  ;; label = @12
                            block  ;; label = @13
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 10
                                i32.load offset=20
                                local.tee 6
                                i32.const 48
                                i32.add
                                local.set 13
                                local.get 6
                                i32.load offset=24
                                local.get 2
                                i32.and
                                i32.const -1
                                i32.xor
                                i32.const 2
                                i32.shl
                                local.get 6
                                i32.add
                                i32.load
                                local.set 6
                                loop  ;; label = @15
                                  local.get 6
                                  i32.eqz
                                  local.tee 9
                                  br_if 6 (;@9;)
                                  local.get 6
                                  i32.const 1
                                  i32.sub
                                  i32.const 3
                                  i32.shl
                                  local.tee 14
                                  local.get 13
                                  i32.add
                                  local.tee 6
                                  i32.load offset=4
                                  local.get 2
                                  i32.ne
                                  if  ;; label = @16
                                    local.get 6
                                    i32.load
                                    i32.const 67108863
                                    i32.and
                                    local.set 6
                                    br 1 (;@15;)
                                  end
                                end
                                local.get 14
                                local.get 10
                                i32.load offset=24
                                i32.add
                                local.set 13
                                local.get 6
                                i32.load
                                local.tee 14
                                i32.const 26
                                i32.shr_u
                                i32.const 48
                                i32.and
                                local.tee 15
                                i32.const 48
                                i32.ne
                                local.set 9
                              end
                              local.get 9
                              global.get 1
                              i32.const 2
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 15
                                  i32.const 16
                                  i32.ne
                                  local.tee 6
                                  br_if 2 (;@13;)
                                  local.get 13
                                  i32.load offset=4
                                  local.set 2
                                end
                                global.get 1
                                i32.eqz
                                local.get 8
                                i32.const 20
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 2
                                  local.get 4
                                  local.get 3
                                  local.get 5
                                  call $fn_526
                                  i32.const 20
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                  local.set 6
                                end
                                global.get 1
                                i32.eqz
                                br_if 12 (;@2;)
                              end
                              global.get 1
                              i32.eqz
                              local.get 8
                              i32.const 21
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 0
                                local.get 10
                                local.get 2
                                local.get 13
                                local.get 6
                                call $fn_251
                                i32.const 21
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                                local.set 6
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 6
                                br_if 11 (;@3;)
                                br 2 (;@12;)
                              end
                            end
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 14
                            i32.const 134217728
                            i32.and
                            i32.eqz
                            local.tee 6
                            br_if 5 (;@7;)
                          end
                        end
                        local.get 6
                        local.get 11
                        i32.eqz
                        global.get 1
                        select
                        local.tee 6
                        global.get 1
                        i32.const 2
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          global.get 1
                          i32.eqz
                          local.get 8
                          i32.const 22
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 3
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
                          local.get 8
                          i32.const 23
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 5
                            i32.const 6686
                            call $fn_136
                            i32.const 23
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                            local.set 6
                          end
                          global.get 1
                          i32.eqz
                          br_if 9 (;@2;)
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 11
                          i32.load16_u offset=4
                          local.tee 6
                          i32.const 256
                          i32.and
                          i32.eqz
                          local.set 9
                        end
                        local.get 9
                        global.get 1
                        i32.const 2
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          global.get 1
                          i32.eqz
                          local.get 8
                          i32.const 24
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 3
                            call $fn_20
                            i32.const 24
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                          end
                          global.get 1
                          i32.eqz
                          local.get 8
                          i32.const 25
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 5
                            i32.const 15456
                            call $fn_136
                            i32.const 25
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                            local.set 6
                          end
                          global.get 1
                          i32.eqz
                          br_if 9 (;@2;)
                        end
                        block  ;; label = @11
                          local.get 9
                          local.get 11
                          local.get 1
                          i32.wrap_i64
                          i32.eq
                          global.get 1
                          select
                          local.tee 9
                          global.get 1
                          i32.const 2
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 11
                              i32.load16_u offset=6
                              local.set 10
                              local.get 6
                              i32.const 1024
                              i32.and
                              local.set 9
                            end
                            local.get 9
                            global.get 1
                            i32.const 2
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 6
                                i32.const 2048
                                i32.and
                                i32.eqz
                                local.get 2
                                i32.const 0
                                i32.ge_s
                                i32.or
                                local.tee 9
                                local.get 10
                                i32.const 2
                                i32.ne
                                i32.or
                                local.tee 6
                                br_if 3 (;@11;)
                                local.get 11
                                i32.load offset=40
                                local.tee 9
                                local.get 2
                                i32.const 2147483647
                                i32.and
                                i32.ne
                                local.tee 6
                                br_if 3 (;@11;)
                              end
                              global.get 1
                              i32.eqz
                              local.get 8
                              i32.const 26
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 0
                                local.get 11
                                local.get 3
                                local.get 5
                                call $fn_525
                                i32.const 26
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                                local.set 6
                              end
                              global.get 1
                              i32.eqz
                              br_if 11 (;@2;)
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 10
                              i32.const 49
                              i32.eq
                              local.tee 6
                              br_if 2 (;@11;)
                            end
                            global.get 1
                            i32.eqz
                            local.get 8
                            i32.const 27
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              local.get 11
                              local.get 2
                              i32.const 7
                              call $fn_127
                              i32.const 27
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
                              local.get 2
                              local.get 3
                              i64.store
                              br 8 (;@5;)
                            end
                          end
                          local.get 6
                          local.get 12
                          i32.const 16
                          i32.add
                          global.get 1
                          select
                          local.set 6
                          global.get 1
                          i32.eqz
                          local.get 8
                          i32.const 28
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 6
                            local.get 11
                            local.get 2
                            call $fn_75
                            i32.const 28
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                            local.set 6
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 6
                            i32.const 0
                            i32.lt_s
                            local.tee 9
                            br_if 2 (;@10;)
                            local.get 6
                            i32.eqz
                            local.tee 6
                            br_if 1 (;@11;)
                            local.get 12
                            i32.load8_u offset=16
                            i32.const 16
                            i32.and
                            local.set 6
                          end
                          local.get 6
                          global.get 1
                          i32.const 2
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 12
                              i64.load offset=32
                              local.set 1
                            end
                            global.get 1
                            i32.eqz
                            local.get 8
                            i32.const 29
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              local.get 1
                              call $fn_20
                              i32.const 29
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 12
                              i64.load offset=40
                              local.set 1
                            end
                            global.get 1
                            i32.eqz
                            local.get 8
                            i32.const 30
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              local.get 1
                              call $fn_20
                              i32.const 30
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                            end
                            global.get 1
                            i32.eqz
                            local.get 8
                            i32.const 31
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              local.get 3
                              call $fn_20
                              i32.const 31
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                            end
                            global.get 1
                            i32.eqz
                            local.get 8
                            i32.const 32
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              local.get 5
                              i32.const 11876
                              call $fn_136
                              i32.const 32
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                              local.set 6
                            end
                            global.get 1
                            i32.eqz
                            br_if 10 (;@2;)
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 12
                            i64.load offset=24
                            local.set 1
                          end
                          global.get 1
                          i32.eqz
                          local.get 8
                          i32.const 33
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 1
                            call $fn_20
                            i32.const 33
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
                            i32.load8_u offset=16
                            i32.const 2
                            i32.and
                            i32.eqz
                            local.tee 6
                            br_if 5 (;@7;)
                            local.get 11
                            i32.load16_u offset=6
                            i32.const 11
                            i32.eq
                            local.tee 6
                            br_if 5 (;@7;)
                          end
                          global.get 1
                          i32.eqz
                          local.get 8
                          i32.const 34
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 4
                            local.get 2
                            local.get 3
                            i64.const 12884901888
                            i64.const 12884901888
                            i32.const 8192
                            call $fn_121
                            i32.const 34
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                            local.set 6
                          end
                          global.get 1
                          i32.eqz
                          br_if 1 (;@10;)
                        end
                        local.get 5
                        local.get 5
                        i32.const 9991
                        i32.or
                        global.get 1
                        select
                        local.set 5
                        global.get 1
                        i32.eqz
                        local.get 8
                        i32.const 35
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 11
                          local.get 2
                          local.get 3
                          i64.const 12884901888
                          i64.const 12884901888
                          local.get 5
                          call $fn_725
                          i32.const 35
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                          local.set 6
                        end
                      end
                      global.get 1
                      i32.eqz
                      local.get 8
                      i32.const 36
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 3
                        call $fn_20
                        i32.const 36
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                      global.get 1
                      i32.eqz
                      br_if 7 (;@2;)
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      i32.const 0
                      local.set 6
                      br 1 (;@8;)
                    end
                  end
                end
                global.get 1
                i32.eqz
                local.get 8
                i32.const 37
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 3
                  call $fn_20
                  i32.const 37
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                local.get 8
                i32.const 38
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 5
                  local.get 2
                  call $fn_417
                  i32.const 38
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 6
                end
                global.get 1
                i32.eqz
                br_if 4 (;@2;)
              end
              local.get 2
              local.get 10
              local.get 11
              i32.eq
              global.get 1
              select
              local.tee 2
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 10
                  i32.load16_u offset=6
                  i32.const 65534
                  i32.and
                  i32.const 28
                  i32.eq
                  local.set 2
                end
                local.get 2
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 2
                  local.get 12
                  i32.const 8
                  i32.add
                  global.get 1
                  select
                  local.set 2
                  global.get 1
                  i32.eqz
                  local.get 8
                  i32.const 39
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 2
                    local.get 3
                    call $fn_524
                    i32.const 39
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
                    i32.eqz
                    local.tee 0
                    br_if 3 (;@5;)
                    br 5 (;@3;)
                  end
                end
                global.get 1
                i32.eqz
                local.get 8
                i32.const 40
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 3
                  call $fn_135
                  i32.const 40
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 1
                end
                global.get 1
                i32.eqz
                local.get 8
                i32.const 41
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  call $fn_20
                  i32.const 41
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
                  i64.const -4294967296
                  i64.and
                  i64.const 25769803776
                  i64.eq
                  local.tee 0
                  br_if 4 (;@3;)
                  br 2 (;@5;)
                end
              end
              global.get 1
              i32.eqz
              local.get 8
              i32.const 42
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 3
                call $fn_20
                i32.const 42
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
              i32.const 1
              local.set 6
              br 3 (;@2;)
            end
          end
          global.get 1
          i32.eqz
          local.get 8
          i32.const 43
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 3
            call $fn_20
            i32.const 43
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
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
        local.get 12
        i32.const 48
        i32.add
        global.set 0
        local.get 6
        return
      end
      unreachable
    end
    local.set 7
    global.get 2
    i32.load
    local.get 7
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 7
    local.get 0
    i32.store
    local.get 7
    local.get 1
    i64.store offset=4 align=4
    local.get 7
    local.get 2
    i32.store offset=12
    local.get 7
    local.get 3
    i64.store offset=16 align=4
    local.get 7
    local.get 4
    i64.store offset=24 align=4
    local.get 7
    local.get 5
    i32.store offset=32
    local.get 7
    local.get 6
    i32.store offset=36
    local.get 7
    local.get 9
    i32.store offset=40
    local.get 7
    local.get 10
    i32.store offset=44
    local.get 7
    local.get 11
    i32.store offset=48
    local.get 7
    local.get 12
    i32.store offset=52
    local.get 7
    local.get 13
    i32.store offset=56
    local.get 7
    local.get 16
    i64.store offset=60 align=4
    local.get 7
    local.get 14
    i32.store offset=68
    local.get 7
    local.get 15
    i32.store offset=72
    global.get 2
    global.get 2
    i32.load
    i32.const 76
    i32.add
    i32.store
    i32.const 0)
  ;; Function 163
  ;; Direct callers in the API: QTS_IsEqual
  (func $fn_163 (type 39) (param i32 i64 i64 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 f64 f64)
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
      local.tee 5
      i32.load
      local.set 0
      local.get 5
      i64.load offset=4 align=4
      local.set 1
      local.get 5
      i64.load offset=12 align=4
      local.set 2
      local.get 5
      i32.load offset=20
      local.set 4
      local.get 5
      i32.load offset=24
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
        local.set 8
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 32
        i32.sub
        local.tee 5
        global.set 0
        local.get 2
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.tee 4
        i32.const 8
        i32.sub
        i32.const -17
        i32.lt_u
        local.set 6
        i32.const 8
        local.get 4
        local.get 6
        select
        local.set 6
        local.get 1
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.tee 7
        i32.const 8
        i32.sub
        i32.const -17
        i32.lt_u
        local.set 9
        i32.const 8
        local.get 7
        local.get 9
        select
        local.tee 7
        i32.const 9
        i32.add
        local.set 9
        i32.const 0
        local.set 4
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block (result f64)  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 9
                              br_table 8 (;@5;) 3 (;@10;) 2 (;@11;) 2 (;@11;) 9 (;@4;) 9 (;@4;) 9 (;@4;) 9 (;@4;) 4 (;@9;) 5 (;@8;) 0 (;@13;) 1 (;@12;) 1 (;@12;) 9 (;@4;) 9 (;@4;) 9 (;@4;) 8 (;@5;) 6 (;@7;) 9 (;@4;)
                            end
                            local.get 6
                            i32.const 1
                            i32.ne
                            br_if 8 (;@4;)
                            local.get 1
                            i32.wrap_i64
                            local.get 2
                            i32.wrap_i64
                            i32.eq
                            local.set 4
                            br 10 (;@2;)
                          end
                          local.get 6
                          local.get 7
                          i32.eq
                          local.set 4
                          br 7 (;@4;)
                        end
                        local.get 6
                        i32.const 5
                        i32.add
                        i32.const -2
                        i32.lt_u
                        br_if 6 (;@4;)
                        local.get 7
                        i32.const -7
                        i32.ne
                        local.get 6
                        i32.const -7
                        i32.ne
                        i32.or
                        i32.eqz
                        if  ;; label = @11
                          local.get 1
                          i32.wrap_i64
                          local.get 2
                          i32.wrap_i64
                          call $fn_710
                          local.set 4
                          br 7 (;@4;)
                        end
                        local.get 1
                        local.get 2
                        i32.const 1
                        call $fn_714
                        i32.eqz
                        local.set 4
                        br 6 (;@4;)
                      end
                      local.get 1
                      i32.wrap_i64
                      local.get 2
                      i32.wrap_i64
                      i32.eq
                      local.get 6
                      i32.const -8
                      i32.eq
                      i32.and
                      local.set 4
                      br 5 (;@4;)
                    end
                    local.get 6
                    i32.const -1
                    i32.ne
                    br_if 4 (;@4;)
                    local.get 1
                    i32.wrap_i64
                    local.get 2
                    i32.wrap_i64
                    i32.eq
                    local.set 4
                    br 4 (;@4;)
                  end
                  local.get 1
                  i32.wrap_i64
                  f64.convert_i32_s
                  local.set 10
                  local.get 6
                  i32.const 8
                  i32.ne
                  if  ;; label = @8
                    local.get 6
                    br_if 4 (;@4;)
                    local.get 2
                    i32.wrap_i64
                    f64.convert_i32_s
                    br 2 (;@6;)
                  end
                  local.get 2
                  i64.const 9221120279990763520
                  i64.add
                  f64.reinterpret_i64
                  br 1 (;@6;)
                end
                local.get 1
                i64.const 9221120279990763520
                i64.add
                f64.reinterpret_i64
                local.set 10
                local.get 6
                if  ;; label = @7
                  local.get 6
                  i32.const 8
                  i32.ne
                  br_if 3 (;@4;)
                  local.get 2
                  i64.const 9221120279990763520
                  i64.add
                  f64.reinterpret_i64
                  br 1 (;@6;)
                end
                local.get 2
                i32.wrap_i64
                f64.convert_i32_s
              end
              local.set 11
              block  ;; label = @6
                local.get 3
                if  ;; label = @7
                  local.get 10
                  i64.reinterpret_f64
                  local.tee 1
                  i64.const 9223372036854775807
                  i64.and
                  i64.const 9218868437227405313
                  i64.ge_u
                  if  ;; label = @8
                    local.get 11
                    i64.reinterpret_f64
                    i64.const 9223372036854775807
                    i64.and
                    i64.const 9218868437227405312
                    i64.gt_u
                    local.set 4
                    br 6 (;@2;)
                  end
                  local.get 11
                  i64.reinterpret_f64
                  local.tee 2
                  i64.const 9223372036854775807
                  i64.and
                  i64.const 9218868437227405312
                  i64.gt_u
                  br_if 5 (;@2;)
                  local.get 3
                  i32.const 2
                  i32.ne
                  br_if 1 (;@6;)
                end
                local.get 10
                local.get 11
                f64.eq
                local.set 4
                br 4 (;@2;)
              end
              local.get 1
              local.get 2
              i64.eq
              local.set 4
              br 3 (;@2;)
            end
            local.get 6
            i32.const 7
            i32.ne
            local.get 6
            i32.const -9
            i32.ne
            i32.and
            br_if 0 (;@4;)
            local.get 1
            i32.wrap_i64
            local.set 4
            local.get 2
            i32.wrap_i64
            local.set 3
            local.get 1
            i64.const -4294967296
            i64.and
            i64.const 30064771072
            i64.eq
            if (result i32)  ;; label = @5
              local.get 5
              local.get 4
              i32.store offset=24
              local.get 5
              i64.const 4294967296
              i64.store offset=16 align=4
              local.get 5
              i32.const 16
              i32.add
            else
              local.get 4
            end
            local.get 2
            i64.const -4294967296
            i64.and
            i64.const 30064771072
            i64.eq
            if (result i32)  ;; label = @5
              local.get 5
              local.get 3
              i32.store offset=8
              local.get 5
              i64.const 4294967296
              i64.store align=4
              local.get 5
            else
              local.get 3
            end
            call $fn_709
            i32.eqz
            local.set 4
          end
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_20
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 2
          call $fn_20
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 5
        i32.const 32
        i32.add
        global.set 0
        local.get 4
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
    local.get 3
    local.get 2
    i64.store offset=12 align=4
    local.get 3
    local.get 4
    i32.store offset=20
    local.get 3
    local.get 5
    i32.store offset=24
    global.get 2
    global.get 2
    i32.load
    i32.const 28
    i32.add
    i32.store
    i32.const 0)
  ;; Function 164
  ;; Direct callers in the API: QTS_GetPropNumber
  (func $fn_164 (type 17) (param i32 i64 i32) (result i64)
    (local i64 i64 i32 i32)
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
      i64.load offset=12 align=4
      local.set 3
      local.get 5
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
        local.get 1
        local.set 3
        local.get 2
        i32.const 0
        i32.ge_s
        if (result i64)  ;; label = @3
          local.get 2
          i64.extend_i32_u
        else
          local.get 2
          f64.convert_i32_u
          i64.reinterpret_f64
          local.tee 1
          i64.const 9218868437227405312
          i64.gt_u
          local.set 2
          i64.const -42949672960
          local.get 1
          i64.const 9221120279990763520
          i64.sub
          local.get 2
          select
        end
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 3
        local.get 1
        call $fn_81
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
    local.get 2
    local.get 3
    i64.store offset=12 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store
    i64.const 0)
  ;; Function 165
  (func $fn_165 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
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
      i32.load offset=4
      local.set 1
      local.get 3
      i32.load offset=8
      local.set 4
      local.get 3
      i32.load offset=12
      local.set 5
      local.get 3
      i32.load offset=16
      local.set 6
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
        local.set 7
      end
      block  ;; label = @2
        block  ;; label = @3
          global.get 1
          if (result i32)  ;; label = @4
            local.get 2
          else
            local.get 0
            i32.load offset=32
            i32.const 3
            i32.mul
            i32.const 1
            i32.shr_u
            local.tee 5
            local.get 1
            i32.gt_u
            local.set 4
            local.get 5
            local.get 1
            local.get 4
            select
            local.tee 6
            i32.const 2
            i32.shl
            local.set 1
            local.get 0
            i32.load offset=24
            i32.load offset=16
            local.tee 4
            i32.const 16
            i32.add
            local.set 5
            local.get 4
            i32.load offset=8
            local.set 4
            local.get 0
            i32.load offset=28
            local.tee 3
            local.get 0
            i32.const 36
            i32.add
            i32.eq
          end
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            local.get 7
            i32.eqz
            i32.or
            if  ;; label = @5
              local.get 5
              i32.const 0
              local.get 1
              local.get 4
              call_indirect (type 1)
              i32.const 0
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 1
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 1
              i32.eqz
              br_if 3 (;@2;)
              local.get 0
              i32.load offset=32
              i32.const 2
              i32.shl
              local.tee 5
              i32.eqz
              br_if 2 (;@3;)
              local.get 1
              local.get 0
              i32.load offset=28
              local.get 5
              memory.copy
              br 2 (;@3;)
            end
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 5
            local.get 3
            local.get 1
            local.get 4
            call_indirect (type 1)
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 1
          end
          global.get 1
          local.get 1
          i32.or
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.store offset=28
          local.get 0
          local.get 6
          i32.store offset=32
          i32.const 0
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        i32.const -1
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
    local.get 4
    i32.store offset=8
    local.get 2
    local.get 5
    i32.store offset=12
    local.get 2
    local.get 6
    i32.store offset=16
    local.get 2
    local.get 3
    i32.store offset=20
    global.get 2
    global.get 2
    i32.load
    i32.const 24
    i32.add
    i32.store
    i32.const 0)
  ;; Function 166
  (func $fn_166 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.const 127
    i32.gt_u
    if  ;; label = @1
      i32.const 377
      local.set 2
      block  ;; label = @2
        loop  ;; label = @3
          local.get 2
          local.get 3
          i32.lt_s
          br_if 1 (;@2;)
          local.get 2
          local.get 3
          i32.add
          i32.const 1
          i32.shr_u
          local.tee 4
          i32.const 2
          i32.shl
          i32.load offset=40144
          local.tee 5
          i32.const 15
          i32.shr_u
          local.tee 6
          local.get 0
          i32.gt_u
          if  ;; label = @4
            local.get 4
            i32.const 1
            i32.sub
            local.set 2
            br 1 (;@3;)
          end
          local.get 5
          i32.const 8
          i32.shr_u
          i32.const 127
          i32.and
          local.get 6
          i32.add
          local.get 0
          i32.le_u
          if  ;; label = @4
            local.get 4
            i32.const 1
            i32.add
            local.set 3
            br 1 (;@3;)
          end
        end
        local.get 0
        local.get 4
        local.get 5
        local.get 1
        call $fn_798
        local.set 0
      end
      local.get 0
      return
    end
    local.get 1
    if  ;; label = @1
      local.get 0
      i32.const 32
      i32.or
      local.get 0
      local.get 0
      i32.const 65
      i32.sub
      i32.const 26
      i32.lt_u
      select
      return
    end
    local.get 0
    i32.const 32
    i32.sub
    local.get 0
    local.get 0
    i32.const 97
    i32.sub
    i32.const 26
    i32.lt_u
    select)
  ;; Function 167
  (func $fn_167 (type 4) (param i32) (result i32)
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
        i32.const 1
        call $fn_596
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
    i32.store
    i32.const 0)
  ;; Function 168
  (func $fn_168 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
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
      local.set 9
      local.get 4
      i32.load offset=36
      local.set 11
      local.get 4
      i32.load offset=40
      local.set 12
      local.get 4
      i32.load offset=44
      local.set 13
      local.get 4
      i32.load offset=48
      local.set 14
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
        local.set 10
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        local.tee 3
        i32.const 256
        i32.sub
        local.tee 9
        global.set 0
        local.get 9
        i32.const 0
        i32.store8
        local.get 0
        i32.const 8
        i32.add
        local.set 12
        local.get 0
        i32.load offset=32
        local.set 14
        local.get 0
        i32.load offset=12
        local.set 13
        i32.const 1
        local.set 6
      end
      block  ;; label = @2
        block  ;; label = @3
          loop  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 12
              i32.load
              local.tee 3
              i32.const 126
              i32.add
              local.set 11
              i32.const -2
              local.set 7
            end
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
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  block  ;; label = @16
                                    local.get 11
                                    br_table 2 (;@14;) 10 (;@6;) 10 (;@6;) 10 (;@6;) 8 (;@8;) 0 (;@16;)
                                  end
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            local.get 3
                                            i32.const 40
                                            i32.sub
                                            local.tee 7
                                            br_table 1 (;@19;) 2 (;@18;) 0 (;@20;)
                                          end
                                          block  ;; label = @20
                                            local.get 3
                                            i32.const 59
                                            i32.sub
                                            local.tee 7
                                            br_table 8 (;@12;) 14 (;@6;) 10 (;@10;) 0 (;@20;)
                                          end
                                          block  ;; label = @20
                                            local.get 3
                                            i32.const 91
                                            i32.sub
                                            local.tee 7
                                            br_table 1 (;@19;) 14 (;@6;) 3 (;@17;) 0 (;@20;)
                                          end
                                          block  ;; label = @20
                                            local.get 3
                                            i32.const 123
                                            i32.sub
                                            local.tee 7
                                            br_table 1 (;@19;) 14 (;@6;) 4 (;@16;) 0 (;@20;)
                                          end
                                          local.get 3
                                          i32.const -91
                                          i32.eq
                                          local.tee 7
                                          br_if 8 (;@11;)
                                          local.get 3
                                          i32.const 47
                                          i32.eq
                                          local.tee 7
                                          br_if 10 (;@9;)
                                          local.get 3
                                          i32.const -86
                                          i32.ne
                                          local.tee 5
                                          br_if 13 (;@6;)
                                          br 17 (;@2;)
                                        end
                                        local.get 6
                                        i32.const 255
                                        i32.le_u
                                        local.tee 5
                                        br_if 5 (;@13;)
                                        br 15 (;@3;)
                                      end
                                      local.get 9
                                      local.get 6
                                      i32.const 1
                                      i32.sub
                                      local.tee 6
                                      i32.add
                                      i32.load8_u
                                      i32.const 40
                                      i32.ne
                                      local.tee 3
                                      br_if 14 (;@3;)
                                      br 10 (;@7;)
                                    end
                                    local.get 9
                                    local.get 6
                                    i32.const 1
                                    i32.sub
                                    local.tee 6
                                    i32.add
                                    i32.load8_u
                                    i32.const 91
                                    i32.ne
                                    local.tee 3
                                    br_if 13 (;@3;)
                                    br 9 (;@7;)
                                  end
                                  i32.const 125
                                  local.set 3
                                  local.get 9
                                  local.get 6
                                  i32.const 1
                                  i32.sub
                                  local.tee 6
                                  i32.add
                                  i32.load8_u
                                  local.tee 5
                                  i32.const 123
                                  i32.eq
                                  local.tee 7
                                  br_if 10 (;@5;)
                                  i32.const -86
                                  local.set 3
                                  local.get 5
                                  i32.const 96
                                  i32.ne
                                  local.tee 5
                                  br_if 13 (;@2;)
                                end
                                global.get 1
                                i32.eqz
                                local.get 10
                                i32.eqz
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 12
                                  call $via_QTS_Dump_270
                                  i32.const 0
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 0
                                  i32.const 0
                                  i32.store offset=32
                                  local.get 0
                                  i32.load offset=44
                                  local.set 5
                                end
                                global.get 1
                                i32.eqz
                                local.get 10
                                i32.const 1
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 5
                                  call $fn_465
                                  i32.const 1
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                  local.set 5
                                end
                                global.get 1
                                i32.const 1
                                local.get 5
                                select
                                i32.eqz
                                br_if 12 (;@2;)
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 0
                                i32.load offset=24
                                i32.const 96
                                i32.eq
                                local.tee 3
                                br_if 7 (;@7;)
                                i32.const 96
                                local.set 3
                                local.get 6
                                i32.const 255
                                i32.gt_u
                                local.tee 5
                                br_if 11 (;@3;)
                              end
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 6
                              local.get 9
                              i32.add
                              local.tee 5
                              local.get 3
                              i32.store8
                              local.get 6
                              i32.const 1
                              i32.add
                              local.set 6
                              br 6 (;@7;)
                            end
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 8
                            local.get 6
                            i32.const 2
                            i32.eq
                            i32.or
                            local.set 8
                            i32.const 59
                            local.set 3
                            br 7 (;@5;)
                          end
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 8
                          i32.const 2
                          i32.or
                          local.get 8
                          local.get 6
                          i32.const 2
                          i32.eq
                          local.tee 5
                          select
                          local.set 8
                          i32.const -91
                          local.set 3
                          br 6 (;@5;)
                        end
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 8
                        i32.const 4
                        i32.or
                        local.set 8
                        i32.const 61
                        local.set 3
                        br 5 (;@5;)
                      end
                    end
                    local.get 7
                    i32.const -1
                    global.get 1
                    select
                    local.set 7
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 5
                    i32.const 128
                    i32.add
                    local.tee 3
                    i32.const 21
                    i32.le_u
                    local.tee 11
                    i32.const 0
                    i32.const 1
                    local.get 3
                    i32.shl
                    i32.const 3145755
                    i32.and
                    select
                    local.tee 3
                    br_if 1 (;@7;)
                    local.get 5
                    i32.const 41
                    i32.eq
                    local.get 5
                    i32.const 93
                    i32.eq
                    i32.or
                    local.tee 11
                    local.get 5
                    i32.const 85
                    i32.add
                    local.tee 3
                    i32.const 7
                    i32.le_u
                    i32.const 0
                    i32.const 1
                    local.get 3
                    i32.shl
                    i32.const 135
                    i32.and
                    select
                    i32.or
                    local.get 5
                    i32.const 125
                    i32.eq
                    local.tee 5
                    i32.or
                    local.tee 3
                    br_if 1 (;@7;)
                    local.get 0
                    local.get 7
                    local.get 0
                    i32.load offset=44
                    i32.add
                    local.tee 3
                    i32.store offset=44
                  end
                  global.get 1
                  i32.eqz
                  local.get 10
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    call $fn_860
                    i32.const 2
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 3
                  end
                  global.get 1
                  i32.const 1
                  local.get 3
                  select
                  i32.eqz
                  br_if 4 (;@3;)
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 12
                  i32.load
                  local.set 3
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 3
                i32.const -125
                i32.ne
                local.tee 5
                br_if 1 (;@5;)
                i32.const -39
                local.set 3
                local.get 0
                i32.const 71
                call $fn_74
                local.tee 5
                br_if 1 (;@5;)
                i32.const -39
                i32.const -125
                local.get 0
                i32.const 45
                call $fn_74
                select
                local.set 3
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.load offset=12
              local.set 7
              local.get 3
              local.set 5
            end
            global.get 1
            i32.eqz
            local.get 10
            i32.const 3
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              call $fn_24
              i32.const 3
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 3
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 3
              br_if 2 (;@3;)
              local.get 6
              i32.const 1
              i32.gt_u
              local.tee 3
              br_if 1 (;@4;)
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i32.const -39
            local.get 0
            i32.load offset=8
            local.get 0
            i32.const 71
            call $fn_74
            select
            local.set 3
            local.get 2
            i32.eqz
            br_if 2 (;@2;)
            i32.const 10
            local.get 3
            local.get 7
            local.get 0
            i32.load offset=12
            call $fn_859
            select
            local.set 3
            br 2 (;@2;)
          end
        end
        local.get 3
        i32.const -86
        global.get 1
        select
        local.set 3
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        if  ;; label = @3
          local.get 1
          local.get 8
          i32.store
        end
        local.get 0
        local.get 14
        i32.store offset=32
        local.get 0
        local.get 13
        i32.store offset=44
      end
      global.get 1
      i32.eqz
      local.get 10
      i32.const 4
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        call $fn_24
        i32.const 4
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
        local.get 9
        i32.const 256
        i32.add
        global.set 0
        i32.const -1
        local.get 3
        local.get 0
        select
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
    local.get 9
    i32.store offset=32
    local.get 4
    local.get 11
    i32.store offset=36
    local.get 4
    local.get 12
    i32.store offset=40
    local.get 4
    local.get 13
    i32.store offset=44
    local.get 4
    local.get 14
    i32.store offset=48
    global.get 2
    global.get 2
    i32.load
    i32.const 52
    i32.add
    i32.store
    i32.const 0)
  ;; Function 169
  (func $fn_169 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 32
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
      local.set 8
      local.get 5
      i32.load offset=28
      local.set 9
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
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load
        local.set 8
        local.get 3
        i32.const 1
        i32.sub
        local.set 6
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
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          block  ;; label = @12
                            local.get 6
                            br_table 2 (;@10;) 2 (;@10;) 2 (;@10;) 2 (;@10;) 3 (;@9;) 4 (;@8;) 0 (;@12;)
                          end
                        end
                        global.get 1
                        i32.eqz
                        local.get 7
                        i32.eqz
                        i32.or
                        if  ;; label = @11
                          local.get 8
                          local.get 1
                          local.get 2
                          i32.const 0
                          call $fn_366
                          i32.const 0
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
                          local.get 0
                          return
                        end
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 1
                        local.get 2
                        local.get 1
                        i32.load offset=192
                        i32.const 1
                        call $fn_449
                        local.tee 6
                        i32.const 0
                        i32.lt_s
                        if  ;; label = @11
                          local.get 1
                          i32.load offset=188
                          local.set 4
                          br 4 (;@7;)
                        end
                        block  ;; label = @11
                          local.get 6
                          i32.const 1073741823
                          i32.le_u
                          if  ;; label = @12
                            local.get 1
                            i32.load offset=188
                            local.tee 4
                            local.get 1
                            i32.load offset=112
                            local.get 6
                            i32.const 20
                            i32.mul
                            i32.add
                            local.tee 9
                            i32.load offset=4
                            local.tee 6
                            i32.eq
                            if  ;; label = @13
                              local.get 3
                              i32.const 3
                              i32.ne
                              local.tee 4
                              br_if 2 (;@11;)
                              local.get 1
                              i32.load8_u offset=106
                              i32.const 1
                              i32.and
                              local.tee 4
                              br_if 2 (;@11;)
                              local.get 9
                              i32.load8_u offset=12
                              i32.const 240
                              i32.and
                              i32.const 16
                              i32.ne
                              local.tee 4
                              br_if 2 (;@11;)
                              br 7 (;@6;)
                            end
                            local.get 6
                            i32.const 2
                            i32.add
                            local.get 4
                            i32.ne
                            local.get 9
                            i32.load8_u offset=12
                            i32.const 240
                            i32.and
                            i32.const 48
                            i32.ne
                            i32.or
                            local.tee 6
                            br_if 5 (;@7;)
                            br 1 (;@11;)
                          end
                          local.get 1
                          i32.load offset=188
                          local.tee 4
                          local.get 1
                          i32.load offset=240
                          i32.ne
                          local.tee 6
                          br_if 4 (;@7;)
                        end
                      end
                      global.get 1
                      i32.eqz
                      local.get 7
                      i32.const 1
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        i32.const 9520
                        i32.const 0
                        call $via_QTS_Dump_28
                        i32.const 1
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                      global.get 1
                      i32.eqz
                      br_if 4 (;@5;)
                    end
                    global.get 1
                    i32.eqz
                    local.get 7
                    i32.const 2
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 8
                      local.get 1
                      local.get 2
                      i32.const 3
                      call $fn_366
                      i32.const 2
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
                      return
                    end
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 1
                    local.get 2
                    local.get 1
                    i32.load offset=192
                    i32.const 0
                    call $fn_449
                    i32.const 0
                    i32.ge_s
                    local.set 3
                  end
                  block  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 3
                      br_if 1 (;@8;)
                      local.get 1
                      i32.load offset=40
                      local.set 3
                    end
                    local.get 3
                    global.get 1
                    i32.const 2
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        block  ;; label = @11
                          local.get 1
                          local.get 2
                          call $fn_305
                          local.tee 3
                          i32.eqz
                          local.tee 6
                          br_if 0 (;@11;)
                          local.get 3
                          i32.load8_u offset=4
                          i32.const 2
                          i32.and
                          i32.eqz
                          local.tee 6
                          br_if 0 (;@11;)
                          local.get 3
                          i32.load offset=8
                          local.tee 6
                          local.get 1
                          i32.load offset=188
                          i32.ne
                          local.tee 3
                          br_if 0 (;@11;)
                          local.get 1
                          i32.load offset=36
                          i32.const 1
                          i32.eq
                          local.tee 3
                          br_if 3 (;@8;)
                        end
                      end
                      global.get 1
                      i32.eqz
                      local.get 7
                      i32.const 3
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 8
                        local.get 1
                        local.get 2
                        call $fn_367
                        i32.const 3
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
                        i32.const 1073741824
                        i32.const -1
                        local.get 0
                        select
                        return
                      end
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 1
                      local.get 2
                      call $fn_264
                      local.tee 4
                      i32.const 0
                      i32.ge_s
                      local.tee 0
                      br_if 7 (;@2;)
                    end
                    global.get 1
                    i32.eqz
                    local.get 7
                    i32.const 4
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 8
                      local.get 1
                      local.get 2
                      call $fn_84
                      i32.const 4
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 4
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 4
                      i32.const 0
                      i32.lt_s
                      br_if 7 (;@2;)
                      block  ;; label = @10
                        local.get 2
                        i32.const 81
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 1
                        i32.load offset=72
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 1
                        local.get 4
                        i32.store offset=152
                      end
                      local.get 1
                      i32.load offset=112
                      local.get 4
                      i32.const 20
                      i32.mul
                      i32.add
                      local.get 1
                      i32.load offset=188
                      i32.store offset=8
                      br 7 (;@2;)
                    end
                  end
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.const 5
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    i32.const 9520
                    i32.const 0
                    call $via_QTS_Dump_28
                    i32.const 5
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  br_if 2 (;@5;)
                end
                local.get 6
                local.get 3
                i32.const 2
                i32.gt_u
                global.get 1
                select
                local.set 6
                block  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 6
                    br_if 1 (;@7;)
                    local.get 1
                    i32.load offset=240
                    local.get 4
                    i32.ne
                    local.tee 6
                    br_if 1 (;@7;)
                    local.get 4
                    local.set 6
                    local.get 1
                    local.get 2
                    call $fn_600
                    i32.const 0
                    i32.lt_s
                    local.tee 4
                    br_if 2 (;@6;)
                  end
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.const 6
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    i32.const 15080
                    i32.const 0
                    call $via_QTS_Dump_28
                    i32.const 6
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  br_if 2 (;@5;)
                end
                local.get 6
                local.get 4
                global.get 1
                select
                local.set 6
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 1
                i32.load offset=120
                local.tee 9
                i32.const 0
                i32.gt_s
                local.set 5
                local.get 9
                i32.const 0
                local.get 5
                select
                local.set 9
                i32.const 0
                local.set 4
              end
              block  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  loop  ;; label = @8
                    local.get 4
                    local.get 9
                    i32.eq
                    br_if 2 (;@6;)
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 1
                        i32.load offset=112
                        local.get 4
                        i32.const 20
                        i32.mul
                        i32.add
                        local.tee 5
                        i32.load
                        local.get 2
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 5
                        i32.load offset=4
                        br_if 0 (;@10;)
                        local.get 1
                        local.get 5
                        i32.load offset=8
                        local.get 6
                        call $fn_597
                        br_if 1 (;@9;)
                      end
                      local.get 4
                      i32.const 1
                      i32.add
                      local.set 4
                      br 1 (;@8;)
                    end
                  end
                end
                global.get 1
                i32.eqz
                local.get 7
                i32.const 7
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  i32.const 15794
                  i32.const 0
                  call $via_QTS_Dump_28
                  i32.const 7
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
                i32.load offset=40
                i32.eqz
                local.set 4
              end
              block  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 4
                  br_if 1 (;@6;)
                  local.get 1
                  local.get 2
                  call $fn_305
                  local.tee 4
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 1
                  local.get 4
                  i32.load offset=8
                  local.get 6
                  call $fn_597
                  i32.eqz
                  local.tee 4
                  br_if 1 (;@6;)
                end
                global.get 1
                i32.eqz
                local.get 7
                i32.const 8
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  i32.const 9603
                  i32.const 0
                  call $via_QTS_Dump_28
                  i32.const 8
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
                i32.load offset=32
                i32.eqz
                local.tee 0
                br_if 3 (;@3;)
                local.get 1
                i32.load offset=36
                i32.const 1
                i32.gt_u
                local.tee 0
                br_if 3 (;@3;)
                local.get 6
                local.get 1
                i32.load offset=240
                i32.ne
                local.tee 0
                br_if 3 (;@3;)
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 9
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 8
                local.get 1
                local.get 2
                call $fn_367
                i32.const 9
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 0
              end
              global.get 1
              i32.const 1
              local.get 0
              select
              i32.eqz
              br_if 1 (;@4;)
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
            local.get 0
            local.get 0
            i32.load8_u offset=4
            i32.const 249
            i32.and
            i32.const 6
            i32.const 2
            local.get 3
            i32.const 2
            i32.eq
            select
            i32.or
            i32.store8 offset=4
            i32.const 1073741824
            return
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i32.const 1
          i32.const 2
          i32.const 0
          local.get 3
          i32.const 4
          i32.eq
          select
          local.get 3
          i32.const 3
          i32.eq
          select
          local.set 0
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 10
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 8
          local.get 1
          local.get 2
          local.get 0
          call $fn_366
          i32.const 10
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 4
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 4
          i32.const 0
          i32.lt_s
          br_if 1 (;@2;)
          local.get 1
          i32.load offset=112
          local.get 4
          i32.const 20
          i32.mul
          i32.add
          local.tee 0
          i32.load8_u offset=12
          i32.const 252
          i32.and
          local.set 2
          local.get 0
          local.get 2
          local.get 3
          i32.const 2
          i32.eq
          i32.or
          i32.const 2
          i32.or
          i32.store8 offset=12
          local.get 4
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 4
        return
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
    local.get 8
    i32.store offset=24
    local.get 5
    local.get 9
    i32.store offset=28
    global.get 2
    global.get 2
    i32.load
    i32.const 32
    i32.add
    i32.store
    i32.const 0)
  ;; Function 170
  (func $fn_170 (type 0) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32)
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
      local.set 7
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
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=52
        local.tee 4
        call $fn_153
        local.tee 3
        i32.const 195
        i32.ne
        local.set 5
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 5
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 3
              i32.const 74
              i32.ne
              local.tee 5
              br_if 2 (;@3;)
              local.get 4
              i32.load offset=280
              local.set 3
              local.get 4
              i32.const -1
              i32.store offset=280
              local.get 4
              local.get 3
              i32.store offset=260
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.eqz
            i32.or
            if  ;; label = @5
              local.get 4
              i32.const 74
              call $fn_21
              i32.const 0
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 1
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              call $fn_30
              i32.const 1
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              return
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 4
            i32.load offset=256
            local.tee 3
            local.get 4
            i32.load offset=280
            local.tee 2
            local.get 3
            i32.add
            i32.load offset=1 align=1
            local.set 3
            local.get 2
            local.get 3
            i32.sub
            i32.const 1
            i32.add
            local.tee 3
            i32.add
            local.tee 2
            i32.load8_u
            i32.const 83
            i32.ne
            br_if 2 (;@2;)
            local.get 0
            i32.load
            local.set 7
            local.get 2
            i32.load offset=1 align=1
            local.set 5
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 7
            local.get 5
            call $fn_26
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
            local.get 4
            i32.load offset=256
            local.get 3
            i32.add
            local.get 0
            i32.load
            local.get 1
            call $fn_33
            i32.store offset=1 align=1
            local.get 4
            i32.const -1
            i32.store offset=280
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        i32.const 7299
        i32.const 18527
        i32.const 24348
        i32.const 14954
        call $host_b
        unreachable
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
    local.get 7
    i32.store offset=20
    global.get 2
    global.get 2
    i32.load
    i32.const 24
    i32.add
    i32.store)
  ;; Function 171
  ;; Direct call path from QTS_Dump
  (func $via_QTS_Dump_171 (type 4) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 60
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
      i32.load offset=28
      local.set 9
      local.get 6
      i32.load offset=32
      local.set 10
      local.get 6
      f64.load offset=36 align=4
      local.set 13
      local.get 6
      i64.load offset=44 align=4
      local.set 14
      local.get 6
      i32.load offset=52
      local.set 11
      local.get 6
      i32.load offset=56
      local.set 12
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
      block (result i32)  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          global.get 0
          i32.const 240
          i32.sub
          local.tee 5
          global.set 0
          local.get 5
          local.get 0
          i32.load
          i32.load offset=16
          i32.load offset=128
          i32.lt_u
          local.set 1
        end
        block  ;; label = @3
          local.get 1
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            local.get 8
            i32.eqz
            i32.or
            if  ;; label = @5
              local.get 0
              i32.const 4474
              i32.const 0
              call $via_QTS_Dump_28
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
          local.get 1
          local.get 0
          i32.const 8
          i32.add
          global.get 1
          select
          local.set 1
          global.get 1
          i32.eqz
          local.get 8
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            call $via_QTS_Dump_270
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load offset=44
            local.tee 2
            i32.store offset=36
            local.get 5
            local.get 2
            i32.store offset=8
          end
          loop  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 0
              local.get 2
              i32.store offset=12
              local.get 2
              i32.load8_u
              local.tee 4
              i32.extend8_s
              local.set 3
            end
            block (result i32)  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block (result i64)  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block (result f64)  ;; label = @13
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
                                                  global.get 1
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    block  ;; label = @25
                                                      block  ;; label = @26
                                                        block  ;; label = @27
                                                          local.get 4
                                                          br_table 0 (;@27;) 11 (;@16;) 11 (;@16;) 11 (;@16;) 11 (;@16;) 11 (;@16;) 11 (;@16;) 11 (;@16;) 11 (;@16;) 21 (;@6;) 21 (;@6;) 5 (;@22;) 5 (;@22;) 4 (;@23;) 11 (;@16;) 11 (;@16;) 11 (;@16;) 11 (;@16;) 11 (;@16;) 11 (;@16;) 11 (;@16;) 11 (;@16;) 11 (;@16;) 11 (;@16;) 11 (;@16;) 11 (;@16;) 11 (;@16;) 11 (;@16;) 11 (;@16;) 11 (;@16;) 11 (;@16;) 11 (;@16;) 21 (;@6;) 11 (;@16;) 2 (;@25;) 11 (;@16;) 7 (;@20;) 11 (;@16;) 11 (;@16;) 1 (;@26;) 11 (;@16;) 11 (;@16;) 11 (;@16;) 8 (;@19;) 11 (;@16;) 10 (;@17;) 9 (;@18;) 6 (;@21;) 10 (;@17;) 10 (;@17;) 10 (;@17;) 10 (;@17;) 10 (;@17;) 10 (;@17;) 10 (;@17;) 10 (;@17;) 10 (;@17;) 10 (;@17;) 11 (;@16;) 11 (;@16;) 11 (;@16;) 11 (;@16;) 11 (;@16;) 11 (;@16;) 11 (;@16;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 11 (;@16;) 11 (;@16;) 11 (;@16;) 11 (;@16;) 7 (;@20;) 11 (;@16;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 11 (;@16;)
                                                        end
                                                        local.get 2
                                                        local.get 0
                                                        i32.load offset=48
                                                        i32.lt_u
                                                        local.tee 1
                                                        if  ;; label = @27
                                                          i32.const 0
                                                          local.set 3
                                                          br 19 (;@8;)
                                                        end
                                                        local.get 0
                                                        i32.const -86
                                                        i32.store offset=8
                                                        br 19 (;@7;)
                                                      end
                                                      i32.const 39
                                                      local.set 4
                                                      local.get 0
                                                      i32.load offset=64
                                                      local.tee 1
                                                      br_if 0 (;@25;)
                                                      i32.const 39
                                                      local.set 3
                                                      br 17 (;@8;)
                                                    end
                                                    local.get 5
                                                    local.get 2
                                                    i32.const 1
                                                    i32.add
                                                    local.tee 1
                                                    i32.store offset=8
                                                    local.get 5
                                                    i32.const 16
                                                    i32.add
                                                    local.set 7
                                                    local.get 0
                                                    i32.load
                                                    local.set 2
                                                  end
                                                  global.get 1
                                                  i32.eqz
                                                  local.get 8
                                                  i32.const 2
                                                  i32.eq
                                                  i32.or
                                                  if  ;; label = @24
                                                    local.get 2
                                                    local.get 7
                                                    i32.const 32
                                                    call $fn_68
                                                    i32.const 2
                                                    global.get 1
                                                    i32.const 1
                                                    i32.eq
                                                    br_if 23 (;@1;)
                                                    drop
                                                    local.set 2
                                                  end
                                                  block  ;; label = @24
                                                    global.get 1
                                                    i32.eqz
                                                    if  ;; label = @25
                                                      local.get 2
                                                      br_if 1 (;@24;)
                                                      local.get 3
                                                      i32.const 255
                                                      i32.and
                                                      local.set 11
                                                    end
                                                    block  ;; label = @25
                                                      loop  ;; label = @26
                                                        global.get 1
                                                        i32.eqz
                                                        if  ;; label = @27
                                                          local.get 1
                                                          local.set 7
                                                          local.get 0
                                                          i32.load offset=48
                                                          local.tee 9
                                                          local.get 1
                                                          i32.le_u
                                                          local.tee 2
                                                          br_if 2 (;@25;)
                                                          local.get 11
                                                          local.get 1
                                                          i32.load8_u
                                                          local.tee 3
                                                          i32.ne
                                                          local.set 10
                                                          local.get 1
                                                          i32.const 1
                                                          i32.add
                                                          local.set 2
                                                        end
                                                        local.get 10
                                                        global.get 1
                                                        i32.const 2
                                                        i32.eq
                                                        i32.or
                                                        if  ;; label = @27
                                                          local.get 10
                                                          local.get 3
                                                          i32.const 31
                                                          i32.le_u
                                                          global.get 1
                                                          select
                                                          local.tee 10
                                                          global.get 1
                                                          i32.const 2
                                                          i32.eq
                                                          i32.or
                                                          if  ;; label = @28
                                                            global.get 1
                                                            i32.eqz
                                                            local.get 8
                                                            i32.const 3
                                                            i32.eq
                                                            i32.or
                                                            if  ;; label = @29
                                                              local.get 0
                                                              local.get 1
                                                              i32.const 12472
                                                              i32.const 0
                                                              call $via_QTS_Dump_123
                                                              i32.const 3
                                                              global.get 1
                                                              i32.const 1
                                                              i32.eq
                                                              br_if 28 (;@1;)
                                                              drop
                                                            end
                                                            global.get 1
                                                            i32.eqz
                                                            br_if 4 (;@24;)
                                                          end
                                                          block  ;; label = @28
                                                            local.get 1
                                                            local.get 3
                                                            i32.const 92
                                                            i32.eq
                                                            global.get 1
                                                            select
                                                            local.tee 1
                                                            global.get 1
                                                            i32.const 2
                                                            i32.eq
                                                            i32.or
                                                            if  ;; label = @29
                                                              global.get 1
                                                              i32.eqz
                                                              if  ;; label = @30
                                                                local.get 7
                                                                i32.load8_u offset=1
                                                                local.tee 3
                                                                i32.const 110
                                                                i32.sub
                                                                local.set 10
                                                                local.get 7
                                                                i32.const 2
                                                                i32.add
                                                                local.set 1
                                                              end
                                                              block  ;; label = @30
                                                                block  ;; label = @31
                                                                  block  ;; label = @32
                                                                    block  ;; label = @33
                                                                      global.get 1
                                                                      i32.eqz
                                                                      if  ;; label = @34
                                                                        block  ;; label = @35
                                                                          block  ;; label = @36
                                                                            block  ;; label = @37
                                                                              block  ;; label = @38
                                                                                block  ;; label = @39
                                                                                  block  ;; label = @40
                                                                                    block  ;; label = @41
                                                                                      block  ;; label = @42
                                                                                        local.get 10
                                                                                        br_table 4 (;@38;) 1 (;@41;) 1 (;@41;) 1 (;@41;) 5 (;@37;) 1 (;@41;) 6 (;@36;) 7 (;@35;) 10 (;@32;) 0 (;@42;)
                                                                                      end
                                                                                      block  ;; label = @42
                                                                                        local.get 3
                                                                                        i32.const 98
                                                                                        i32.sub
                                                                                        local.tee 7
                                                                                        br_table 2 (;@40;) 1 (;@41;) 1 (;@41;) 1 (;@41;) 3 (;@39;) 0 (;@42;)
                                                                                      end
                                                                                      local.get 3
                                                                                      i32.const 10
                                                                                      i32.eq
                                                                                      local.tee 7
                                                                                      br_if 8 (;@33;)
                                                                                      local.get 3
                                                                                      i32.const 92
                                                                                      i32.eq
                                                                                      local.tee 10
                                                                                      local.get 3
                                                                                      i32.const 47
                                                                                      i32.eq
                                                                                      i32.or
                                                                                      local.tee 7
                                                                                      br_if 13 (;@28;)
                                                                                    end
                                                                                    local.get 3
                                                                                    local.get 11
                                                                                    i32.ne
                                                                                    local.tee 3
                                                                                    br_if 9 (;@31;)
                                                                                    local.get 4
                                                                                    local.set 3
                                                                                    br 12 (;@28;)
                                                                                  end
                                                                                  i32.const 8
                                                                                  local.set 3
                                                                                  br 11 (;@28;)
                                                                                end
                                                                                i32.const 12
                                                                                local.set 3
                                                                                br 10 (;@28;)
                                                                              end
                                                                              i32.const 10
                                                                              local.set 3
                                                                              br 9 (;@28;)
                                                                            end
                                                                            i32.const 13
                                                                            local.set 3
                                                                            br 8 (;@28;)
                                                                          end
                                                                          i32.const 9
                                                                          local.set 3
                                                                          br 7 (;@28;)
                                                                        end
                                                                        local.get 7
                                                                        i32.const 6
                                                                        i32.add
                                                                        local.set 7
                                                                        i32.const 0
                                                                        local.set 3
                                                                        i32.const 0
                                                                        local.set 2
                                                                      end
                                                                      loop  ;; label = @34
                                                                        global.get 1
                                                                        i32.eqz
                                                                        if  ;; label = @35
                                                                          local.get 2
                                                                          i32.const 4
                                                                          i32.eq
                                                                          local.tee 9
                                                                          if  ;; label = @36
                                                                            local.get 7
                                                                            local.set 1
                                                                            br 8 (;@28;)
                                                                          end
                                                                          local.get 1
                                                                          i32.load8_u
                                                                          call $fn_236
                                                                          local.tee 9
                                                                          i32.const 0
                                                                          i32.lt_s
                                                                          local.set 10
                                                                        end
                                                                        local.get 12
                                                                        local.get 10
                                                                        global.get 1
                                                                        select
                                                                        local.tee 12
                                                                        global.get 1
                                                                        i32.const 2
                                                                        i32.eq
                                                                        i32.or
                                                                        if  ;; label = @35
                                                                          global.get 1
                                                                          i32.eqz
                                                                          local.get 8
                                                                          i32.const 4
                                                                          i32.eq
                                                                          i32.or
                                                                          if  ;; label = @36
                                                                            local.get 0
                                                                            local.get 1
                                                                            i32.const 14790
                                                                            i32.const 0
                                                                            call $via_QTS_Dump_123
                                                                            i32.const 4
                                                                            global.get 1
                                                                            i32.const 1
                                                                            i32.eq
                                                                            br_if 35 (;@1;)
                                                                            drop
                                                                          end
                                                                          global.get 1
                                                                          i32.eqz
                                                                          br_if 11 (;@24;)
                                                                        end
                                                                        global.get 1
                                                                        i32.eqz
                                                                        local.get 12
                                                                        i32.eqz
                                                                        global.get 1
                                                                        i32.const 2
                                                                        i32.eq
                                                                        i32.or
                                                                        i32.and
                                                                        if  ;; label = @35
                                                                          local.get 2
                                                                          i32.const 1
                                                                          i32.add
                                                                          local.set 2
                                                                          local.get 1
                                                                          i32.const 1
                                                                          i32.add
                                                                          local.set 1
                                                                          local.get 9
                                                                          local.get 3
                                                                          i32.const 4
                                                                          i32.shl
                                                                          i32.or
                                                                          local.set 3
                                                                          br 1 (;@34;)
                                                                        end
                                                                      end
                                                                    end
                                                                    global.get 1
                                                                    i32.eqz
                                                                    if  ;; label = @33
                                                                      local.get 0
                                                                      i32.load offset=64
                                                                      local.tee 3
                                                                      br_if 7 (;@26;)
                                                                      br 3 (;@30;)
                                                                    end
                                                                  end
                                                                  global.get 1
                                                                  i32.eqz
                                                                  if  ;; label = @32
                                                                    i32.const 11
                                                                    local.set 3
                                                                    local.get 0
                                                                    i32.load offset=64
                                                                    i32.eqz
                                                                    local.tee 7
                                                                    br_if 2 (;@30;)
                                                                    br 4 (;@28;)
                                                                  end
                                                                end
                                                                global.get 1
                                                                i32.eqz
                                                                if  ;; label = @31
                                                                  local.get 1
                                                                  local.get 9
                                                                  i32.gt_u
                                                                  local.tee 1
                                                                  br_if 6 (;@25;)
                                                                end
                                                              end
                                                              global.get 1
                                                              i32.eqz
                                                              local.get 8
                                                              i32.const 5
                                                              i32.eq
                                                              i32.or
                                                              if  ;; label = @30
                                                                local.get 0
                                                                local.get 2
                                                                i32.const 9440
                                                                i32.const 0
                                                                call $via_QTS_Dump_123
                                                                i32.const 5
                                                                global.get 1
                                                                i32.const 1
                                                                i32.eq
                                                                br_if 29 (;@1;)
                                                                drop
                                                              end
                                                              global.get 1
                                                              i32.eqz
                                                              br_if 5 (;@24;)
                                                            end
                                                            global.get 1
                                                            i32.eqz
                                                            if  ;; label = @29
                                                              local.get 2
                                                              local.set 1
                                                              local.get 3
                                                              i32.extend8_s
                                                              i32.const 0
                                                              i32.ge_s
                                                              local.tee 2
                                                              br_if 1 (;@28;)
                                                              local.get 7
                                                              i32.const 6
                                                              local.get 5
                                                              i32.const 236
                                                              i32.add
                                                              call $fn_78
                                                              local.tee 3
                                                              i32.const 1114112
                                                              i32.ge_u
                                                              local.set 1
                                                            end
                                                            local.get 1
                                                            global.get 1
                                                            i32.const 2
                                                            i32.eq
                                                            i32.or
                                                            if  ;; label = @29
                                                              global.get 1
                                                              i32.eqz
                                                              local.get 8
                                                              i32.const 6
                                                              i32.eq
                                                              i32.or
                                                              if  ;; label = @30
                                                                local.get 0
                                                                local.get 7
                                                                i32.const 16645
                                                                i32.const 0
                                                                call $via_QTS_Dump_123
                                                                i32.const 6
                                                                global.get 1
                                                                i32.const 1
                                                                i32.eq
                                                                br_if 29 (;@1;)
                                                                drop
                                                              end
                                                              global.get 1
                                                              i32.eqz
                                                              br_if 5 (;@24;)
                                                            end
                                                            global.get 1
                                                            i32.eqz
                                                            if  ;; label = @29
                                                              local.get 5
                                                              i32.load offset=236
                                                              local.set 1
                                                            end
                                                          end
                                                          local.get 2
                                                          local.get 5
                                                          i32.const 16
                                                          i32.add
                                                          global.get 1
                                                          select
                                                          local.set 2
                                                          global.get 1
                                                          i32.eqz
                                                          local.get 8
                                                          i32.const 7
                                                          i32.eq
                                                          i32.or
                                                          if  ;; label = @28
                                                            local.get 2
                                                            local.get 3
                                                            call $via_QTS_Dump_172
                                                            i32.const 7
                                                            global.get 1
                                                            i32.const 1
                                                            i32.eq
                                                            br_if 27 (;@1;)
                                                            drop
                                                            local.set 2
                                                          end
                                                          global.get 1
                                                          i32.eqz
                                                          if  ;; label = @28
                                                            local.get 2
                                                            i32.eqz
                                                            local.tee 2
                                                            br_if 2 (;@26;)
                                                            br 4 (;@24;)
                                                          end
                                                        end
                                                      end
                                                      global.get 1
                                                      i32.eqz
                                                      if  ;; label = @26
                                                        local.get 0
                                                        local.get 4
                                                        i32.store offset=24
                                                        local.get 0
                                                        i32.const -127
                                                        i32.store offset=8
                                                        local.get 5
                                                        i32.const 16
                                                        i32.add
                                                        local.set 1
                                                      end
                                                      global.get 1
                                                      i32.eqz
                                                      local.get 8
                                                      i32.const 8
                                                      i32.eq
                                                      i32.or
                                                      if  ;; label = @26
                                                        local.get 1
                                                        call $fn_61
                                                        i32.const 8
                                                        global.get 1
                                                        i32.const 1
                                                        i32.eq
                                                        br_if 25 (;@1;)
                                                        drop
                                                        local.set 14
                                                      end
                                                      global.get 1
                                                      i32.eqz
                                                      if  ;; label = @26
                                                        local.get 0
                                                        local.get 14
                                                        i64.store offset=16
                                                        br 19 (;@7;)
                                                      end
                                                    end
                                                    global.get 1
                                                    i32.eqz
                                                    local.get 8
                                                    i32.const 9
                                                    i32.eq
                                                    i32.or
                                                    if  ;; label = @25
                                                      local.get 0
                                                      i32.const 5008
                                                      i32.const 0
                                                      call $via_QTS_Dump_28
                                                      i32.const 9
                                                      global.get 1
                                                      i32.const 1
                                                      i32.eq
                                                      br_if 24 (;@1;)
                                                      drop
                                                    end
                                                  end
                                                  global.get 1
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 5
                                                    i32.load offset=16
                                                    i32.load offset=16
                                                    local.tee 1
                                                    i32.const 16
                                                    i32.add
                                                    local.set 4
                                                    local.get 5
                                                    i32.load offset=20
                                                    local.set 2
                                                    local.get 1
                                                    i32.load offset=4
                                                    local.set 1
                                                  end
                                                  global.get 1
                                                  i32.eqz
                                                  local.get 8
                                                  i32.const 10
                                                  i32.eq
                                                  i32.or
                                                  if  ;; label = @24
                                                    local.get 4
                                                    local.get 2
                                                    local.get 1
                                                    call_indirect (type 0)
                                                    i32.const 10
                                                    global.get 1
                                                    i32.const 1
                                                    i32.eq
                                                    br_if 23 (;@1;)
                                                    drop
                                                  end
                                                  global.get 1
                                                  i32.eqz
                                                  br_if 12 (;@11;)
                                                end
                                                global.get 1
                                                i32.eqz
                                                if  ;; label = @23
                                                  local.get 2
                                                  i32.const 1
                                                  i32.add
                                                  local.tee 1
                                                  local.get 2
                                                  local.get 2
                                                  i32.load8_u offset=1
                                                  i32.const 10
                                                  i32.eq
                                                  local.tee 4
                                                  select
                                                  local.set 2
                                                  br 17 (;@6;)
                                                end
                                              end
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 0
                                                i32.load offset=64
                                                local.tee 1
                                                br_if 16 (;@6;)
                                                br 14 (;@8;)
                                              end
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 0
                                              i32.load offset=64
                                              i32.eqz
                                              local.tee 1
                                              if  ;; label = @22
                                                i32.const 47
                                                local.set 3
                                                br 14 (;@8;)
                                              end
                                              i32.const 47
                                              local.set 3
                                              local.get 2
                                              i32.load8_u offset=1
                                              local.tee 1
                                              i32.const 47
                                              i32.ne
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
                                                local.get 1
                                                i32.const 42
                                                i32.ne
                                                local.tee 1
                                                br_if 14 (;@8;)
                                                local.get 2
                                                i32.const 2
                                                i32.add
                                                local.set 2
                                              end
                                              loop  ;; label = @22
                                                global.get 1
                                                i32.eqz
                                                if  ;; label = @23
                                                  local.get 5
                                                  local.get 2
                                                  i32.store offset=8
                                                end
                                                loop  ;; label = @23
                                                  block  ;; label = @24
                                                    global.get 1
                                                    i32.eqz
                                                    if  ;; label = @25
                                                      local.get 2
                                                      i32.load8_u
                                                      local.tee 1
                                                      i32.const 42
                                                      i32.ne
                                                      local.set 4
                                                    end
                                                    block  ;; label = @25
                                                      local.get 4
                                                      global.get 1
                                                      i32.const 2
                                                      i32.eq
                                                      i32.or
                                                      if  ;; label = @26
                                                        global.get 1
                                                        i32.eqz
                                                        if  ;; label = @27
                                                          local.get 1
                                                          br_if 2 (;@25;)
                                                          local.get 2
                                                          local.get 0
                                                          i32.load offset=48
                                                          i32.lt_u
                                                          local.tee 1
                                                          br_if 3 (;@24;)
                                                        end
                                                        global.get 1
                                                        i32.eqz
                                                        local.get 8
                                                        i32.const 11
                                                        i32.eq
                                                        i32.or
                                                        if  ;; label = @27
                                                          local.get 0
                                                          i32.const 5965
                                                          i32.const 0
                                                          call $via_QTS_Dump_28
                                                          i32.const 11
                                                          global.get 1
                                                          i32.const 1
                                                          i32.eq
                                                          br_if 26 (;@1;)
                                                          drop
                                                        end
                                                        global.get 1
                                                        i32.eqz
                                                        br_if 15 (;@11;)
                                                      end
                                                      global.get 1
                                                      i32.eqz
                                                      if  ;; label = @26
                                                        local.get 2
                                                        i32.load8_u offset=1
                                                        i32.const 47
                                                        i32.ne
                                                        local.tee 1
                                                        br_if 2 (;@24;)
                                                        local.get 2
                                                        i32.const 2
                                                        i32.add
                                                        br 21 (;@5;)
                                                      end
                                                    end
                                                    global.get 1
                                                    i32.eqz
                                                    if  ;; label = @25
                                                      local.get 1
                                                      i32.extend8_s
                                                      i32.const 0
                                                      i32.ge_s
                                                      local.tee 1
                                                      br_if 1 (;@24;)
                                                      local.get 2
                                                      i32.const 6
                                                      local.get 5
                                                      i32.const 8
                                                      i32.add
                                                      call $fn_78
                                                      local.get 5
                                                      i32.load offset=8
                                                      local.set 2
                                                      i32.const -1
                                                      i32.ne
                                                      local.tee 1
                                                      br_if 2 (;@23;)
                                                    end
                                                  end
                                                end
                                                global.get 1
                                                i32.eqz
                                                if  ;; label = @23
                                                  local.get 2
                                                  i32.const 1
                                                  i32.add
                                                  local.set 2
                                                  br 1 (;@22;)
                                                end
                                              end
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 2
                                              i32.const 2
                                              i32.add
                                              local.set 2
                                              loop  ;; label = @22
                                                local.get 5
                                                local.get 2
                                                i32.store offset=8
                                                loop  ;; label = @23
                                                  block  ;; label = @24
                                                    local.get 2
                                                    i32.load8_u
                                                    local.tee 1
                                                    i32.extend8_s
                                                    local.set 4
                                                    block  ;; label = @25
                                                      block  ;; label = @26
                                                        local.get 1
                                                        i32.const 10
                                                        i32.sub
                                                        local.tee 3
                                                        br_table 22 (;@4;) 1 (;@25;) 1 (;@25;) 22 (;@4;) 0 (;@26;)
                                                      end
                                                      local.get 1
                                                      br_if 0 (;@25;)
                                                      local.get 2
                                                      local.get 0
                                                      i32.load offset=48
                                                      i32.ge_u
                                                      local.tee 1
                                                      br_if 21 (;@4;)
                                                      br 1 (;@24;)
                                                    end
                                                    local.get 4
                                                    i32.const 0
                                                    i32.ge_s
                                                    br_if 0 (;@24;)
                                                    local.get 2
                                                    i32.const 6
                                                    local.get 5
                                                    i32.const 8
                                                    i32.add
                                                    call $fn_78
                                                    local.set 1
                                                    local.get 5
                                                    i32.load offset=8
                                                    local.set 2
                                                    local.get 1
                                                    i32.const -2
                                                    i32.and
                                                    i32.const 8232
                                                    i32.eq
                                                    local.tee 4
                                                    br_if 20 (;@4;)
                                                    local.get 1
                                                    i32.const -1
                                                    i32.ne
                                                    br_if 1 (;@23;)
                                                  end
                                                end
                                                local.get 2
                                                i32.const 1
                                                i32.add
                                                local.set 2
                                                br 0 (;@22;)
                                              end
                                              unreachable
                                            end
                                          end
                                          global.get 1
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 5
                                            local.get 2
                                            i32.const 1
                                            i32.add
                                            local.tee 2
                                            i32.store offset=8
                                            i32.const 128
                                            local.set 7
                                            local.get 5
                                            i32.const 128
                                            i32.store offset=12
                                            local.get 5
                                            local.get 5
                                            i32.const 16
                                            i32.add
                                            local.tee 1
                                            i32.store offset=236
                                            i32.const 0
                                            local.set 4
                                          end
                                          block (result i32)  ;; label = @20
                                            loop  ;; label = @21
                                              local.get 7
                                              local.get 7
                                              i32.const 6
                                              i32.sub
                                              global.get 1
                                              select
                                              local.set 7
                                              block  ;; label = @22
                                                global.get 1
                                                i32.eqz
                                                if  ;; label = @23
                                                  loop  ;; label = @24
                                                    local.get 1
                                                    local.get 4
                                                    i32.add
                                                    local.get 3
                                                    i32.store8
                                                    local.get 4
                                                    i32.const 1
                                                    i32.add
                                                    local.set 4
                                                    local.get 2
                                                    i32.load8_s
                                                    local.tee 3
                                                    i32.const 0
                                                    i32.lt_s
                                                    local.tee 9
                                                    br_if 2 (;@22;)
                                                    local.get 3
                                                    i32.load8_u offset=53376
                                                    i32.const 62
                                                    i32.and
                                                    i32.eqz
                                                    local.tee 9
                                                    br_if 2 (;@22;)
                                                    local.get 2
                                                    i32.const 1
                                                    i32.add
                                                    local.set 2
                                                    local.get 4
                                                    local.get 7
                                                    i32.lt_u
                                                    br_if 0 (;@24;)
                                                  end
                                                  local.get 5
                                                  i32.const 236
                                                  i32.add
                                                  local.set 7
                                                  local.get 5
                                                  i32.const 12
                                                  i32.add
                                                  local.set 9
                                                  local.get 5
                                                  i32.const 16
                                                  i32.add
                                                  local.set 11
                                                  local.get 0
                                                  i32.load
                                                  local.set 1
                                                end
                                                global.get 1
                                                i32.eqz
                                                local.get 8
                                                i32.const 12
                                                i32.eq
                                                i32.or
                                                if  ;; label = @23
                                                  local.get 1
                                                  local.get 7
                                                  local.get 9
                                                  local.get 11
                                                  call $via_QTS_Dump_622
                                                  i32.const 12
                                                  global.get 1
                                                  i32.const 1
                                                  i32.eq
                                                  br_if 22 (;@1;)
                                                  drop
                                                  local.set 7
                                                end
                                                global.get 1
                                                i32.eqz
                                                if  ;; label = @23
                                                  local.get 5
                                                  i32.load offset=236
                                                  local.set 1
                                                  i32.const 0
                                                  local.tee 9
                                                  local.get 7
                                                  br_if 3 (;@20;)
                                                  drop
                                                  local.get 5
                                                  i32.load offset=12
                                                  local.set 7
                                                  br 2 (;@21;)
                                                end
                                              end
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 0
                                              i32.load
                                              local.set 3
                                            end
                                            global.get 1
                                            i32.eqz
                                            local.get 8
                                            i32.const 13
                                            i32.eq
                                            i32.or
                                            if (result i32)  ;; label = @21
                                              local.get 3
                                              local.get 1
                                              local.get 4
                                              call $fn_401
                                              i32.const 13
                                              global.get 1
                                              i32.const 1
                                              i32.eq
                                              br_if 20 (;@1;)
                                              drop
                                            else
                                              local.get 9
                                            end
                                          end
                                          local.set 9
                                          global.get 1
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 5
                                            i32.const 16
                                            i32.add
                                            local.get 1
                                            i32.ne
                                            local.set 3
                                            local.get 9
                                            local.set 4
                                          end
                                          local.get 3
                                          global.get 1
                                          i32.const 2
                                          i32.eq
                                          i32.or
                                          if  ;; label = @20
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 0
                                              i32.load
                                              i32.load offset=16
                                              local.tee 3
                                              i32.const 16
                                              i32.add
                                              local.set 7
                                              local.get 3
                                              i32.load offset=4
                                              local.set 3
                                            end
                                            global.get 1
                                            i32.eqz
                                            local.get 8
                                            i32.const 14
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              local.get 7
                                              local.get 1
                                              local.get 3
                                              call_indirect (type 0)
                                              i32.const 14
                                              global.get 1
                                              i32.const 1
                                              i32.eq
                                              br_if 20 (;@1;)
                                              drop
                                            end
                                          end
                                          global.get 1
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 4
                                            i32.eqz
                                            local.tee 1
                                            br_if 9 (;@11;)
                                            local.get 0
                                            i64.const 0
                                            i64.store offset=20 align=4
                                            local.get 0
                                            local.get 4
                                            i32.store offset=16
                                            local.get 0
                                            i32.const -125
                                            i32.store offset=8
                                            br 13 (;@7;)
                                          end
                                        end
                                        global.get 1
                                        i32.eqz
                                        if  ;; label = @19
                                          local.get 0
                                          i32.load offset=64
                                          local.tee 1
                                          br_if 2 (;@17;)
                                          i32.const 43
                                          local.set 3
                                          br 11 (;@8;)
                                        end
                                      end
                                      global.get 1
                                      i32.eqz
                                      if  ;; label = @18
                                        i32.const 46
                                        local.set 3
                                        local.get 0
                                        i32.load offset=64
                                        i32.eqz
                                        local.tee 1
                                        br_if 10 (;@8;)
                                        local.get 2
                                        i32.load8_u offset=1
                                        i32.const 58
                                        i32.sub
                                        i32.const 255
                                        i32.and
                                        i32.const 246
                                        i32.lt_u
                                        local.tee 1
                                        br_if 10 (;@8;)
                                      end
                                    end
                                    global.get 1
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 5
                                      local.get 2
                                      i32.store offset=236
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          local.get 2
                                          local.tee 1
                                          i32.load8_u
                                          local.tee 3
                                          i32.const 43
                                          i32.sub
                                          br_table 0 (;@19;) 1 (;@18;) 0 (;@19;) 1 (;@18;)
                                        end
                                        local.get 5
                                        local.get 2
                                        i32.const 1
                                        i32.add
                                        local.tee 1
                                        i32.store offset=236
                                        local.get 2
                                        i32.load8_u offset=1
                                        local.set 3
                                      end
                                      local.get 3
                                      i32.const 58
                                      i32.sub
                                      i32.const 255
                                      i32.and
                                      i32.const 245
                                      i32.le_u
                                      local.set 4
                                    end
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        global.get 1
                                        i32.eqz
                                        if  ;; label = @19
                                          block  ;; label = @20
                                            local.get 4
                                            if  ;; label = @21
                                              local.get 0
                                              i32.load offset=64
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 3
                                                local.set 7
                                                local.get 1
                                                local.set 4
                                                br 2 (;@20;)
                                              end
                                              local.get 1
                                              i32.const 3667
                                              local.get 5
                                              i32.const 236
                                              i32.add
                                              local.tee 4
                                              call $fn_409
                                              if  ;; label = @22
                                                f64.const -inf (;=-inf;)
                                                f64.const inf (;=inf;)
                                                local.get 2
                                                i32.load8_u
                                                i32.const 45
                                                i32.eq
                                                local.tee 1
                                                select
                                                br 9 (;@13;)
                                              end
                                              f64.const nan (;=nan;)
                                              local.tee 13
                                              local.get 5
                                              i32.load offset=236
                                              i32.const 19769
                                              local.get 5
                                              i32.const 236
                                              i32.add
                                              local.tee 4
                                              call $fn_409
                                              local.tee 1
                                              br_if 8 (;@13;)
                                              drop
                                              i32.const 46
                                              local.set 3
                                              local.get 5
                                              i32.load offset=236
                                              local.tee 4
                                              i32.load8_u
                                              local.tee 7
                                              i32.const 46
                                              i32.ne
                                              local.tee 1
                                              br_if 1 (;@20;)
                                              br 7 (;@14;)
                                            end
                                            local.get 3
                                            i32.const 255
                                            i32.and
                                            i32.const 48
                                            i32.ne
                                            local.tee 4
                                            br_if 5 (;@15;)
                                            local.get 1
                                            i32.load8_u offset=1
                                            local.set 4
                                            local.get 0
                                            i32.load offset=64
                                            i32.eqz
                                            local.tee 3
                                            br_if 3 (;@17;)
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                local.get 4
                                                i32.const 66
                                                i32.eq
                                                br_if 0 (;@22;)
                                                local.get 4
                                                i32.const 79
                                                i32.ne
                                                if  ;; label = @23
                                                  i32.const 16
                                                  local.set 3
                                                  local.get 4
                                                  i32.const 88
                                                  i32.eq
                                                  br_if 2 (;@21;)
                                                  local.get 4
                                                  i32.const 98
                                                  i32.eq
                                                  br_if 1 (;@22;)
                                                  local.get 4
                                                  i32.const 120
                                                  i32.eq
                                                  local.tee 7
                                                  br_if 2 (;@21;)
                                                  local.get 4
                                                  i32.const 111
                                                  i32.ne
                                                  local.tee 3
                                                  br_if 6 (;@17;)
                                                end
                                                i32.const 8
                                                local.set 3
                                                br 1 (;@21;)
                                              end
                                              i32.const 2
                                              local.set 3
                                            end
                                            local.get 5
                                            local.get 1
                                            i32.const 2
                                            i32.add
                                            local.tee 4
                                            i32.store offset=236
                                            local.get 1
                                            i32.load8_u offset=2
                                            local.tee 7
                                            call $fn_116
                                            local.get 3
                                            i32.lt_u
                                            local.tee 1
                                            br_if 2 (;@18;)
                                          end
                                          local.get 5
                                          local.get 7
                                          i32.const 255
                                          i32.and
                                          local.tee 1
                                          i32.store
                                        end
                                        global.get 1
                                        i32.eqz
                                        local.get 8
                                        i32.const 15
                                        i32.eq
                                        i32.or
                                        if  ;; label = @19
                                          local.get 0
                                          local.get 4
                                          i32.const 23834
                                          local.get 5
                                          call $via_QTS_Dump_123
                                          i32.const 15
                                          global.get 1
                                          i32.const 1
                                          i32.eq
                                          br_if 18 (;@1;)
                                          drop
                                        end
                                        global.get 1
                                        i32.eqz
                                        br_if 7 (;@11;)
                                      end
                                      global.get 1
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 2
                                        local.get 5
                                        i32.const 236
                                        i32.add
                                        local.tee 1
                                        i32.const 0
                                        i32.const 3
                                        local.get 5
                                        i32.const 16
                                        i32.add
                                        local.tee 4
                                        call $fn_514
                                        br 5 (;@13;)
                                      end
                                    end
                                    global.get 1
                                    i32.eqz
                                    if  ;; label = @17
                                      i32.const 48
                                      local.set 3
                                      local.get 4
                                      i32.const 58
                                      i32.sub
                                      i32.const 255
                                      i32.and
                                      i32.const 246
                                      i32.lt_u
                                      local.tee 4
                                      br_if 2 (;@15;)
                                    end
                                    global.get 1
                                    i32.eqz
                                    local.get 8
                                    i32.const 16
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      local.get 0
                                      local.get 1
                                      i32.const 10104
                                      i32.const 0
                                      call $via_QTS_Dump_123
                                      i32.const 16
                                      global.get 1
                                      i32.const 1
                                      i32.eq
                                      br_if 16 (;@1;)
                                      drop
                                    end
                                    global.get 1
                                    i32.eqz
                                    br_if 5 (;@11;)
                                  end
                                  global.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 3
                                    i32.const 0
                                    i32.ge_s
                                    local.tee 1
                                    br_if 8 (;@8;)
                                  end
                                  global.get 1
                                  i32.eqz
                                  local.get 8
                                  i32.const 17
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    local.get 0
                                    i32.const 9419
                                    i32.const 0
                                    call $via_QTS_Dump_28
                                    i32.const 17
                                    global.get 1
                                    i32.const 1
                                    i32.eq
                                    br_if 15 (;@1;)
                                    drop
                                  end
                                  global.get 1
                                  i32.eqz
                                  br_if 4 (;@11;)
                                end
                                local.get 4
                                local.get 1
                                global.get 1
                                select
                                local.set 4
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                loop  ;; label = @15
                                  local.get 3
                                  i32.const 58
                                  i32.sub
                                  i32.const 255
                                  i32.and
                                  i32.const 246
                                  i32.ge_u
                                  if  ;; label = @16
                                    local.get 5
                                    local.get 4
                                    i32.const 1
                                    i32.add
                                    local.tee 1
                                    i32.store offset=236
                                    local.get 4
                                    i32.load8_u offset=1
                                    local.set 3
                                    local.get 1
                                    local.set 4
                                    br 1 (;@15;)
                                  end
                                end
                                local.get 3
                                i32.const 255
                                i32.and
                                i32.const 46
                                i32.ne
                                local.set 1
                              end
                              block  ;; label = @14
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 1
                                  br_if 1 (;@14;)
                                  local.get 5
                                  local.get 4
                                  i32.const 1
                                  i32.add
                                  local.tee 1
                                  i32.store offset=236
                                  local.get 4
                                  i32.load8_u offset=1
                                  local.tee 3
                                  i32.const 58
                                  i32.sub
                                  i32.const 255
                                  i32.and
                                  i32.const 245
                                  i32.gt_u
                                  local.tee 4
                                  if  ;; label = @16
                                    loop  ;; label = @17
                                      local.get 3
                                      i32.const 58
                                      i32.sub
                                      i32.const 255
                                      i32.and
                                      i32.const 246
                                      i32.lt_u
                                      if  ;; label = @18
                                        local.get 1
                                        local.set 4
                                        br 4 (;@14;)
                                      else
                                        local.get 5
                                        local.get 1
                                        i32.const 1
                                        i32.add
                                        local.tee 4
                                        i32.store offset=236
                                        local.get 1
                                        i32.load8_u offset=1
                                        local.set 3
                                        local.get 4
                                        local.set 1
                                        br 1 (;@17;)
                                      end
                                      unreachable
                                    end
                                    unreachable
                                  end
                                end
                                global.get 1
                                i32.eqz
                                local.get 8
                                i32.const 18
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 1
                                  i32.const 10073
                                  i32.const 0
                                  call $via_QTS_Dump_123
                                  i32.const 18
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                end
                                global.get 1
                                i32.eqz
                                br_if 3 (;@11;)
                              end
                              global.get 1
                              if (result f64)  ;; label = @14
                                local.get 13
                              else
                                block  ;; label = @15
                                  local.get 3
                                  i32.const 32
                                  i32.or
                                  i32.const 255
                                  i32.and
                                  i32.const 101
                                  i32.ne
                                  br_if 0 (;@15;)
                                  local.get 5
                                  local.get 4
                                  i32.const 1
                                  i32.add
                                  local.tee 3
                                  i32.store offset=236
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      local.get 4
                                      i32.load8_u offset=1
                                      local.tee 1
                                      i32.const 43
                                      i32.sub
                                      local.tee 7
                                      br_table 0 (;@17;) 1 (;@16;) 0 (;@17;) 1 (;@16;)
                                    end
                                    local.get 5
                                    local.get 4
                                    i32.const 2
                                    i32.add
                                    local.tee 3
                                    i32.store offset=236
                                    local.get 4
                                    i32.load8_u offset=2
                                    local.set 1
                                  end
                                  local.get 1
                                  i32.const 58
                                  i32.sub
                                  i32.const 255
                                  i32.and
                                  i32.const 245
                                  i32.le_u
                                  local.tee 4
                                  br_if 3 (;@12;)
                                  loop  ;; label = @16
                                    local.get 1
                                    i32.const 58
                                    i32.sub
                                    i32.const 255
                                    i32.and
                                    i32.const 246
                                    i32.lt_u
                                    br_if 1 (;@15;)
                                    local.get 5
                                    local.get 3
                                    i32.const 1
                                    i32.add
                                    local.tee 4
                                    i32.store offset=236
                                    local.get 3
                                    i32.load8_u offset=1
                                    local.set 1
                                    local.get 4
                                    local.set 3
                                    br 0 (;@16;)
                                  end
                                  unreachable
                                end
                                local.get 2
                                i32.const 0
                                i32.const 10
                                i32.const 0
                                local.get 5
                                i32.const 16
                                i32.add
                                local.tee 1
                                call $fn_514
                              end
                            end
                            local.set 13
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 0
                              i32.const -128
                              i32.store offset=8
                              local.get 13
                              f64.const -0x1p+31 (;=-2.14748e+09;)
                              f64.ge
                              local.tee 4
                              local.get 13
                              f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
                              f64.le
                              i32.and
                              i32.eqz
                              local.tee 1
                              if  ;; label = @14
                                local.get 13
                                i64.reinterpret_f64
                                local.set 14
                                br 4 (;@10;)
                              end
                              local.get 13
                              i64.reinterpret_f64
                              local.tee 14
                              local.get 13
                              i32.trunc_sat_f64_s
                              local.tee 1
                              f64.convert_i32_s
                              i64.reinterpret_f64
                              i64.ne
                              local.tee 4
                              br_if 3 (;@10;)
                              local.get 1
                              i64.extend_i32_u
                              br 4 (;@9;)
                            end
                          end
                          global.get 1
                          i32.eqz
                          local.get 8
                          i32.const 19
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 3
                            i32.const 10144
                            i32.const 0
                            call $via_QTS_Dump_123
                            i32.const 19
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
                          local.get 0
                          i32.const -88
                          i32.store offset=8
                          br 8 (;@3;)
                        end
                      end
                      global.get 1
                      if (result i64)  ;; label = @10
                        local.get 14
                      else
                        i64.const -42949672960
                        local.get 14
                        i64.const 9221120279990763520
                        i64.sub
                        local.get 13
                        i64.reinterpret_f64
                        i64.const 9223372036854775807
                        i64.and
                        i64.const 9218868437227405312
                        i64.gt_u
                        local.tee 1
                        select
                      end
                    end
                    local.set 14
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      local.get 14
                      i64.store offset=16
                      local.get 5
                      i32.load offset=236
                      local.set 2
                      br 2 (;@7;)
                    end
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 0
                    local.get 3
                    i32.store offset=8
                    local.get 2
                    i32.const 1
                    i32.add
                    local.set 2
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 0
                  local.get 2
                  i32.store offset=44
                  i32.const 0
                  br 5 (;@2;)
                end
              end
              local.get 2
              local.get 2
              i32.const 1
              i32.add
              global.get 1
              select
            end
            local.set 2
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 5
              local.get 2
              i32.store offset=8
              br 1 (;@4;)
            end
          end
        end
        local.get 2
        i32.const -1
        global.get 1
        select
      end
      local.set 2
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 5
        i32.const 240
        i32.add
        global.set 0
        local.get 2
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
    local.get 9
    i32.store offset=28
    local.get 6
    local.get 10
    i32.store offset=32
    local.get 6
    local.get 13
    f64.store offset=36 align=4
    local.get 6
    local.get 14
    i64.store offset=44 align=4
    local.get 6
    local.get 11
    i32.store offset=52
    local.get 6
    local.get 12
    i32.store offset=56
    global.get 2
    global.get 2
    i32.load
    i32.const 60
    i32.add
    i32.store
    i32.const 0)
  ;; Function 172
  ;; Direct call path from QTS_Dump
  (func $via_QTS_Dump_172 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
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
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=12
        local.tee 3
        local.get 0
        i32.load offset=8
        local.tee 5
        i32.le_s
        local.set 4
      end
      block (result i32)  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 4
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=16
                local.tee 4
                if  ;; label = @7
                  local.get 1
                  i32.const 65535
                  i32.le_u
                  if  ;; label = @8
                    local.get 0
                    local.get 5
                    i32.const 1
                    i32.add
                    i32.store offset=8
                    local.get 0
                    i32.load offset=4
                    local.get 5
                    i32.const 1
                    i32.shl
                    i32.add
                    local.get 1
                    i32.store16 offset=16
                    i32.const 0
                    return
                  end
                  local.get 3
                  local.get 5
                  i32.const 1
                  i32.add
                  local.tee 3
                  i32.le_s
                  local.tee 4
                  br_if 2 (;@5;)
                  local.get 0
                  local.get 3
                  i32.store offset=8
                  local.get 0
                  i32.load offset=4
                  local.get 5
                  i32.const 1
                  i32.shl
                  i32.add
                  local.get 1
                  i32.const 10
                  i32.shr_u
                  i32.const 10304
                  i32.sub
                  i32.store16 offset=16
                  local.get 0
                  local.get 0
                  i32.load offset=8
                  local.tee 5
                  i32.const 1
                  i32.add
                  i32.store offset=8
                  local.get 0
                  i32.load offset=4
                  local.get 5
                  i32.const 1
                  i32.shl
                  i32.add
                  local.get 1
                  i32.const 1023
                  i32.and
                  i32.const 56320
                  i32.or
                  i32.store16 offset=16
                  i32.const 0
                  return
                end
                local.get 1
                i32.const 255
                i32.gt_u
                br_if 0 (;@6;)
                local.get 0
                local.get 5
                i32.const 1
                i32.add
                i32.store offset=8
                local.get 5
                local.get 0
                i32.load offset=4
                i32.add
                local.get 1
                i32.store8 offset=16
                i32.const 0
                return
              end
              local.get 1
              i32.const 65536
              i32.lt_u
              local.tee 3
              br_if 2 (;@3;)
            end
            local.get 1
            i32.const 10
            i32.shr_u
            i32.const 55232
            i32.add
            local.set 3
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 3
            call $fn_133
            i32.const 0
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 4
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i32.const -1
            local.tee 3
            local.get 4
            br_if 2 (;@2;)
            drop
            local.get 1
            i32.const 1023
            i32.and
            i32.const 56320
            i32.or
            local.set 1
          end
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 1
        i32.eq
        i32.or
        if (result i32)  ;; label = @3
          local.get 0
          local.get 1
          call $fn_133
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        else
          local.get 3
        end
      end
      local.set 3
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
    i32.store offset=4
    local.get 2
    local.get 3
    i32.store offset=8
    local.get 2
    local.get 4
    i32.store offset=12
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store
    i32.const 0)
  ;; Function 173
  ;; Direct call path from QTS_bjson_decode
  (func $via_QTS_bjson_decode_173 (type 14) (param i32 i32 i64) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 32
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
      i32.load offset=16
      local.set 4
      local.get 3
      i32.load offset=20
      local.set 5
      local.get 3
      i32.load offset=24
      local.set 6
      local.get 3
      i32.load offset=28
      local.set 8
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
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 5
        global.set 0
        i32.const -1
        local.set 6
        local.get 5
        i32.const 8
        i32.add
        local.set 4
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 4
        local.get 2
        call $via_QTS_bjson_decode_241
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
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
      if  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 6
          local.get 5
          i64.load offset=8
          local.tee 2
          i64.const 9007199254740992
          i64.ge_u
          local.set 4
        end
        global.get 1
        i32.const 2
        i32.eq
        local.get 8
        local.get 4
        global.get 1
        select
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 7
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 4226
            i32.const 0
            call $fn_51
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          if (result i64)  ;; label = @4
            local.get 2
          else
            i32.const -1
            local.set 6
            i64.const 0
          end
          local.set 2
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          local.get 2
          i64.store
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 5
        i32.const 16
        i32.add
        global.set 0
        local.get 6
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
    local.get 3
    local.get 4
    i32.store offset=16
    local.get 3
    local.get 5
    i32.store offset=20
    local.get 3
    local.get 6
    i32.store offset=24
    local.get 3
    local.get 8
    i32.store offset=28
    global.get 2
    global.get 2
    i32.load
    i32.const 32
    i32.add
    i32.store
    i32.const 0)
  ;; Function 174
  ;; Direct call path from QTS_Dump
  (func $via_QTS_Dump_174 (type 11) (param i32 i64) (result i32)
    (local i32 i32 i32 i32 i64)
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
      i32.load offset=12
      local.set 2
      local.get 3
      i32.load offset=16
      local.set 5
      local.get 3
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
        local.set 4
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=20
        local.set 2
      end
      local.get 2
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load
          local.set 0
        end
        global.get 1
        i32.eqz
        local.get 4
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_20
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i32.const -1
          return
        end
      end
      local.get 2
      local.get 1
      i64.const -4294967296
      i64.and
      i64.const -30064771072
      i64.eq
      global.get 1
      select
      local.set 2
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          br_if 1 (;@2;)
          local.get 0
          i32.load
          local.set 2
        end
        global.get 1
        i32.eqz
        local.get 4
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 2
          local.get 1
          call $fn_65
          i32.const 1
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
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.ne
          local.tee 2
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        local.get 4
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          call $fn_430
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i32.const -1
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.wrap_i64
        local.tee 2
        i32.load offset=4
        i32.const 2147483647
        i32.and
        local.set 5
      end
      global.get 1
      i32.eqz
      local.get 4
      i32.const 3
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 2
        i32.const 0
        local.get 5
        call $fn_77
        i32.const 3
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
        i32.load
        local.set 0
      end
      global.get 1
      i32.eqz
      local.get 4
      i32.const 4
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_20
        i32.const 4
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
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
    local.get 3
    local.get 2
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
  ;; Function 175
  (func $fn_175 (type 14) (param i32 i32 i64) (result i32)
    (local i32 i32)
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
      local.get 4
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        i64.const 0
        i64.const 9007199254740991
        i64.const 0
        call $fn_102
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
      local.get 4
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 2
        call $fn_20
        i32.const 1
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
  ;; Function 176
  (func $fn_176 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i64)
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
      i64.load offset=4 align=4
      local.set 1
      local.get 3
      i32.load offset=12
      local.set 2
      local.get 3
      i32.load offset=16
      local.set 3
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
        local.get 4
      end
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 1
        local.get 2
        local.get 3
        i32.const 2
        call $fn_537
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
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store
    i64.const 0)
  ;; Function 177
  ;; Direct call path from QTS_RuntimeDumpMemoryUsage
  ;; Direct callers in the API: QTS_RuntimeDumpMemoryUsage
  (func $via_QTS_RuntimeDumpMemoryUsage_177 (type 6) (param i32 i32 i32)
    (local i32 i32)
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
      local.set 1
      local.get 3
      i32.load offset=8
      local.set 2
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
        local.set 4
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 3
        global.set 0
        local.get 3
        local.get 2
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
        i32.const 96
        i32.const 0
        call $fn_560
        drop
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
        local.get 3
        i32.const 16
        i32.add
        global.set 0
      end
      return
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
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store)
  ;; Function 178
  (func $fn_178 (type 1) (param i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 1
          local.get 2
          i32.const 2147483647
          i32.and
          i32.store
          i32.const 1
          local.set 2
          br 1 (;@2;)
        end
        local.get 2
        local.get 0
        i32.load offset=16
        local.tee 0
        i32.load offset=44
        i32.ge_u
        br_if 1 (;@1;)
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=56
            local.get 2
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.tee 0
            i32.load offset=8
            i32.const -1073741824
            i32.and
            i32.const 1073741824
            i32.ne
            br_if 0 (;@4;)
            local.get 3
            i32.const 12
            i32.add
            local.get 0
            call $fn_712
            i32.eqz
            br_if 0 (;@4;)
            i32.const 1
            local.get 3
            i32.load offset=12
            local.tee 0
            i32.const -1
            i32.ne
            br_if 1 (;@3;)
            drop
          end
          i32.const 0
          local.set 0
          i32.const 0
        end
        local.set 2
        local.get 1
        local.get 0
        i32.store
      end
      local.get 3
      i32.const 16
      i32.add
      global.set 0
      local.get 2
      return
    end
    i32.const 13990
    i32.const 18527
    i32.const 3216
    i32.const 4246
    call $host_b
    unreachable)
  ;; Function 179
  (func $fn_179 (type 25) (param i32 i64 i64) (result i32)
    (local i32 i32 i32 i32)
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
        local.set 4
      end
      local.get 3
      local.get 1
      i64.const -4294967296
      i64.lt_u
      global.get 1
      select
      local.set 3
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 3
          br_if 1 (;@2;)
          local.get 1
          i32.wrap_i64
          local.tee 3
          i32.load16_u offset=6
          i32.const 4
          i32.sub
          local.tee 5
          i32.const 30
          i32.gt_u
          i32.const 1
          local.get 5
          i32.shl
          i32.const 1073741903
          i32.and
          i32.eqz
          i32.or
          br_if 1 (;@2;)
          local.get 3
          i64.load offset=32
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 4
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_20
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 3
          local.get 2
          i64.store offset=32
          i32.const 0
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
        call $fn_20
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.const 2
      i32.eq
      local.get 3
      local.get 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.ne
      global.get 1
      select
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        local.get 4
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          i32.const 14761
          i32.const 0
          call $fn_23
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        i32.const -1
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
    i32.const 0)
  ;; Function 180
  (func $fn_180 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 1
      i32.load offset=8
      local.tee 2
      i32.const -1073741825
      i32.gt_u
      if  ;; label = @2
        local.get 1
        i32.load offset=12
        local.set 0
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=52
      local.get 2
      local.get 0
      i32.load offset=36
      i32.const 1
      i32.sub
      i32.and
      i32.const 2
      i32.shl
      i32.add
      local.set 2
      local.get 0
      i32.load offset=56
      local.set 3
      loop  ;; label = @2
        local.get 3
        local.get 2
        i32.load
        local.tee 0
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 2
        local.get 1
        i32.eq
        br_if 1 (;@1;)
        local.get 2
        i32.const 12
        i32.add
        local.set 2
        local.get 0
        br_if 0 (;@2;)
      end
      i32.const 22403
      i32.const 18527
      i32.const 2741
      i32.const 4208
      call $host_b
      unreachable
    end
    local.get 0)
  ;; Function 181
  (func $fn_181 (type 1) (param i32 i32 i32) (result i32)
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
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        local.tee 4
        i32.const 16
        i32.add
        local.set 5
        local.get 4
        i32.load offset=8
        local.set 4
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 5
        local.get 1
        local.get 2
        local.get 4
        call_indirect (type 1)
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 1
      end
      global.get 1
      i32.const 2
      i32.eq
      local.get 2
      local.get 2
      i32.eqz
      local.get 1
      i32.or
      i32.eqz
      global.get 1
      select
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        local.get 6
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          call $fn_202
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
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
  ;; Function 182
  (func $fn_182 (type 17) (param i32 i64 i32) (result i64)
    (local i64 i64 i64 i32 i32 i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 44
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 6
      i32.load
      local.set 0
      local.get 6
      i32.load offset=12
      local.set 2
      local.get 6
      i64.load offset=16 align=4
      local.set 3
      local.get 6
      i32.load offset=24
      local.set 8
      local.get 6
      i32.load offset=28
      local.set 9
      local.get 6
      i64.load offset=32 align=4
      local.set 5
      local.get 6
      i32.load offset=40
      local.set 10
      local.get 6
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
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 10
        global.set 0
        local.get 1
        i64.const -4294967296
        i64.lt_u
        local.set 9
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 9
          if  ;; label = @4
            local.get 1
            local.set 3
            br 2 (;@2;)
          end
          local.get 2
          i32.const 15
          i32.and
          local.set 9
          local.get 2
          i32.const 15
          i32.gt_u
          local.set 2
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              global.get 1
              i32.const 1
              local.get 2
              select
              i32.eqz
              br_if 0 (;@5;)
              global.get 1
              i32.eqz
              local.get 7
              i32.eqz
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                i32.const 225
                local.get 1
                i32.const 0
                call $fn_25
                i32.const 0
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
                i64.const -4294967296
                i64.and
                local.tee 3
                i64.const 8589934592
                i64.eq
                local.get 3
                i64.const 12884901888
                i64.eq
                local.tee 8
                i32.or
                local.tee 2
                br_if 1 (;@5;)
                local.get 3
                i64.const 25769803776
                i64.eq
                br_if 2 (;@4;)
                i32.const 74
                i32.const 22
                local.get 9
                i32.const 1
                i32.eq
                select
                i32.const 76
                local.get 9
                select
                local.set 2
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 1
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 2
                call $fn_52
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
                local.get 10
                local.get 3
                i64.store offset=8
                local.get 10
                i32.const 8
                i32.add
                local.set 2
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 5
                local.get 1
                i32.const 1
                local.get 2
                call $fn_62
                i32.const 2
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
                local.get 10
                i64.load offset=8
                local.set 5
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 3
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 5
                call $fn_20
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
                local.get 3
                i64.const -4294967296
                i64.and
                i64.const 25769803776
                i64.eq
                local.tee 2
                br_if 2 (;@4;)
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 4
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                call $fn_20
                i32.const 4
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 3
                i64.const -4294967296
                i64.lt_u
                local.tee 2
                br_if 4 (;@2;)
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 5
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 3
                call $fn_20
                i32.const 5
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 6
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                i32.const 14171
                i32.const 0
                call $fn_23
                i32.const 6
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              br_if 2 (;@3;)
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 9
              i32.const 0
              i32.ne
              local.set 9
              i32.const 0
              local.set 2
            end
            loop  ;; label = @5
              local.get 8
              local.get 2
              i32.const 2
              i32.ne
              global.get 1
              select
              local.tee 8
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 8
                i32.const 59
                i32.const 61
                local.get 2
                local.get 9
                i32.eq
                select
                global.get 1
                select
                local.set 8
                global.get 1
                i32.eqz
                local.get 7
                i32.const 7
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  local.get 8
                  local.get 1
                  i32.const 0
                  call $fn_25
                  i32.const 7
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
                  i64.const -4294967296
                  i64.and
                  i64.const 25769803776
                  i64.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  call $fn_49
                  i32.eqz
                  local.set 8
                end
                block  ;; label = @7
                  global.get 1
                  i32.const 1
                  local.get 8
                  select
                  i32.eqz
                  br_if 0 (;@7;)
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.const 8
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 3
                    local.get 1
                    i32.const 0
                    i32.const 0
                    call $fn_62
                    i32.const 8
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 3
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 3
                    i64.const -4294967296
                    i64.and
                    i64.const 25769803776
                    i64.eq
                    br_if 4 (;@4;)
                    local.get 3
                    i64.const -4294967297
                    i64.gt_u
                    local.tee 8
                    br_if 1 (;@7;)
                  end
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.const 9
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    call $fn_20
                    i32.const 9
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
                local.get 7
                i32.const 10
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 3
                  call $fn_20
                  i32.const 10
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  i32.const 1
                  i32.add
                  local.set 2
                  br 2 (;@5;)
                end
              end
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 11
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              i32.const 14171
              i32.const 0
              call $fn_23
              i32.const 11
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 12
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            call $fn_20
            i32.const 12
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
        end
        local.get 3
        i64.const 25769803776
        global.get 1
        select
        local.set 3
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 10
        i32.const 16
        i32.add
        global.set 0
        local.get 3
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
    i64.store offset=4 align=4
    local.get 6
    local.get 2
    i32.store offset=12
    local.get 6
    local.get 3
    i64.store offset=16 align=4
    local.get 6
    local.get 8
    i32.store offset=24
    local.get 6
    local.get 9
    i32.store offset=28
    local.get 6
    local.get 5
    i64.store offset=32 align=4
    local.get 6
    local.get 10
    i32.store offset=40
    global.get 2
    global.get 2
    i32.load
    i32.const 44
    i32.add
    i32.store
    i64.const 0)
  ;; Function 183
  ;; Direct call path from QTS_bjson_decode
  ;; Direct callers in the API: QTS_bjson_decode
  (func $via_QTS_bjson_decode_183 (type 35) (param i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 76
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
      local.set 6
      local.get 2
      i32.load offset=20
      local.set 7
      local.get 2
      i64.load offset=24 align=4
      local.set 14
      local.get 2
      i64.load offset=32 align=4
      local.set 13
      local.get 2
      i32.load offset=40
      local.set 8
      local.get 2
      i64.load offset=44 align=4
      local.set 16
      local.get 2
      i32.load offset=52
      local.set 9
      local.get 2
      i32.load offset=56
      local.set 10
      local.get 2
      i32.load offset=60
      local.set 11
      local.get 2
      i64.load offset=64 align=4
      local.set 17
      local.get 2
      i32.load offset=72
      local.set 12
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
        local.set 5
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 144
        i32.sub
        local.tee 7
        global.set 0
        local.get 7
        local.get 0
        i32.load
        local.tee 4
        i32.load offset=16
        i32.load offset=128
        i32.lt_u
        local.set 1
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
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
              local.get 4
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
            i64.const 25769803776
            local.set 14
            local.get 7
            i32.const 30
            i32.add
            local.set 1
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            call $via_QTS_bjson_decode_203
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 1
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 1
            br_if 2 (;@2;)
            local.get 7
            i32.load8_u offset=30
            local.tee 1
            i32.const 1
            i32.sub
            local.set 6
            i64.const 8589934592
            local.set 14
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
                                                  global.get 1
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    block  ;; label = @25
                                                      block  ;; label = @26
                                                        block  ;; label = @27
                                                          local.get 6
                                                          br_table 25 (;@2;) 0 (;@27;) 1 (;@26;) 1 (;@26;) 2 (;@25;) 4 (;@23;) 5 (;@22;) 8 (;@19;) 9 (;@18;) 15 (;@12;) 9 (;@18;) 6 (;@21;) 7 (;@20;) 10 (;@17;) 11 (;@16;) 12 (;@15;) 13 (;@14;) 14 (;@13;) 16 (;@11;) 17 (;@10;)
                                                        end
                                                        i64.const 12884901888
                                                        local.set 14
                                                        br 24 (;@2;)
                                                      end
                                                      local.get 1
                                                      i32.const 3
                                                      i32.ne
                                                      i64.extend_i32_u
                                                      i64.const 4294967296
                                                      i64.or
                                                      local.set 14
                                                      br 23 (;@2;)
                                                    end
                                                    local.get 7
                                                    i32.const 32
                                                    i32.add
                                                    local.get 0
                                                    i32.load offset=8
                                                    local.tee 6
                                                    local.get 0
                                                    i32.load offset=12
                                                    local.tee 3
                                                    call $fn_548
                                                    local.tee 4
                                                    i32.const 0
                                                    i32.ge_s
                                                    local.tee 1
                                                    if  ;; label = @25
                                                      local.get 0
                                                      local.get 4
                                                      local.get 0
                                                      i32.load offset=8
                                                      i32.add
                                                      i32.store offset=8
                                                      local.get 7
                                                      i64.load32_u offset=32
                                                      local.set 14
                                                      br 23 (;@2;)
                                                    end
                                                  end
                                                  global.get 1
                                                  i32.eqz
                                                  local.get 5
                                                  i32.const 2
                                                  i32.eq
                                                  i32.or
                                                  if  ;; label = @24
                                                    local.get 0
                                                    call $via_QTS_bjson_decode_206
                                                    i32.const 2
                                                    global.get 1
                                                    i32.const 1
                                                    i32.eq
                                                    br_if 23 (;@1;)
                                                    drop
                                                  end
                                                  global.get 1
                                                  i32.eqz
                                                  br_if 20 (;@3;)
                                                end
                                                local.get 1
                                                local.get 7
                                                i32.const 32
                                                i32.add
                                                global.get 1
                                                select
                                                local.set 1
                                                global.get 1
                                                i32.eqz
                                                local.get 5
                                                i32.const 3
                                                i32.eq
                                                i32.or
                                                if  ;; label = @23
                                                  local.get 0
                                                  local.get 1
                                                  call $via_QTS_bjson_decode_821
                                                  i32.const 3
                                                  global.get 1
                                                  i32.const 1
                                                  i32.eq
                                                  br_if 22 (;@1;)
                                                  drop
                                                  local.set 0
                                                end
                                                global.get 1
                                                i32.eqz
                                                if  ;; label = @23
                                                  local.get 0
                                                  br_if 20 (;@3;)
                                                  i64.const -42949672960
                                                  local.get 7
                                                  i64.load offset=32
                                                  local.tee 14
                                                  i64.const 9221120279990763520
                                                  i64.sub
                                                  local.get 14
                                                  i64.const 9223372036854775807
                                                  i64.and
                                                  i64.const 9218868437227405312
                                                  i64.gt_u
                                                  select
                                                  local.set 14
                                                  br 21 (;@2;)
                                                end
                                              end
                                              global.get 1
                                              i32.eqz
                                              local.get 5
                                              i32.const 4
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 0
                                                call $via_QTS_bjson_decode_771
                                                i32.const 4
                                                global.get 1
                                                i32.const 1
                                                i32.eq
                                                br_if 21 (;@1;)
                                                drop
                                                local.set 0
                                              end
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 0
                                                i64.extend_i32_u
                                                i64.const -30064771072
                                                i64.or
                                                i64.const 25769803776
                                                local.get 0
                                                select
                                                local.set 14
                                                br 20 (;@2;)
                                              end
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 0
                                              i32.load8_u offset=33
                                              i32.eqz
                                              local.tee 6
                                              br_if 11 (;@10;)
                                              local.get 0
                                              i32.load
                                              local.set 8
                                              local.get 7
                                              i32.const 36
                                              i32.add
                                              i32.const 0
                                              i32.const 84
                                              memory.fill
                                              local.get 7
                                              i32.const 1
                                              i32.store offset=32
                                              i64.const 12884901888
                                              local.set 14
                                              local.get 7
                                              i32.const 136
                                              i32.add
                                              local.set 1
                                            end
                                            global.get 1
                                            i32.eqz
                                            local.get 5
                                            i32.const 5
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              local.get 0
                                              local.get 1
                                              call $via_QTS_bjson_decode_820
                                              i32.const 5
                                              global.get 1
                                              i32.const 1
                                              i32.eq
                                              br_if 20 (;@1;)
                                              drop
                                              local.set 1
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 1
                                              br_if 17 (;@4;)
                                              local.get 7
                                              i32.load16_u offset=136
                                              local.tee 4
                                              i32.const 2047
                                              i32.and
                                              local.set 6
                                              local.get 7
                                              local.get 6
                                              local.get 4
                                              i32.const 1
                                              i32.shl
                                              i32.const 4096
                                              i32.and
                                              local.tee 3
                                              i32.or
                                              local.tee 6
                                              local.get 0
                                              i32.load offset=32
                                              i32.const 5
                                              i32.shr_u
                                              i32.const 2048
                                              i32.and
                                              i32.or
                                              i32.store16 offset=49 align=1
                                              local.get 7
                                              i32.const 31
                                              i32.add
                                              local.set 1
                                            end
                                            global.get 1
                                            i32.eqz
                                            local.get 5
                                            i32.const 6
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              local.get 0
                                              local.get 1
                                              call $via_QTS_bjson_decode_203
                                              i32.const 6
                                              global.get 1
                                              i32.const 1
                                              i32.eq
                                              br_if 20 (;@1;)
                                              drop
                                              local.set 1
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 1
                                              br_if 17 (;@4;)
                                              local.get 7
                                              local.get 7
                                              i32.load8_u offset=31
                                              i32.store8 offset=48
                                              local.get 7
                                              i32.const 60
                                              i32.add
                                              local.set 1
                                            end
                                            global.get 1
                                            i32.eqz
                                            local.get 5
                                            i32.const 7
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              local.get 0
                                              local.get 1
                                              call $via_QTS_bjson_decode_184
                                              i32.const 7
                                              global.get 1
                                              i32.const 1
                                              i32.eq
                                              br_if 20 (;@1;)
                                              drop
                                              local.set 1
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 1
                                              br_if 17 (;@4;)
                                              local.get 7
                                              i32.const 72
                                              i32.add
                                              local.set 1
                                            end
                                            global.get 1
                                            i32.eqz
                                            local.get 5
                                            i32.const 8
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              local.get 0
                                              local.get 1
                                              call $via_QTS_bjson_decode_295
                                              i32.const 8
                                              global.get 1
                                              i32.const 1
                                              i32.eq
                                              br_if 20 (;@1;)
                                              drop
                                              local.set 1
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 1
                                              br_if 17 (;@4;)
                                              local.get 7
                                              i32.const 74
                                              i32.add
                                              local.set 1
                                            end
                                            global.get 1
                                            i32.eqz
                                            local.get 5
                                            i32.const 9
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              local.get 0
                                              local.get 1
                                              call $via_QTS_bjson_decode_295
                                              i32.const 9
                                              global.get 1
                                              i32.const 1
                                              i32.eq
                                              br_if 20 (;@1;)
                                              drop
                                              local.set 1
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 1
                                              br_if 17 (;@4;)
                                              local.get 7
                                              i32.const 76
                                              i32.add
                                              local.set 1
                                            end
                                            global.get 1
                                            i32.eqz
                                            local.get 5
                                            i32.const 10
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              local.get 0
                                              local.get 1
                                              call $via_QTS_bjson_decode_295
                                              i32.const 10
                                              global.get 1
                                              i32.const 1
                                              i32.eq
                                              br_if 20 (;@1;)
                                              drop
                                              local.set 1
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 1
                                              br_if 17 (;@4;)
                                              local.get 7
                                              i32.const 78
                                              i32.add
                                              local.set 1
                                            end
                                            global.get 1
                                            i32.eqz
                                            local.get 5
                                            i32.const 11
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              local.get 0
                                              local.get 1
                                              call $via_QTS_bjson_decode_295
                                              i32.const 11
                                              global.get 1
                                              i32.const 1
                                              i32.eq
                                              br_if 20 (;@1;)
                                              drop
                                              local.set 1
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 1
                                              br_if 17 (;@4;)
                                              local.get 7
                                              i32.const 80
                                              i32.add
                                              local.set 1
                                            end
                                            global.get 1
                                            i32.eqz
                                            local.get 5
                                            i32.const 12
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              local.get 0
                                              local.get 1
                                              call $via_QTS_bjson_decode_295
                                              i32.const 12
                                              global.get 1
                                              i32.const 1
                                              i32.eq
                                              br_if 20 (;@1;)
                                              drop
                                              local.set 1
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 1
                                              br_if 17 (;@4;)
                                              local.get 7
                                              i32.const 96
                                              i32.add
                                              local.set 1
                                            end
                                            global.get 1
                                            i32.eqz
                                            local.get 5
                                            i32.const 13
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              local.get 0
                                              local.get 1
                                              call $via_QTS_bjson_decode_63
                                              i32.const 13
                                              global.get 1
                                              i32.const 1
                                              i32.eq
                                              br_if 20 (;@1;)
                                              drop
                                              local.set 1
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 1
                                              br_if 17 (;@4;)
                                              local.get 7
                                              i32.const 92
                                              i32.add
                                              local.set 1
                                            end
                                            global.get 1
                                            i32.eqz
                                            local.get 5
                                            i32.const 14
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              local.get 0
                                              local.get 1
                                              call $via_QTS_bjson_decode_63
                                              i32.const 14
                                              global.get 1
                                              i32.const 1
                                              i32.eq
                                              br_if 20 (;@1;)
                                              drop
                                              local.set 1
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 1
                                              br_if 17 (;@4;)
                                              local.get 7
                                              i32.const 56
                                              i32.add
                                              local.set 1
                                            end
                                            global.get 1
                                            i32.eqz
                                            local.get 5
                                            i32.const 15
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              local.get 0
                                              local.get 1
                                              call $via_QTS_bjson_decode_63
                                              i32.const 15
                                              global.get 1
                                              i32.const 1
                                              i32.eq
                                              br_if 20 (;@1;)
                                              drop
                                              local.set 1
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 1
                                              br_if 17 (;@4;)
                                              local.get 7
                                              i32.const 140
                                              i32.add
                                              local.set 1
                                            end
                                            global.get 1
                                            i32.eqz
                                            local.get 5
                                            i32.const 16
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              local.get 0
                                              local.get 1
                                              call $via_QTS_bjson_decode_63
                                              i32.const 16
                                              global.get 1
                                              i32.const 1
                                              i32.eq
                                              br_if 20 (;@1;)
                                              drop
                                              local.set 1
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 1
                                              br_if 17 (;@4;)
                                              i32.const 88
                                              i32.const 68
                                              local.get 7
                                              i32.load16_u offset=49 align=1
                                              local.tee 4
                                              i32.const 1024
                                              i32.and
                                              select
                                              local.tee 9
                                              local.get 7
                                              i32.load offset=92
                                              i32.const 3
                                              i32.shl
                                              i32.add
                                              local.tee 6
                                              local.get 7
                                              i32.load offset=140
                                              local.tee 1
                                              i32.const 12
                                              i32.mul
                                              i32.add
                                              local.tee 3
                                              local.get 7
                                              i32.load offset=96
                                              i32.const 3
                                              i32.shl
                                              i32.add
                                              local.tee 10
                                              i32.const 0
                                              local.get 7
                                              i32.load offset=56
                                              local.tee 11
                                              local.get 4
                                              i32.const 2048
                                              i32.and
                                              select
                                              i32.add
                                              local.set 4
                                            end
                                            global.get 1
                                            i32.eqz
                                            local.get 5
                                            i32.const 17
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              local.get 8
                                              local.get 4
                                              call $fn_64
                                              i32.const 17
                                              global.get 1
                                              i32.const 1
                                              i32.eq
                                              br_if 20 (;@1;)
                                              drop
                                              local.set 4
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 4
                                              i32.eqz
                                              br_if 18 (;@3;)
                                              local.get 4
                                              local.get 7
                                              i32.const 32
                                              i32.add
                                              i32.const 68
                                              memory.copy
                                              local.get 4
                                              i32.const 1
                                              i32.store
                                              local.get 1
                                              if  ;; label = @22
                                                local.get 4
                                                local.get 4
                                                local.get 6
                                                i32.add
                                                i32.store offset=32
                                              end
                                              local.get 4
                                              i32.load offset=64
                                              local.tee 6
                                              if  ;; label = @22
                                                local.get 4
                                                local.get 3
                                                local.get 4
                                                i32.add
                                                i32.store offset=36
                                              end
                                              local.get 4
                                              i32.load offset=60
                                              if  ;; label = @22
                                                local.get 4
                                                local.get 4
                                                local.get 9
                                                i32.add
                                                i32.store offset=56
                                              end
                                              local.get 8
                                              i32.load offset=16
                                              local.set 9
                                              local.get 4
                                              local.get 4
                                              i32.load8_u offset=4
                                              i32.const 224
                                              i32.and
                                              i32.const 1
                                              i32.or
                                              i32.store8 offset=4
                                              local.get 9
                                              i32.load offset=80
                                              local.tee 3
                                              local.get 4
                                              i32.const 8
                                              i32.add
                                              local.tee 11
                                              i32.store offset=4
                                              local.get 4
                                              local.get 9
                                              i32.const 80
                                              i32.add
                                              local.tee 12
                                              i32.store offset=12
                                              local.get 4
                                              local.get 3
                                              i32.store offset=8
                                              local.get 9
                                              local.get 11
                                              i32.store offset=80
                                              local.get 4
                                              i64.extend_i32_u
                                              local.tee 13
                                              i64.const -8589934592
                                              i64.or
                                              local.set 14
                                            end
                                            local.get 1
                                            global.get 1
                                            i32.const 2
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 1
                                                i32.const 0
                                                local.get 1
                                                i32.const 0
                                                i32.gt_s
                                                local.tee 3
                                                select
                                                local.set 9
                                                i32.const 0
                                                local.set 6
                                              end
                                              loop  ;; label = @22
                                                local.get 1
                                                local.get 6
                                                local.get 9
                                                i32.ne
                                                global.get 1
                                                select
                                                local.tee 1
                                                global.get 1
                                                i32.const 2
                                                i32.eq
                                                i32.or
                                                if  ;; label = @23
                                                  global.get 1
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 6
                                                    i32.const 12
                                                    i32.mul
                                                    local.tee 3
                                                    local.get 4
                                                    i32.load offset=32
                                                    i32.add
                                                    local.set 1
                                                  end
                                                  global.get 1
                                                  i32.eqz
                                                  local.get 5
                                                  i32.const 18
                                                  i32.eq
                                                  i32.or
                                                  if  ;; label = @24
                                                    local.get 0
                                                    local.get 1
                                                    call $via_QTS_bjson_decode_184
                                                    i32.const 18
                                                    global.get 1
                                                    i32.const 1
                                                    i32.eq
                                                    br_if 23 (;@1;)
                                                    drop
                                                    local.set 3
                                                  end
                                                  global.get 1
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 3
                                                    br_if 20 (;@4;)
                                                    local.get 1
                                                    i32.const 4
                                                    i32.add
                                                    local.set 3
                                                  end
                                                  global.get 1
                                                  i32.eqz
                                                  local.get 5
                                                  i32.const 19
                                                  i32.eq
                                                  i32.or
                                                  if  ;; label = @24
                                                    local.get 0
                                                    local.get 3
                                                    call $via_QTS_bjson_decode_63
                                                    i32.const 19
                                                    global.get 1
                                                    i32.const 1
                                                    i32.eq
                                                    br_if 23 (;@1;)
                                                    drop
                                                    local.set 3
                                                  end
                                                  global.get 1
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 3
                                                    br_if 20 (;@4;)
                                                    local.get 1
                                                    local.get 1
                                                    i32.load offset=4
                                                    i32.const 1
                                                    i32.sub
                                                    i32.store offset=4
                                                    local.get 1
                                                    i32.const 10
                                                    i32.add
                                                    local.set 3
                                                  end
                                                  global.get 1
                                                  i32.eqz
                                                  local.get 5
                                                  i32.const 20
                                                  i32.eq
                                                  i32.or
                                                  if  ;; label = @24
                                                    local.get 0
                                                    local.get 3
                                                    call $via_QTS_bjson_decode_295
                                                    i32.const 20
                                                    global.get 1
                                                    i32.const 1
                                                    i32.eq
                                                    br_if 23 (;@1;)
                                                    drop
                                                    local.set 3
                                                  end
                                                  global.get 1
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 3
                                                    br_if 20 (;@4;)
                                                    local.get 7
                                                    i32.const 31
                                                    i32.add
                                                    local.set 3
                                                  end
                                                  global.get 1
                                                  i32.eqz
                                                  local.get 5
                                                  i32.const 21
                                                  i32.eq
                                                  i32.or
                                                  if  ;; label = @24
                                                    local.get 0
                                                    local.get 3
                                                    call $via_QTS_bjson_decode_203
                                                    i32.const 21
                                                    global.get 1
                                                    i32.const 1
                                                    i32.eq
                                                    br_if 23 (;@1;)
                                                    drop
                                                    local.set 3
                                                  end
                                                  global.get 1
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 3
                                                    br_if 20 (;@4;)
                                                    local.get 1
                                                    local.set 3
                                                    local.get 7
                                                    i32.load8_u offset=31
                                                    local.tee 1
                                                    i32.const 4
                                                    i32.shl
                                                    local.set 11
                                                    local.get 3
                                                    local.get 11
                                                    local.get 1
                                                    i32.const 4
                                                    i32.shr_u
                                                    i32.or
                                                    local.tee 1
                                                    i32.store8 offset=8
                                                    local.get 6
                                                    i32.const 1
                                                    i32.add
                                                    local.set 6
                                                    br 2 (;@22;)
                                                  end
                                                end
                                              end
                                              global.get 1
                                              if (result i32)  ;; label = @22
                                                local.get 6
                                              else
                                                local.get 4
                                                i32.load offset=64
                                              end
                                              local.set 6
                                            end
                                            local.get 1
                                            local.get 6
                                            i32.eqz
                                            global.get 1
                                            select
                                            local.set 1
                                            block  ;; label = @21
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 1
                                                br_if 1 (;@21;)
                                                i32.const 0
                                                local.set 1
                                              end
                                              loop  ;; label = @22
                                                global.get 1
                                                i32.eqz
                                                if  ;; label = @23
                                                  local.get 1
                                                  local.get 6
                                                  i32.ge_s
                                                  local.tee 6
                                                  br_if 2 (;@21;)
                                                  local.get 4
                                                  i32.load offset=36
                                                  local.get 1
                                                  i32.const 3
                                                  i32.shl
                                                  i32.add
                                                  local.tee 6
                                                  i32.const 4
                                                  i32.add
                                                  local.set 3
                                                end
                                                global.get 1
                                                i32.eqz
                                                local.get 5
                                                i32.const 22
                                                i32.eq
                                                i32.or
                                                if  ;; label = @23
                                                  local.get 0
                                                  local.get 3
                                                  call $via_QTS_bjson_decode_184
                                                  i32.const 22
                                                  global.get 1
                                                  i32.const 1
                                                  i32.eq
                                                  br_if 22 (;@1;)
                                                  drop
                                                  local.set 3
                                                end
                                                global.get 1
                                                i32.eqz
                                                if  ;; label = @23
                                                  local.get 3
                                                  br_if 19 (;@4;)
                                                  local.get 7
                                                  i32.const 128
                                                  i32.add
                                                  local.set 3
                                                end
                                                global.get 1
                                                i32.eqz
                                                local.get 5
                                                i32.const 23
                                                i32.eq
                                                i32.or
                                                if  ;; label = @23
                                                  local.get 0
                                                  local.get 3
                                                  call $via_QTS_bjson_decode_63
                                                  i32.const 23
                                                  global.get 1
                                                  i32.const 1
                                                  i32.eq
                                                  br_if 22 (;@1;)
                                                  drop
                                                  local.set 3
                                                end
                                                global.get 1
                                                i32.eqz
                                                if  ;; label = @23
                                                  local.get 3
                                                  br_if 19 (;@4;)
                                                  local.get 6
                                                  local.get 7
                                                  i32.load offset=128
                                                  i32.store16 offset=2
                                                  local.get 7
                                                  i32.const 136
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
                                                  local.get 0
                                                  local.get 3
                                                  call $via_QTS_bjson_decode_820
                                                  i32.const 24
                                                  global.get 1
                                                  i32.const 1
                                                  i32.eq
                                                  br_if 22 (;@1;)
                                                  drop
                                                  local.set 3
                                                end
                                                global.get 1
                                                i32.eqz
                                                if  ;; label = @23
                                                  local.get 3
                                                  br_if 19 (;@4;)
                                                  local.get 6
                                                  local.tee 3
                                                  i32.load16_u
                                                  i32.const 61664
                                                  i32.and
                                                  local.get 7
                                                  i32.load16_u offset=136
                                                  local.tee 6
                                                  i32.const 7
                                                  i32.and
                                                  i32.or
                                                  local.get 6
                                                  i32.const 1
                                                  i32.shl
                                                  i32.const 16
                                                  i32.and
                                                  i32.or
                                                  local.get 6
                                                  i32.const 1
                                                  i32.shr_u
                                                  i32.const 8
                                                  i32.and
                                                  local.tee 11
                                                  i32.or
                                                  local.set 9
                                                  local.get 3
                                                  local.get 9
                                                  local.get 6
                                                  i32.const 3
                                                  i32.shl
                                                  i32.const 3840
                                                  i32.and
                                                  i32.or
                                                  i32.store16
                                                  local.get 1
                                                  i32.const 1
                                                  i32.add
                                                  local.set 1
                                                  local.get 4
                                                  i32.load offset=64
                                                  local.set 6
                                                  br 1 (;@22;)
                                                end
                                              end
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 4
                                              i32.load offset=24
                                              local.set 6
                                              local.get 0
                                              i32.load8_u offset=34
                                              local.set 1
                                            end
                                            block  ;; label = @21
                                              local.get 1
                                              global.get 1
                                              i32.const 2
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                global.get 1
                                                i32.eqz
                                                if  ;; label = @23
                                                  local.get 6
                                                  local.get 0
                                                  i32.load offset=12
                                                  local.get 0
                                                  i32.load offset=8
                                                  local.tee 9
                                                  i32.sub
                                                  i32.gt_u
                                                  local.set 1
                                                end
                                                local.get 1
                                                global.get 1
                                                i32.const 2
                                                i32.eq
                                                i32.or
                                                if  ;; label = @23
                                                  global.get 1
                                                  i32.eqz
                                                  local.get 5
                                                  i32.const 25
                                                  i32.eq
                                                  i32.or
                                                  if  ;; label = @24
                                                    local.get 0
                                                    call $via_QTS_bjson_decode_206
                                                    i32.const 25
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
                                                global.get 1
                                                i32.eqz
                                                if  ;; label = @23
                                                  local.get 0
                                                  local.get 6
                                                  local.get 9
                                                  i32.add
                                                  local.tee 1
                                                  i32.store offset=8
                                                  br 2 (;@21;)
                                                end
                                              end
                                              local.get 9
                                              local.get 4
                                              local.get 10
                                              i32.add
                                              global.get 1
                                              select
                                              local.set 9
                                              global.get 1
                                              i32.eqz
                                              local.get 5
                                              i32.const 26
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 0
                                                local.get 9
                                                local.get 6
                                                call $via_QTS_bjson_decode_578
                                                i32.const 26
                                                global.get 1
                                                i32.const 1
                                                i32.eq
                                                br_if 21 (;@1;)
                                                drop
                                                local.set 1
                                              end
                                              global.get 1
                                              i32.const 1
                                              local.get 1
                                              select
                                              i32.eqz
                                              br_if 17 (;@4;)
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 4
                                              local.get 9
                                              i32.store offset=20
                                              i32.const 0
                                              local.set 1
                                            end
                                            loop  ;; label = @21
                                              local.get 3
                                              local.get 1
                                              local.get 6
                                              i32.lt_u
                                              global.get 1
                                              select
                                              local.tee 3
                                              global.get 1
                                              i32.const 2
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                global.get 1
                                                i32.eqz
                                                if  ;; label = @23
                                                  local.get 1
                                                  local.get 9
                                                  i32.add
                                                  local.tee 3
                                                  i32.load8_u
                                                  local.tee 10
                                                  i32.const 19
                                                  i32.add
                                                  local.get 10
                                                  local.get 10
                                                  i32.const 177
                                                  i32.gt_u
                                                  local.tee 12
                                                  select
                                                  i32.const 2
                                                  i32.shl
                                                  local.tee 10
                                                  i32.load8_u offset=27968
                                                  local.set 11
                                                  local.get 10
                                                  i32.load8_u offset=27971
                                                  i32.const 23
                                                  i32.sub
                                                  i32.const 255
                                                  i32.and
                                                  i32.const 4
                                                  i32.gt_u
                                                  local.set 10
                                                end
                                                block  ;; label = @23
                                                  global.get 1
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 10
                                                    br_if 1 (;@23;)
                                                    local.get 3
                                                    i32.load offset=1 align=1
                                                    local.set 10
                                                    local.get 0
                                                    i32.load8_u offset=34
                                                    local.tee 12
                                                    if  ;; label = @25
                                                      local.get 0
                                                      i32.load
                                                      local.get 10
                                                      call $fn_33
                                                      local.set 3
                                                      br 2 (;@23;)
                                                    end
                                                    local.get 7
                                                    i32.const 128
                                                    i32.add
                                                    local.set 12
                                                  end
                                                  global.get 1
                                                  i32.eqz
                                                  local.get 5
                                                  i32.const 27
                                                  i32.eq
                                                  i32.or
                                                  if  ;; label = @24
                                                    local.get 0
                                                    local.get 12
                                                    local.get 10
                                                    call $via_QTS_bjson_decode_819
                                                    i32.const 27
                                                    global.get 1
                                                    i32.const 1
                                                    i32.eq
                                                    br_if 23 (;@1;)
                                                    drop
                                                    local.set 10
                                                  end
                                                  global.get 1
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 10
                                                    if  ;; label = @25
                                                      local.get 4
                                                      local.get 1
                                                      i32.store offset=24
                                                      br 21 (;@4;)
                                                    end
                                                    local.get 3
                                                    local.get 7
                                                    i32.load offset=128
                                                    local.tee 10
                                                    i32.store offset=1 align=1
                                                  end
                                                end
                                                global.get 1
                                                i32.eqz
                                                if  ;; label = @23
                                                  local.get 1
                                                  local.get 11
                                                  i32.add
                                                  local.set 1
                                                  br 2 (;@21;)
                                                end
                                              end
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 4
                                              i32.load8_u offset=18
                                              i32.const 4
                                              i32.and
                                              i32.eqz
                                              local.set 1
                                            end
                                            block  ;; label = @21
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 1
                                                br_if 1 (;@21;)
                                                local.get 4
                                                i32.const 68
                                                i32.add
                                                local.set 1
                                              end
                                              global.get 1
                                              i32.eqz
                                              local.get 5
                                              i32.const 28
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 0
                                                local.get 1
                                                call $via_QTS_bjson_decode_184
                                                i32.const 28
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
                                                br_if 18 (;@4;)
                                                local.get 4
                                                i32.const 76
                                                i32.add
                                                local.set 1
                                              end
                                              global.get 1
                                              i32.eqz
                                              local.get 5
                                              i32.const 29
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 0
                                                local.get 1
                                                call $via_QTS_bjson_decode_63
                                                i32.const 29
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
                                                br_if 18 (;@4;)
                                                local.get 4
                                                i32.load offset=76
                                                local.set 1
                                              end
                                              local.get 1
                                              global.get 1
                                              i32.const 2
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                global.get 1
                                                i32.eqz
                                                local.get 5
                                                i32.const 30
                                                i32.eq
                                                i32.or
                                                if  ;; label = @23
                                                  local.get 8
                                                  local.get 1
                                                  call $fn_64
                                                  i32.const 30
                                                  global.get 1
                                                  i32.const 1
                                                  i32.eq
                                                  br_if 22 (;@1;)
                                                  drop
                                                  local.set 1
                                                end
                                                global.get 1
                                                i32.eqz
                                                if  ;; label = @23
                                                  local.get 4
                                                  local.get 1
                                                  i32.store offset=80
                                                  local.get 1
                                                  i32.eqz
                                                  br_if 19 (;@4;)
                                                  local.get 4
                                                  i32.load offset=76
                                                  local.set 6
                                                end
                                                global.get 1
                                                i32.eqz
                                                local.get 5
                                                i32.const 31
                                                i32.eq
                                                i32.or
                                                if  ;; label = @23
                                                  local.get 0
                                                  local.get 1
                                                  local.get 6
                                                  call $via_QTS_bjson_decode_578
                                                  i32.const 31
                                                  global.get 1
                                                  i32.const 1
                                                  i32.eq
                                                  br_if 22 (;@1;)
                                                  drop
                                                  local.set 1
                                                end
                                                global.get 1
                                                i32.const 1
                                                local.get 1
                                                select
                                                i32.eqz
                                                br_if 18 (;@4;)
                                              end
                                              local.get 1
                                              local.get 4
                                              i32.const 72
                                              i32.add
                                              global.get 1
                                              select
                                              local.set 1
                                              global.get 1
                                              i32.eqz
                                              local.get 5
                                              i32.const 32
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 0
                                                local.get 1
                                                call $via_QTS_bjson_decode_63
                                                i32.const 32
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
                                                br_if 18 (;@4;)
                                                local.get 4
                                                i32.load offset=72
                                                local.tee 1
                                                i32.eqz
                                                local.tee 6
                                                br_if 1 (;@21;)
                                              end
                                              global.get 1
                                              i32.eqz
                                              local.get 5
                                              i32.const 33
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 8
                                                local.get 1
                                                call $fn_64
                                                i32.const 33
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
                                                local.get 4
                                                local.get 1
                                                i32.store offset=84
                                                local.get 1
                                                i32.eqz
                                                br_if 18 (;@4;)
                                                local.get 4
                                                i32.load offset=72
                                                local.set 6
                                              end
                                              global.get 1
                                              i32.eqz
                                              local.get 5
                                              i32.const 34
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 0
                                                local.get 1
                                                local.get 6
                                                call $via_QTS_bjson_decode_578
                                                i32.const 34
                                                global.get 1
                                                i32.const 1
                                                i32.eq
                                                br_if 21 (;@1;)
                                                drop
                                                local.set 1
                                              end
                                              global.get 1
                                              i32.const 1
                                              local.get 1
                                              select
                                              i32.eqz
                                              br_if 17 (;@4;)
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 4
                                              i32.load offset=60
                                              local.tee 6
                                              i32.eqz
                                              local.set 1
                                            end
                                            block  ;; label = @21
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 1
                                                br_if 1 (;@21;)
                                                i32.const 0
                                                local.set 1
                                              end
                                              loop  ;; label = @22
                                                global.get 1
                                                i32.eqz
                                                if  ;; label = @23
                                                  local.get 1
                                                  local.get 6
                                                  i32.ge_s
                                                  local.tee 6
                                                  br_if 2 (;@21;)
                                                end
                                                global.get 1
                                                i32.eqz
                                                local.get 5
                                                i32.const 35
                                                i32.eq
                                                i32.or
                                                if  ;; label = @23
                                                  local.get 0
                                                  call $via_QTS_bjson_decode_183
                                                  i32.const 35
                                                  global.get 1
                                                  i32.const 1
                                                  i32.eq
                                                  br_if 22 (;@1;)
                                                  drop
                                                  local.set 13
                                                end
                                                global.get 1
                                                i32.eqz
                                                if  ;; label = @23
                                                  local.get 13
                                                  i64.const -4294967296
                                                  i64.and
                                                  local.tee 16
                                                  i64.const 25769803776
                                                  i64.eq
                                                  br_if 19 (;@4;)
                                                  local.get 1
                                                  i32.const 3
                                                  i32.shl
                                                  local.tee 3
                                                  local.get 4
                                                  i32.load offset=56
                                                  i32.add
                                                  local.get 13
                                                  i64.store
                                                  local.get 1
                                                  i32.const 1
                                                  i32.add
                                                  local.set 1
                                                  local.get 4
                                                  i32.load offset=60
                                                  local.set 6
                                                  br 1 (;@22;)
                                                end
                                              end
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 8
                                              local.get 8
                                              i32.load
                                              i32.const 1
                                              i32.add
                                              i32.store
                                              local.get 4
                                              local.get 8
                                              i32.store offset=52
                                              br 19 (;@2;)
                                            end
                                          end
                                          global.get 1
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 0
                                            i32.load8_u offset=33
                                            i32.eqz
                                            local.tee 6
                                            br_if 10 (;@10;)
                                            local.get 0
                                            i32.load
                                            local.set 6
                                            i64.const 25769803776
                                            local.set 14
                                            local.get 7
                                            i32.const 32
                                            i32.add
                                            local.set 1
                                          end
                                          global.get 1
                                          i32.eqz
                                          local.get 5
                                          i32.const 36
                                          i32.eq
                                          i32.or
                                          if  ;; label = @20
                                            local.get 0
                                            local.get 1
                                            call $via_QTS_bjson_decode_184
                                            i32.const 36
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
                                            br_if 18 (;@2;)
                                            local.get 7
                                            i32.load offset=32
                                            local.set 1
                                          end
                                          global.get 1
                                          i32.eqz
                                          local.get 5
                                          i32.const 37
                                          i32.eq
                                          i32.or
                                          if  ;; label = @20
                                            local.get 6
                                            local.get 1
                                            call $via_QTS_bjson_decode_657
                                            i32.const 37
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
                                            br_if 18 (;@2;)
                                            local.get 4
                                            local.get 4
                                            i32.load
                                            i32.const 1
                                            i32.add
                                            i32.store
                                            local.get 4
                                            i64.extend_i32_u
                                            i64.const -12884901888
                                            i64.or
                                            local.set 13
                                            local.get 4
                                            i32.const 32
                                            i32.add
                                            local.set 1
                                          end
                                          global.get 1
                                          i32.eqz
                                          local.get 5
                                          i32.const 38
                                          i32.eq
                                          i32.or
                                          if  ;; label = @20
                                            local.get 0
                                            local.get 1
                                            call $via_QTS_bjson_decode_63
                                            i32.const 38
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
                                            br_if 15 (;@5;)
                                            local.get 4
                                            i32.load offset=32
                                            local.tee 1
                                            i32.eqz
                                            local.set 3
                                          end
                                          block  ;; label = @20
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 3
                                              br_if 1 (;@20;)
                                              local.get 4
                                              local.get 1
                                              i32.store offset=36
                                              local.get 1
                                              i32.const 4
                                              i32.shl
                                              local.set 1
                                            end
                                            global.get 1
                                            i32.eqz
                                            local.get 5
                                            i32.const 39
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              local.get 6
                                              local.get 1
                                              call $fn_64
                                              i32.const 39
                                              global.get 1
                                              i32.const 1
                                              i32.eq
                                              br_if 20 (;@1;)
                                              drop
                                              local.set 1
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 4
                                              local.get 1
                                              i32.store offset=28
                                              local.get 1
                                              i32.eqz
                                              br_if 16 (;@5;)
                                              i32.const 0
                                              local.set 1
                                            end
                                            loop  ;; label = @21
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 4
                                                i32.load offset=32
                                                local.get 1
                                                i32.le_s
                                                local.tee 3
                                                br_if 2 (;@20;)
                                                local.get 4
                                                i32.load offset=28
                                                local.tee 3
                                                local.get 1
                                                i32.const 4
                                                i32.shl
                                                i32.add
                                                local.set 8
                                              end
                                              global.get 1
                                              i32.eqz
                                              local.get 5
                                              i32.const 40
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 0
                                                local.get 8
                                                call $via_QTS_bjson_decode_184
                                                i32.const 40
                                                global.get 1
                                                i32.const 1
                                                i32.eq
                                                br_if 21 (;@1;)
                                                drop
                                                local.set 3
                                              end
                                              global.get 1
                                              i32.const 1
                                              local.get 3
                                              select
                                              i32.eqz
                                              br_if 16 (;@5;)
                                              global.get 1
                                              i32.eqz
                                              local.get 5
                                              i32.const 41
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 0
                                                call $via_QTS_bjson_decode_183
                                                i32.const 41
                                                global.get 1
                                                i32.const 1
                                                i32.eq
                                                br_if 21 (;@1;)
                                                drop
                                                local.set 16
                                              end
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 16
                                                i64.const -4294967296
                                                i64.and
                                                local.tee 17
                                                i64.const 25769803776
                                                i64.eq
                                                local.tee 3
                                                br_if 17 (;@5;)
                                                local.get 8
                                                local.get 16
                                                i64.store offset=8
                                                local.get 1
                                                i32.const 1
                                                i32.add
                                                local.set 1
                                                br 1 (;@21;)
                                              end
                                            end
                                          end
                                          local.get 1
                                          local.get 4
                                          i32.const 44
                                          i32.add
                                          global.get 1
                                          select
                                          local.set 1
                                          global.get 1
                                          i32.eqz
                                          local.get 5
                                          i32.const 42
                                          i32.eq
                                          i32.or
                                          if  ;; label = @20
                                            local.get 0
                                            local.get 1
                                            call $via_QTS_bjson_decode_63
                                            i32.const 42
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
                                            br_if 15 (;@5;)
                                            local.get 4
                                            i32.load offset=44
                                            local.tee 1
                                            i32.eqz
                                            local.set 3
                                          end
                                          block  ;; label = @20
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 3
                                              br_if 1 (;@20;)
                                              local.get 4
                                              local.get 1
                                              i32.store offset=48
                                              local.get 1
                                              i32.const 20
                                              i32.mul
                                              local.set 1
                                            end
                                            global.get 1
                                            i32.eqz
                                            local.get 5
                                            i32.const 43
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              local.get 6
                                              local.get 1
                                              call $fn_64
                                              i32.const 43
                                              global.get 1
                                              i32.const 1
                                              i32.eq
                                              br_if 20 (;@1;)
                                              drop
                                              local.set 1
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 4
                                              local.get 1
                                              i32.store offset=40
                                              local.get 1
                                              i32.eqz
                                              br_if 16 (;@5;)
                                              i32.const 0
                                              local.set 1
                                            end
                                            loop  ;; label = @21
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 4
                                                i32.load offset=44
                                                local.get 1
                                                i32.le_s
                                                local.tee 3
                                                br_if 2 (;@20;)
                                                local.get 4
                                                i32.load offset=40
                                                local.set 8
                                                local.get 7
                                                i32.const 128
                                                i32.add
                                                local.set 3
                                              end
                                              global.get 1
                                              i32.eqz
                                              local.get 5
                                              i32.const 44
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 0
                                                local.get 3
                                                call $via_QTS_bjson_decode_203
                                                i32.const 44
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
                                                br_if 17 (;@5;)
                                                local.get 8
                                                local.get 1
                                                i32.const 20
                                                i32.mul
                                                i32.add
                                                local.tee 8
                                                local.get 7
                                                i32.load8_u offset=128
                                                local.tee 3
                                                i32.store offset=8
                                              end
                                              global.get 1
                                              i32.eqz
                                              local.get 5
                                              i32.const 45
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 0
                                                local.get 8
                                                call $via_QTS_bjson_decode_63
                                                i32.const 45
                                                global.get 1
                                                i32.const 1
                                                i32.eq
                                                br_if 21 (;@1;)
                                                drop
                                                local.set 9
                                              end
                                              local.get 3
                                              local.get 3
                                              i32.eqz
                                              global.get 1
                                              select
                                              local.set 3
                                              block  ;; label = @22
                                                global.get 1
                                                i32.eqz
                                                if  ;; label = @23
                                                  local.get 3
                                                  if  ;; label = @24
                                                    local.get 9
                                                    i32.eqz
                                                    local.tee 3
                                                    br_if 2 (;@22;)
                                                    br 19 (;@5;)
                                                  end
                                                  local.get 9
                                                  br_if 18 (;@5;)
                                                  local.get 8
                                                  i32.const 12
                                                  i32.add
                                                  local.set 3
                                                end
                                                global.get 1
                                                i32.eqz
                                                local.get 5
                                                i32.const 46
                                                i32.eq
                                                i32.or
                                                if  ;; label = @23
                                                  local.get 0
                                                  local.get 3
                                                  call $via_QTS_bjson_decode_184
                                                  i32.const 46
                                                  global.get 1
                                                  i32.const 1
                                                  i32.eq
                                                  br_if 22 (;@1;)
                                                  drop
                                                  local.set 3
                                                end
                                                global.get 1
                                                i32.const 1
                                                local.get 3
                                                select
                                                i32.eqz
                                                br_if 17 (;@5;)
                                              end
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 8
                                                i32.const 16
                                                i32.add
                                                local.set 3
                                                local.get 1
                                                i32.const 1
                                                i32.add
                                                local.set 1
                                              end
                                              global.get 1
                                              i32.eqz
                                              local.get 5
                                              i32.const 47
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 0
                                                local.get 3
                                                call $via_QTS_bjson_decode_184
                                                i32.const 47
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
                                            br_if 15 (;@5;)
                                          end
                                          local.get 1
                                          local.get 4
                                          i32.const 56
                                          i32.add
                                          global.get 1
                                          select
                                          local.set 1
                                          global.get 1
                                          i32.eqz
                                          local.get 5
                                          i32.const 48
                                          i32.eq
                                          i32.or
                                          if  ;; label = @20
                                            local.get 0
                                            local.get 1
                                            call $via_QTS_bjson_decode_63
                                            i32.const 48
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
                                            br_if 15 (;@5;)
                                            local.get 4
                                            i32.load offset=56
                                            local.tee 1
                                            i32.eqz
                                            local.set 3
                                          end
                                          block  ;; label = @20
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 3
                                              br_if 1 (;@20;)
                                              local.get 4
                                              local.get 1
                                              i32.store offset=60
                                              local.get 1
                                              i32.const 2
                                              i32.shl
                                              local.set 1
                                            end
                                            global.get 1
                                            i32.eqz
                                            local.get 5
                                            i32.const 49
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              local.get 6
                                              local.get 1
                                              call $fn_64
                                              i32.const 49
                                              global.get 1
                                              i32.const 1
                                              i32.eq
                                              br_if 20 (;@1;)
                                              drop
                                              local.set 1
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 4
                                              local.get 1
                                              i32.store offset=52
                                              local.get 1
                                              i32.eqz
                                              br_if 16 (;@5;)
                                              i32.const 0
                                              local.set 1
                                            end
                                            loop  ;; label = @21
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 4
                                                i32.load offset=56
                                                local.get 1
                                                i32.le_s
                                                local.tee 3
                                                br_if 2 (;@20;)
                                                local.get 1
                                                i32.const 2
                                                i32.shl
                                                local.tee 8
                                                local.get 4
                                                i32.load offset=52
                                                i32.add
                                                local.set 3
                                                local.get 1
                                                i32.const 1
                                                i32.add
                                                local.set 1
                                              end
                                              global.get 1
                                              i32.eqz
                                              local.get 5
                                              i32.const 50
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 0
                                                local.get 3
                                                call $via_QTS_bjson_decode_63
                                                i32.const 50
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
                                            br_if 15 (;@5;)
                                          end
                                          local.get 1
                                          local.get 4
                                          i32.const 68
                                          i32.add
                                          global.get 1
                                          select
                                          local.set 1
                                          global.get 1
                                          i32.eqz
                                          local.get 5
                                          i32.const 51
                                          i32.eq
                                          i32.or
                                          if  ;; label = @20
                                            local.get 0
                                            local.get 1
                                            call $via_QTS_bjson_decode_63
                                            i32.const 51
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
                                            br_if 15 (;@5;)
                                            local.get 4
                                            i32.load offset=68
                                            local.tee 1
                                            i32.eqz
                                            local.set 3
                                          end
                                          block  ;; label = @20
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 3
                                              br_if 1 (;@20;)
                                              local.get 4
                                              local.get 1
                                              i32.store offset=72
                                              local.get 1
                                              i32.const 4
                                              i32.shl
                                              local.set 1
                                            end
                                            global.get 1
                                            i32.eqz
                                            local.get 5
                                            i32.const 52
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              local.get 6
                                              local.get 1
                                              call $fn_64
                                              i32.const 52
                                              global.get 1
                                              i32.const 1
                                              i32.eq
                                              br_if 20 (;@1;)
                                              drop
                                              local.set 1
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 4
                                              local.get 1
                                              i32.store offset=64
                                              local.get 1
                                              i32.eqz
                                              br_if 16 (;@5;)
                                              i32.const 0
                                              local.set 1
                                            end
                                            loop  ;; label = @21
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 4
                                                i32.load offset=68
                                                local.get 1
                                                i32.le_s
                                                local.tee 3
                                                br_if 2 (;@20;)
                                                local.get 4
                                                i32.load offset=64
                                                local.tee 3
                                                local.get 1
                                                i32.const 4
                                                i32.shl
                                                i32.add
                                                local.set 8
                                              end
                                              global.get 1
                                              i32.eqz
                                              local.get 5
                                              i32.const 53
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 0
                                                local.get 8
                                                call $via_QTS_bjson_decode_63
                                                i32.const 53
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
                                                br_if 17 (;@5;)
                                                local.get 7
                                                i32.const 140
                                                i32.add
                                                local.set 3
                                              end
                                              global.get 1
                                              i32.eqz
                                              local.get 5
                                              i32.const 54
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 0
                                                local.get 3
                                                call $via_QTS_bjson_decode_203
                                                i32.const 54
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
                                                br_if 17 (;@5;)
                                                local.get 8
                                                local.get 7
                                                i32.load8_u offset=140
                                                i32.const 0
                                                i32.ne
                                                i32.store offset=4
                                                local.get 8
                                                i32.const 8
                                                i32.add
                                                local.set 3
                                              end
                                              global.get 1
                                              i32.eqz
                                              local.get 5
                                              i32.const 55
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 0
                                                local.get 3
                                                call $via_QTS_bjson_decode_184
                                                i32.const 55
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
                                                br_if 17 (;@5;)
                                                local.get 8
                                                i32.const 12
                                                i32.add
                                                local.set 3
                                              end
                                              global.get 1
                                              i32.eqz
                                              local.get 5
                                              i32.const 56
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 0
                                                local.get 3
                                                call $via_QTS_bjson_decode_63
                                                i32.const 56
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
                                                br_if 17 (;@5;)
                                                local.get 1
                                                i32.const 1
                                                i32.add
                                                local.set 1
                                                br 1 (;@21;)
                                              end
                                            end
                                          end
                                          local.get 1
                                          local.get 7
                                          i32.const 128
                                          i32.add
                                          global.get 1
                                          select
                                          local.set 1
                                          global.get 1
                                          i32.eqz
                                          local.get 5
                                          i32.const 57
                                          i32.eq
                                          i32.or
                                          if  ;; label = @20
                                            local.get 0
                                            local.get 1
                                            call $via_QTS_bjson_decode_203
                                            i32.const 57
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
                                            br_if 15 (;@5;)
                                            local.get 4
                                            local.get 7
                                            i32.load8_u offset=128
                                            i32.const 0
                                            i32.ne
                                            local.tee 1
                                            i32.store8 offset=100
                                          end
                                          global.get 1
                                          i32.eqz
                                          local.get 5
                                          i32.const 58
                                          i32.eq
                                          i32.or
                                          if  ;; label = @20
                                            local.get 0
                                            call $via_QTS_bjson_decode_183
                                            i32.const 58
                                            global.get 1
                                            i32.const 1
                                            i32.eq
                                            br_if 19 (;@1;)
                                            drop
                                            local.set 16
                                          end
                                          global.get 1
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 4
                                            local.get 16
                                            i64.store offset=88
                                            local.get 16
                                            i64.const -4294967296
                                            i64.and
                                            i64.const 25769803776
                                            i64.eq
                                            br_if 15 (;@5;)
                                            local.get 13
                                            local.set 14
                                            br 18 (;@2;)
                                          end
                                        end
                                        global.get 1
                                        i32.eqz
                                        if  ;; label = @19
                                          local.get 0
                                          i32.load
                                          local.set 4
                                        end
                                        global.get 1
                                        i32.eqz
                                        local.get 5
                                        i32.const 59
                                        i32.eq
                                        i32.or
                                        if  ;; label = @19
                                          local.get 4
                                          call $fn_104
                                          i32.const 59
                                          global.get 1
                                          i32.const 1
                                          i32.eq
                                          br_if 18 (;@1;)
                                          drop
                                          local.set 14
                                        end
                                        local.get 1
                                        local.get 14
                                        i32.wrap_i64
                                        global.get 1
                                        select
                                        local.set 1
                                        global.get 1
                                        i32.eqz
                                        local.get 5
                                        i32.const 60
                                        i32.eq
                                        i32.or
                                        if  ;; label = @19
                                          local.get 0
                                          local.get 1
                                          call $via_QTS_bjson_decode_261
                                          i32.const 60
                                          global.get 1
                                          i32.const 1
                                          i32.eq
                                          br_if 18 (;@1;)
                                          drop
                                          local.set 1
                                        end
                                        block  ;; label = @19
                                          global.get 1
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 1
                                            br_if 1 (;@19;)
                                            local.get 7
                                            i32.const 32
                                            i32.add
                                            local.set 1
                                          end
                                          global.get 1
                                          i32.eqz
                                          local.get 5
                                          i32.const 61
                                          i32.eq
                                          i32.or
                                          if  ;; label = @20
                                            local.get 0
                                            local.get 1
                                            call $via_QTS_bjson_decode_63
                                            i32.const 61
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
                                            br_if 1 (;@19;)
                                            local.get 7
                                            i32.load offset=32
                                            local.set 8
                                            i32.const 0
                                            local.set 1
                                          end
                                          loop  ;; label = @20
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 1
                                              local.get 8
                                              i32.eq
                                              br_if 19 (;@2;)
                                              local.get 7
                                              i32.const 128
                                              i32.add
                                              local.set 6
                                            end
                                            global.get 1
                                            i32.eqz
                                            local.get 5
                                            i32.const 62
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              local.get 0
                                              local.get 6
                                              call $via_QTS_bjson_decode_184
                                              i32.const 62
                                              global.get 1
                                              i32.const 1
                                              i32.eq
                                              br_if 20 (;@1;)
                                              drop
                                              local.set 6
                                            end
                                            global.get 1
                                            i32.const 1
                                            local.get 6
                                            select
                                            i32.eqz
                                            br_if 1 (;@19;)
                                            global.get 1
                                            i32.eqz
                                            local.get 5
                                            i32.const 63
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              local.get 0
                                              call $via_QTS_bjson_decode_183
                                              i32.const 63
                                              global.get 1
                                              i32.const 1
                                              i32.eq
                                              br_if 20 (;@1;)
                                              drop
                                              local.set 13
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 7
                                              i32.load offset=128
                                              local.set 6
                                              local.get 13
                                              i64.const -4294967296
                                              i64.and
                                              local.tee 16
                                              i64.const 25769803776
                                              i64.eq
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
                                              local.get 5
                                              i32.const 64
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 4
                                                local.get 6
                                                call $fn_26
                                                i32.const 64
                                                global.get 1
                                                i32.const 1
                                                i32.eq
                                                br_if 21 (;@1;)
                                                drop
                                              end
                                              global.get 1
                                              i32.eqz
                                              br_if 2 (;@19;)
                                            end
                                            global.get 1
                                            i32.eqz
                                            local.get 5
                                            i32.const 65
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              local.get 4
                                              local.get 14
                                              local.get 6
                                              local.get 13
                                              i32.const 7
                                              call $fn_31
                                              i32.const 65
                                              global.get 1
                                              i32.const 1
                                              i32.eq
                                              br_if 20 (;@1;)
                                              drop
                                              local.set 9
                                            end
                                            global.get 1
                                            i32.eqz
                                            local.get 5
                                            i32.const 66
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              local.get 4
                                              local.get 6
                                              call $fn_26
                                              i32.const 66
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
                                              i32.const 1
                                              i32.add
                                              local.set 1
                                              local.get 9
                                              i32.const 0
                                              i32.ge_s
                                              local.tee 6
                                              br_if 1 (;@20;)
                                            end
                                          end
                                        end
                                        global.get 1
                                        i32.eqz
                                        local.get 5
                                        i32.const 67
                                        i32.eq
                                        i32.or
                                        if  ;; label = @19
                                          local.get 4
                                          local.get 14
                                          call $fn_20
                                          i32.const 67
                                          global.get 1
                                          i32.const 1
                                          i32.eq
                                          br_if 18 (;@1;)
                                          drop
                                        end
                                        global.get 1
                                        i32.eqz
                                        br_if 15 (;@3;)
                                      end
                                      global.get 1
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 0
                                        i32.load
                                        local.set 6
                                      end
                                      global.get 1
                                      i32.eqz
                                      local.get 5
                                      i32.const 68
                                      i32.eq
                                      i32.or
                                      if  ;; label = @18
                                        local.get 6
                                        call $fn_67
                                        i32.const 68
                                        global.get 1
                                        i32.const 1
                                        i32.eq
                                        br_if 17 (;@1;)
                                        drop
                                        local.set 14
                                      end
                                      local.get 3
                                      local.get 14
                                      i32.wrap_i64
                                      global.get 1
                                      select
                                      local.set 3
                                      global.get 1
                                      i32.eqz
                                      local.get 5
                                      i32.const 69
                                      i32.eq
                                      i32.or
                                      if  ;; label = @18
                                        local.get 0
                                        local.get 3
                                        call $via_QTS_bjson_decode_261
                                        i32.const 69
                                        global.get 1
                                        i32.const 1
                                        i32.eq
                                        br_if 17 (;@1;)
                                        drop
                                        local.set 3
                                      end
                                      global.get 1
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 3
                                        br_if 12 (;@6;)
                                        local.get 7
                                        i32.const 32
                                        i32.add
                                        local.set 3
                                      end
                                      global.get 1
                                      i32.eqz
                                      local.get 5
                                      i32.const 70
                                      i32.eq
                                      i32.or
                                      if  ;; label = @18
                                        local.get 0
                                        local.get 3
                                        call $via_QTS_bjson_decode_63
                                        i32.const 70
                                        global.get 1
                                        i32.const 1
                                        i32.eq
                                        br_if 17 (;@1;)
                                        drop
                                        local.set 3
                                      end
                                      global.get 1
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 3
                                        br_if 12 (;@6;)
                                        i32.const 4
                                        i32.const 7
                                        local.get 1
                                        i32.const 11
                                        i32.eq
                                        local.tee 3
                                        select
                                        local.set 8
                                        i32.const 0
                                        local.set 4
                                        local.get 7
                                        i32.load offset=32
                                        local.set 9
                                      end
                                      loop  ;; label = @18
                                        local.get 3
                                        local.get 4
                                        local.get 9
                                        i32.ne
                                        global.get 1
                                        select
                                        local.tee 3
                                        global.get 1
                                        i32.const 2
                                        i32.eq
                                        i32.or
                                        if  ;; label = @19
                                          global.get 1
                                          i32.eqz
                                          local.get 5
                                          i32.const 71
                                          i32.eq
                                          i32.or
                                          if  ;; label = @20
                                            local.get 0
                                            call $via_QTS_bjson_decode_183
                                            i32.const 71
                                            global.get 1
                                            i32.const 1
                                            i32.eq
                                            br_if 19 (;@1;)
                                            drop
                                            local.set 13
                                          end
                                          global.get 1
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 13
                                            i64.const -4294967296
                                            i64.and
                                            local.tee 16
                                            i64.const 25769803776
                                            i64.eq
                                            local.tee 3
                                            br_if 14 (;@6;)
                                          end
                                          global.get 1
                                          i32.eqz
                                          local.get 5
                                          i32.const 72
                                          i32.eq
                                          i32.or
                                          if  ;; label = @20
                                            local.get 6
                                            local.get 14
                                            local.get 4
                                            local.get 13
                                            local.get 8
                                            call $fn_197
                                            i32.const 72
                                            global.get 1
                                            i32.const 1
                                            i32.eq
                                            br_if 19 (;@1;)
                                            drop
                                            local.set 3
                                          end
                                          global.get 1
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 4
                                            i32.const 1
                                            i32.add
                                            local.set 4
                                            local.get 3
                                            i32.const 0
                                            i32.ge_s
                                            local.tee 3
                                            br_if 2 (;@18;)
                                            br 14 (;@6;)
                                          end
                                        end
                                      end
                                      global.get 1
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 1
                                        i32.const 11
                                        i32.ne
                                        local.tee 1
                                        br_if 16 (;@2;)
                                      end
                                      global.get 1
                                      i32.eqz
                                      local.get 5
                                      i32.const 73
                                      i32.eq
                                      i32.or
                                      if  ;; label = @18
                                        local.get 0
                                        call $via_QTS_bjson_decode_183
                                        i32.const 73
                                        global.get 1
                                        i32.const 1
                                        i32.eq
                                        br_if 17 (;@1;)
                                        drop
                                        local.set 13
                                      end
                                      global.get 1
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 13
                                        i64.const -4294967296
                                        i64.and
                                        local.tee 16
                                        i64.const 12884901888
                                        i64.ne
                                        local.set 0
                                      end
                                      local.get 0
                                      global.get 1
                                      i32.const 2
                                      i32.eq
                                      i32.or
                                      if  ;; label = @18
                                        global.get 1
                                        i32.eqz
                                        if  ;; label = @19
                                          local.get 16
                                          i64.const 25769803776
                                          i64.eq
                                          local.tee 0
                                          br_if 13 (;@6;)
                                        end
                                        global.get 1
                                        i32.eqz
                                        local.get 5
                                        i32.const 74
                                        i32.eq
                                        i32.or
                                        if  ;; label = @19
                                          local.get 6
                                          local.get 14
                                          i32.const 116
                                          local.get 13
                                          i32.const 0
                                          call $fn_31
                                          i32.const 74
                                          global.get 1
                                          i32.const 1
                                          i32.eq
                                          br_if 18 (;@1;)
                                          drop
                                          local.set 0
                                        end
                                        global.get 1
                                        i32.eqz
                                        if  ;; label = @19
                                          local.get 0
                                          i32.const 0
                                          i32.lt_s
                                          local.tee 0
                                          br_if 13 (;@6;)
                                        end
                                      end
                                      global.get 1
                                      i32.eqz
                                      local.get 5
                                      i32.const 75
                                      i32.eq
                                      i32.or
                                      if  ;; label = @18
                                        local.get 6
                                        local.get 14
                                        call $fn_382
                                        i32.const 75
                                        global.get 1
                                        i32.const 1
                                        i32.eq
                                        br_if 17 (;@1;)
                                        drop
                                        local.set 0
                                      end
                                      global.get 1
                                      i32.eqz
                                      br_if 15 (;@2;)
                                    end
                                    global.get 1
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 0
                                      i32.load
                                      local.set 4
                                      i64.const 25769803776
                                      local.set 14
                                      local.get 7
                                      i32.const 136
                                      i32.add
                                      local.set 1
                                    end
                                    global.get 1
                                    i32.eqz
                                    local.get 5
                                    i32.const 76
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      local.get 0
                                      local.get 1
                                      call $via_QTS_bjson_decode_203
                                      i32.const 76
                                      global.get 1
                                      i32.const 1
                                      i32.eq
                                      br_if 16 (;@1;)
                                      drop
                                      local.set 1
                                    end
                                    global.get 1
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 1
                                      br_if 15 (;@2;)
                                      local.get 7
                                      i32.load8_u offset=136
                                      local.tee 6
                                      i32.const 12
                                      i32.ge_u
                                      local.set 1
                                    end
                                    local.get 1
                                    global.get 1
                                    i32.const 2
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      global.get 1
                                      i32.eqz
                                      local.get 5
                                      i32.const 77
                                      i32.eq
                                      i32.or
                                      if  ;; label = @18
                                        local.get 4
                                        i32.const 4082
                                        i32.const 0
                                        call $fn_23
                                        i32.const 77
                                        global.get 1
                                        i32.const 1
                                        i32.eq
                                        br_if 17 (;@1;)
                                        drop
                                      end
                                      global.get 1
                                      i32.eqz
                                      br_if 15 (;@2;)
                                    end
                                    local.get 1
                                    local.get 7
                                    i32.const 140
                                    i32.add
                                    global.get 1
                                    select
                                    local.set 1
                                    global.get 1
                                    i32.eqz
                                    local.get 5
                                    i32.const 78
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      local.get 0
                                      local.get 1
                                      call $via_QTS_bjson_decode_63
                                      i32.const 78
                                      global.get 1
                                      i32.const 1
                                      i32.eq
                                      br_if 16 (;@1;)
                                      drop
                                      local.set 1
                                    end
                                    global.get 1
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 1
                                      br_if 15 (;@2;)
                                      local.get 7
                                      i32.const 128
                                      i32.add
                                      local.set 1
                                    end
                                    global.get 1
                                    i32.eqz
                                    local.get 5
                                    i32.const 79
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      local.get 0
                                      local.get 1
                                      call $via_QTS_bjson_decode_63
                                      i32.const 79
                                      global.get 1
                                      i32.const 1
                                      i32.eq
                                      br_if 16 (;@1;)
                                      drop
                                      local.set 1
                                    end
                                    global.get 1
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 1
                                      br_if 15 (;@2;)
                                      local.get 0
                                      i32.load offset=40
                                      local.set 8
                                      i64.const 12884901888
                                      local.set 14
                                      i64.const 12884901888
                                      local.set 13
                                    end
                                    global.get 1
                                    i32.eqz
                                    local.get 5
                                    i32.const 80
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      local.get 0
                                      i32.const 0
                                      call $via_QTS_bjson_decode_261
                                      i32.const 80
                                      global.get 1
                                      i32.const 1
                                      i32.eq
                                      br_if 16 (;@1;)
                                      drop
                                      local.set 1
                                    end
                                    block  ;; label = @17
                                      global.get 1
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 1
                                        br_if 1 (;@17;)
                                        i64.const 25769803776
                                        local.set 14
                                      end
                                      global.get 1
                                      i32.eqz
                                      local.get 5
                                      i32.const 81
                                      i32.eq
                                      i32.or
                                      if  ;; label = @18
                                        local.get 0
                                        call $via_QTS_bjson_decode_183
                                        i32.const 81
                                        global.get 1
                                        i32.const 1
                                        i32.eq
                                        br_if 17 (;@1;)
                                        drop
                                        local.set 13
                                      end
                                      global.get 1
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 13
                                        i64.const -4294967296
                                        i64.and
                                        local.tee 16
                                        i64.const 25769803776
                                        i64.eq
                                        local.tee 1
                                        br_if 16 (;@2;)
                                      end
                                      global.get 1
                                      i32.eqz
                                      local.get 5
                                      i32.const 82
                                      i32.eq
                                      i32.or
                                      if  ;; label = @18
                                        local.get 4
                                        local.get 13
                                        call $fn_485
                                        i32.const 82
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
                                        br_if 11 (;@7;)
                                        local.get 7
                                        local.get 13
                                        i64.store offset=32
                                        local.get 7
                                        block (result i64)  ;; label = @19
                                          local.get 7
                                          i32.load offset=128
                                          local.tee 1
                                          i32.const 0
                                          i32.ge_s
                                          if  ;; label = @20
                                            local.get 1
                                            i64.extend_i32_u
                                            br 1 (;@19;)
                                          end
                                          i64.const -42949672960
                                          local.get 1
                                          f64.convert_i32_u
                                          i64.reinterpret_f64
                                          local.tee 14
                                          i64.const 9221120279990763520
                                          i64.sub
                                          local.tee 16
                                          local.get 14
                                          i64.const 9218868437227405312
                                          i64.gt_u
                                          select
                                        end
                                        i64.store offset=40
                                        local.get 7
                                        block (result i64)  ;; label = @19
                                          local.get 7
                                          i32.load offset=140
                                          local.tee 1
                                          i32.const 0
                                          i32.ge_s
                                          local.tee 3
                                          if  ;; label = @20
                                            local.get 1
                                            i64.extend_i32_u
                                            br 1 (;@19;)
                                          end
                                          i64.const -42949672960
                                          local.get 1
                                          f64.convert_i32_u
                                          i64.reinterpret_f64
                                          local.tee 14
                                          i64.const 9221120279990763520
                                          i64.sub
                                          local.tee 16
                                          local.get 14
                                          i64.const 9218868437227405312
                                          i64.gt_u
                                          select
                                        end
                                        local.tee 14
                                        i64.store offset=48
                                        local.get 6
                                        i32.const 21
                                        i32.add
                                        i32.const 255
                                        i32.and
                                        local.set 6
                                        local.get 7
                                        i32.const 32
                                        i32.add
                                        local.set 1
                                      end
                                      global.get 1
                                      i32.eqz
                                      local.get 5
                                      i32.const 83
                                      i32.eq
                                      i32.or
                                      if  ;; label = @18
                                        local.get 4
                                        i64.const 12884901888
                                        local.get 0
                                        local.get 1
                                        local.get 6
                                        call $via_QTS_bjson_decode_493
                                        i32.const 83
                                        global.get 1
                                        i32.const 1
                                        i32.eq
                                        br_if 17 (;@1;)
                                        drop
                                        local.set 14
                                      end
                                      global.get 1
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 14
                                        i64.const -4294967296
                                        i64.and
                                        local.tee 16
                                        i64.const 25769803776
                                        i64.eq
                                        local.tee 1
                                        br_if 1 (;@17;)
                                        local.get 0
                                        i32.load offset=32
                                        i32.const 16777216
                                        i32.lt_u
                                        br_if 11 (;@7;)
                                        local.get 0
                                        i32.load offset=36
                                        local.get 8
                                        i32.const 2
                                        i32.shl
                                        i32.add
                                        local.get 14
                                        i64.store32
                                        br 11 (;@7;)
                                      end
                                    end
                                    global.get 1
                                    i32.eqz
                                    local.get 5
                                    i32.const 84
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      local.get 4
                                      local.get 13
                                      call $fn_20
                                      i32.const 84
                                      global.get 1
                                      i32.const 1
                                      i32.eq
                                      br_if 16 (;@1;)
                                      drop
                                    end
                                    global.get 1
                                    i32.eqz
                                    local.get 5
                                    i32.const 85
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      local.get 4
                                      local.get 14
                                      call $fn_20
                                      i32.const 85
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
                                    local.get 0
                                    i32.load
                                    local.set 4
                                    i64.const 25769803776
                                    local.set 14
                                    local.get 7
                                    i32.const 128
                                    i32.add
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
                                    call $via_QTS_bjson_decode_63
                                    i32.const 86
                                    global.get 1
                                    i32.const 1
                                    i32.eq
                                    br_if 15 (;@1;)
                                    drop
                                    local.set 1
                                  end
                                  global.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 1
                                    br_if 14 (;@2;)
                                    local.get 7
                                    i32.const 140
                                    i32.add
                                    local.set 1
                                  end
                                  global.get 1
                                  i32.eqz
                                  local.get 5
                                  i32.const 87
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    local.get 0
                                    local.get 1
                                    call $via_QTS_bjson_decode_63
                                    i32.const 87
                                    global.get 1
                                    i32.const 1
                                    i32.eq
                                    br_if 15 (;@1;)
                                    drop
                                    local.set 1
                                  end
                                  global.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 1
                                    br_if 14 (;@2;)
                                    local.get 7
                                    i32.load offset=140
                                    local.tee 1
                                    local.get 7
                                    i32.load offset=128
                                    local.tee 6
                                    i32.lt_u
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
                                    i32.const 88
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      local.get 4
                                      i32.const 9823
                                      i32.const 0
                                      call $fn_23
                                      i32.const 88
                                      global.get 1
                                      i32.const 1
                                      i32.eq
                                      br_if 16 (;@1;)
                                      drop
                                    end
                                    global.get 1
                                    i32.eqz
                                    br_if 14 (;@2;)
                                  end
                                  global.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 1
                                    i32.const -1
                                    i32.eq
                                    if (result i32)  ;; label = @17
                                      i32.const 0
                                    else
                                      local.get 7
                                      local.get 1
                                      i64.extend_i32_u
                                      local.tee 13
                                      i64.store offset=32
                                      local.get 7
                                      i32.const 32
                                      i32.add
                                    end
                                    local.set 1
                                    local.get 6
                                    local.get 0
                                    i32.load offset=12
                                    local.get 0
                                    i32.load offset=8
                                    local.tee 8
                                    i32.sub
                                    i32.gt_u
                                    local.tee 3
                                    br_if 8 (;@8;)
                                    local.get 6
                                    i64.extend_i32_u
                                    local.set 13
                                  end
                                  global.get 1
                                  i32.eqz
                                  local.get 5
                                  i32.const 89
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    local.get 4
                                    i64.const 12884901888
                                    local.get 13
                                    local.get 1
                                    i32.const 19
                                    local.get 8
                                    i32.const 44
                                    i32.const 1
                                    call $fn_299
                                    i32.const 89
                                    global.get 1
                                    i32.const 1
                                    i32.eq
                                    br_if 15 (;@1;)
                                    drop
                                    local.set 13
                                  end
                                  global.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 13
                                    i64.const -4294967296
                                    i64.and
                                    local.tee 16
                                    i64.const 25769803776
                                    i64.eq
                                    local.set 1
                                  end
                                  block  ;; label = @16
                                    global.get 1
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 1
                                      br_if 1 (;@16;)
                                      local.get 13
                                      i32.wrap_i64
                                      local.set 1
                                    end
                                    global.get 1
                                    i32.eqz
                                    local.get 5
                                    i32.const 90
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      local.get 0
                                      local.get 1
                                      call $via_QTS_bjson_decode_261
                                      i32.const 90
                                      global.get 1
                                      i32.const 1
                                      i32.eq
                                      br_if 16 (;@1;)
                                      drop
                                      local.set 1
                                    end
                                    global.get 1
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 1
                                      br_if 1 (;@16;)
                                      local.get 0
                                      local.get 6
                                      local.get 0
                                      i32.load offset=8
                                      i32.add
                                      i32.store offset=8
                                      local.get 13
                                      local.set 14
                                      br 15 (;@2;)
                                    end
                                  end
                                  global.get 1
                                  i32.eqz
                                  local.get 5
                                  i32.const 91
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    local.get 4
                                    local.get 13
                                    call $fn_20
                                    i32.const 91
                                    global.get 1
                                    i32.const 1
                                    i32.eq
                                    br_if 15 (;@1;)
                                    drop
                                  end
                                  global.get 1
                                  i32.eqz
                                  br_if 13 (;@2;)
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 0
                                  i32.load8_u offset=32
                                  i32.eqz
                                  local.tee 6
                                  br_if 5 (;@10;)
                                  local.get 4
                                  i32.load offset=16
                                  i32.load offset=220
                                  i32.eqz
                                  local.tee 6
                                  br_if 5 (;@10;)
                                  local.get 0
                                  i32.load
                                  local.set 4
                                  i64.const 25769803776
                                  local.set 14
                                  local.get 7
                                  i32.const 140
                                  i32.add
                                  local.set 1
                                end
                                global.get 1
                                i32.eqz
                                local.get 5
                                i32.const 92
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 1
                                  call $via_QTS_bjson_decode_63
                                  i32.const 92
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                  local.set 1
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 1
                                  br_if 13 (;@2;)
                                  local.get 7
                                  i32.const 136
                                  i32.add
                                  local.set 1
                                end
                                global.get 1
                                i32.eqz
                                local.get 5
                                i32.const 93
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 1
                                  call $via_QTS_bjson_decode_63
                                  i32.const 93
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                  local.set 1
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 1
                                  br_if 13 (;@2;)
                                  local.get 7
                                  i32.load offset=136
                                  local.tee 1
                                  local.get 7
                                  i32.load offset=140
                                  local.tee 6
                                  i32.lt_u
                                  local.set 3
                                end
                                local.get 3
                                global.get 1
                                i32.const 2
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  global.get 1
                                  i32.eqz
                                  local.get 5
                                  i32.const 94
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    local.get 4
                                    i32.const 9823
                                    i32.const 0
                                    call $fn_23
                                    i32.const 94
                                    global.get 1
                                    i32.const 1
                                    i32.eq
                                    br_if 15 (;@1;)
                                    drop
                                  end
                                  global.get 1
                                  i32.eqz
                                  br_if 13 (;@2;)
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 7
                                  i32.const 128
                                  i32.add
                                  local.set 3
                                  local.get 1
                                  i32.const -1
                                  i32.eq
                                  if (result i32)  ;; label = @16
                                    i32.const 0
                                  else
                                    local.get 7
                                    local.get 1
                                    i64.extend_i32_u
                                    local.tee 13
                                    i64.store offset=32
                                    local.get 7
                                    i32.const 32
                                    i32.add
                                  end
                                  local.set 1
                                end
                                global.get 1
                                i32.eqz
                                local.get 5
                                i32.const 95
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 3
                                  call $via_QTS_bjson_decode_821
                                  i32.const 95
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
                                  br_if 13 (;@2;)
                                  local.get 6
                                  i64.extend_i32_u
                                  local.set 13
                                  local.get 7
                                  i32.load offset=128
                                  local.set 6
                                end
                                global.get 1
                                i32.eqz
                                local.get 5
                                i32.const 96
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 4
                                  i64.const 12884901888
                                  local.get 13
                                  local.get 1
                                  i32.const 20
                                  local.get 6
                                  i32.const 0
                                  i32.const 0
                                  call $fn_299
                                  i32.const 96
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                  local.set 13
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 13
                                  i64.const -4294967296
                                  i64.and
                                  local.tee 16
                                  i64.const 25769803776
                                  i64.eq
                                  local.set 1
                                end
                                block  ;; label = @15
                                  global.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 1
                                    br_if 1 (;@15;)
                                    local.get 13
                                    i32.wrap_i64
                                    local.set 1
                                  end
                                  global.get 1
                                  i32.eqz
                                  local.get 5
                                  i32.const 97
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    local.get 0
                                    local.get 1
                                    call $via_QTS_bjson_decode_261
                                    i32.const 97
                                    global.get 1
                                    i32.const 1
                                    i32.eq
                                    br_if 15 (;@1;)
                                    drop
                                    local.set 0
                                  end
                                  global.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 0
                                    br_if 1 (;@15;)
                                    local.get 13
                                    local.set 14
                                    br 14 (;@2;)
                                  end
                                end
                                global.get 1
                                i32.eqz
                                local.get 5
                                i32.const 98
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 4
                                  local.get 13
                                  call $fn_20
                                  i32.const 98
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
                                local.get 0
                                i32.load
                                local.set 4
                                i64.const 12884901888
                                local.set 16
                                i64.const 25769803776
                                local.set 14
                              end
                              global.get 1
                              i32.eqz
                              local.get 5
                              i32.const 99
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 0
                                call $via_QTS_bjson_decode_183
                                i32.const 99
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                                local.set 17
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 17
                                i64.const -4294967296
                                i64.and
                                local.tee 13
                                i64.const 25769803776
                                i64.eq
                                local.set 1
                              end
                              block  ;; label = @14
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 1
                                  br_if 1 (;@14;)
                                  local.get 17
                                  i64.const 32
                                  i64.shr_u
                                  local.tee 13
                                  i64.eqz
                                  local.get 13
                                  i32.wrap_i64
                                  i32.const 9
                                  i32.add
                                  i32.const 16
                                  i32.gt_u
                                  local.tee 6
                                  i32.or
                                  i32.eqz
                                  local.set 1
                                end
                                local.get 1
                                global.get 1
                                i32.const 2
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  global.get 1
                                  i32.eqz
                                  local.get 5
                                  i32.const 100
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    local.get 4
                                    i32.const 14367
                                    i32.const 0
                                    call $fn_23
                                    i32.const 100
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
                                  i64.const 25769803776
                                  local.set 16
                                  local.get 4
                                  i32.load offset=56
                                  local.tee 1
                                  i64.load offset=80
                                  local.set 13
                                end
                                global.get 1
                                i32.eqz
                                local.get 5
                                i32.const 101
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 4
                                  local.get 13
                                  i32.const 10
                                  call $fn_106
                                  i32.const 101
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                  local.set 13
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 13
                                  i64.const 25769803776
                                  i64.eq
                                  local.tee 1
                                  br_if 1 (;@14;)
                                  local.get 13
                                  i32.wrap_i64
                                  local.set 1
                                end
                                global.get 1
                                i32.eqz
                                local.get 5
                                i32.const 102
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 1
                                  call $via_QTS_bjson_decode_261
                                  i32.const 102
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                  local.set 0
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 0
                                  i32.eqz
                                  local.tee 0
                                  br_if 6 (;@9;)
                                  local.get 13
                                  local.set 16
                                end
                              end
                              global.get 1
                              i32.eqz
                              local.get 5
                              i32.const 103
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 4
                                local.get 17
                                call $fn_20
                                i32.const 103
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                              end
                              global.get 1
                              i32.eqz
                              local.get 5
                              i32.const 104
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 4
                                local.get 16
                                call $fn_20
                                i32.const 104
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                              end
                              global.get 1
                              i32.eqz
                              br_if 11 (;@2;)
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 0
                              i32.load
                              local.set 4
                              i64.const 25769803776
                              local.set 14
                              i64.const 12884901888
                              local.set 13
                            end
                            global.get 1
                            i32.eqz
                            local.get 5
                            i32.const 105
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              call $via_QTS_bjson_decode_183
                              i32.const 105
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                              local.set 16
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 16
                              i64.const -4294967296
                              i64.and
                              local.tee 17
                              i64.const 25769803776
                              i64.eq
                              local.set 1
                            end
                            block  ;; label = @13
                              global.get 1
                              i32.const 1
                              local.get 1
                              select
                              i32.eqz
                              br_if 0 (;@13;)
                              global.get 1
                              i32.eqz
                              local.get 5
                              i32.const 106
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 4
                                local.get 16
                                call $fn_39
                                i32.const 106
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                                local.set 13
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 13
                                i64.const -4294967296
                                i64.and
                                local.tee 17
                                i64.const 25769803776
                                i64.eq
                                local.tee 1
                                br_if 1 (;@13;)
                                local.get 13
                                i32.wrap_i64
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
                                call $via_QTS_bjson_decode_261
                                i32.const 107
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                                local.set 0
                              end
                              global.get 1
                              i32.const 1
                              local.get 0
                              select
                              i32.eqz
                              br_if 0 (;@13;)
                              global.get 1
                              i32.eqz
                              local.get 5
                              i32.const 108
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 4
                                local.get 16
                                call $fn_20
                                i32.const 108
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 13
                                local.set 14
                                br 12 (;@2;)
                              end
                            end
                            global.get 1
                            i32.eqz
                            local.get 5
                            i32.const 109
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 4
                              local.get 16
                              call $fn_20
                              i32.const 109
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                            end
                            global.get 1
                            i32.eqz
                            local.get 5
                            i32.const 110
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 4
                              local.get 13
                              call $fn_20
                              i32.const 110
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                            end
                            global.get 1
                            i32.eqz
                            br_if 10 (;@2;)
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            i64.const 25769803776
                            local.set 14
                            local.get 7
                            i32.const 32
                            i32.add
                            local.set 1
                          end
                          global.get 1
                          i32.eqz
                          local.get 5
                          i32.const 111
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 1
                            call $via_QTS_bjson_decode_63
                            i32.const 111
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                            local.set 1
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 1
                            br_if 10 (;@2;)
                            local.get 7
                            i32.load offset=32
                            local.tee 1
                            i32.eqz
                            if  ;; label = @13
                              i64.const 30064771072
                              local.set 14
                              br 11 (;@2;)
                            end
                            local.get 0
                            i32.load
                            local.set 6
                            local.get 1
                            i32.const 1
                            i32.sub
                            i32.const 2
                            i32.shr_u
                            i32.const 1
                            i32.add
                            local.set 3
                          end
                          global.get 1
                          i32.eqz
                          local.get 5
                          i32.const 112
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 6
                            local.get 3
                            call $fn_90
                            i32.const 112
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                            local.set 6
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 6
                            i32.eqz
                            br_if 10 (;@2;)
                            local.get 6
                            i32.const 8
                            i32.add
                            local.set 9
                            local.get 1
                            i32.const 2
                            i32.shr_u
                            local.set 3
                            i32.const 0
                            local.set 4
                            loop  ;; label = @13
                              local.get 3
                              local.get 4
                              i32.ne
                              if  ;; label = @14
                                local.get 0
                                i32.load offset=12
                                local.get 0
                                i32.load offset=8
                                local.tee 8
                                i32.sub
                                i32.const 3
                                i32.le_s
                                br_if 6 (;@8;)
                                local.get 8
                                i32.load align=1
                                local.set 10
                                local.get 0
                                local.get 8
                                i32.const 4
                                i32.add
                                i32.store offset=8
                                local.get 9
                                local.get 4
                                i32.const 2
                                i32.shl
                                i32.add
                                local.get 10
                                i32.store
                                local.get 4
                                i32.const 1
                                i32.add
                                local.set 4
                                br 1 (;@13;)
                              end
                            end
                            local.get 1
                            i32.const 3
                            i32.and
                            local.set 8
                          end
                          local.get 8
                          global.get 1
                          i32.const 2
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              i32.const 0
                              local.set 4
                              i32.const 0
                              local.set 1
                            end
                            loop  ;; label = @13
                              local.get 3
                              local.get 4
                              local.get 8
                              i32.ne
                              global.get 1
                              select
                              local.tee 3
                              global.get 1
                              i32.const 2
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 3
                                local.get 7
                                i32.const 128
                                i32.add
                                global.get 1
                                select
                                local.set 3
                                global.get 1
                                i32.eqz
                                local.get 5
                                i32.const 113
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 3
                                  call $via_QTS_bjson_decode_203
                                  i32.const 113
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
                                  br_if 13 (;@2;)
                                  local.get 7
                                  i32.load8_u offset=128
                                  local.get 4
                                  i32.const 3
                                  i32.shl
                                  i32.shl
                                  local.tee 3
                                  local.get 1
                                  i32.or
                                  local.set 1
                                  local.get 4
                                  i32.const 1
                                  i32.add
                                  local.set 4
                                  br 2 (;@13;)
                                end
                              end
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 6
                              i32.const 4
                              i32.add
                              local.get 6
                              i32.load offset=4
                              i32.const 2
                              i32.shl
                              i32.add
                              local.tee 3
                              local.get 1
                              i32.const 32
                              local.get 8
                              i32.const 3
                              i32.shl
                              i32.sub
                              local.tee 4
                              i32.shl
                              local.get 4
                              i32.shr_s
                              local.tee 1
                              i32.store
                            end
                          end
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
                          i32.const 114
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 6
                            call $fn_195
                            i32.const 114
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                            local.set 14
                          end
                          global.get 1
                          i32.eqz
                          br_if 9 (;@2;)
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 0
                          i32.load offset=32
                          i32.const 16777215
                          i32.le_u
                          local.set 1
                        end
                        local.get 1
                        global.get 1
                        i32.const 2
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          global.get 1
                          i32.eqz
                          local.get 5
                          i32.const 115
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 4
                            i32.const 17441
                            i32.const 0
                            call $fn_150
                            i32.const 115
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                          end
                          global.get 1
                          i32.eqz
                          br_if 8 (;@3;)
                        end
                        local.get 1
                        local.get 7
                        i32.const 32
                        i32.add
                        global.get 1
                        select
                        local.set 1
                        global.get 1
                        i32.eqz
                        local.get 5
                        i32.const 116
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 1
                          call $via_QTS_bjson_decode_63
                          i32.const 116
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                          local.set 1
                        end
                        global.get 1
                        if (result i32)  ;; label = @11
                          local.get 3
                        else
                          local.get 1
                          br_if 8 (;@3;)
                          local.get 7
                          i32.load offset=32
                          local.tee 1
                          local.get 0
                          i32.load offset=40
                          local.tee 6
                          i32.ge_u
                        end
                        global.get 1
                        i32.const 2
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 7
                            local.get 6
                            i32.store offset=20
                            local.get 7
                            local.get 1
                            i32.store offset=16
                            local.get 7
                            i32.const 16
                            i32.add
                            local.set 0
                          end
                          global.get 1
                          i32.eqz
                          local.get 5
                          i32.const 117
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 4
                            i32.const 22556
                            local.get 0
                            call $fn_150
                            i32.const 117
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                          end
                          global.get 1
                          i32.eqz
                          br_if 8 (;@3;)
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 0
                          i32.load offset=36
                          local.get 1
                          i32.const 2
                          i32.shl
                          i32.add
                          i32.load
                          local.tee 0
                          i32.load
                          i32.const 1
                          i32.add
                          local.set 1
                          local.get 0
                          local.get 1
                          i32.store
                          local.get 0
                          i64.extend_i32_u
                          i64.const -4294967296
                          i64.or
                          local.set 14
                          br 9 (;@2;)
                        end
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 0
                        i32.load offset=4
                        local.set 6
                        local.get 0
                        i32.load offset=8
                        local.set 0
                        local.get 7
                        local.get 1
                        i32.store
                        local.get 7
                        local.get 0
                        local.get 6
                        i32.sub
                        local.tee 0
                        i32.store offset=4
                      end
                      global.get 1
                      i32.eqz
                      local.get 5
                      i32.const 118
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 4
                        i32.const 22528
                        local.get 7
                        call $fn_150
                        i32.const 118
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                      global.get 1
                      i32.eqz
                      br_if 6 (;@3;)
                    end
                    global.get 1
                    i32.eqz
                    local.get 5
                    i32.const 119
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 4
                      local.get 13
                      local.get 17
                      call $fn_179
                      i32.const 119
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
                      local.get 13
                      local.set 14
                      br 7 (;@2;)
                    end
                  end
                  global.get 1
                  i32.eqz
                  local.get 5
                  i32.const 120
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    call $via_QTS_bjson_decode_206
                    i32.const 120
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
                local.get 5
                i32.const 121
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 4
                  local.get 13
                  call $fn_20
                  i32.const 121
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                br_if 4 (;@2;)
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 122
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 6
                local.get 14
                call $fn_20
                i32.const 122
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              br_if 2 (;@3;)
            end
            global.get 1
            i32.eqz
            local.get 5
            i32.const 123
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 6
              local.get 13
              call $fn_20
              i32.const 123
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            br_if 2 (;@2;)
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 124
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 8
            local.get 14
            call $fn_20
            i32.const 124
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
        end
        local.get 14
        i64.const 25769803776
        global.get 1
        select
        local.set 14
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 7
        i32.const 144
        i32.add
        global.set 0
        local.get 14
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
    local.get 6
    i32.store offset=16
    local.get 2
    local.get 7
    i32.store offset=20
    local.get 2
    local.get 14
    i64.store offset=24 align=4
    local.get 2
    local.get 13
    i64.store offset=32 align=4
    local.get 2
    local.get 8
    i32.store offset=40
    local.get 2
    local.get 16
    i64.store offset=44 align=4
    local.get 2
    local.get 9
    i32.store offset=52
    local.get 2
    local.get 10
    i32.store offset=56
    local.get 2
    local.get 11
    i32.store offset=60
    local.get 2
    local.get 17
    i64.store offset=64 align=4
    local.get 2
    local.get 12
    i32.store offset=72
    global.get 2
    global.get 2
    i32.load
    i32.const 76
    i32.add
    i32.store
    i64.const 0)
  ;; Function 184
  ;; Direct call path from QTS_bjson_decode
  (func $via_QTS_bjson_decode_184 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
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
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i32.load offset=8
      local.set 3
      local.get 2
      i32.load offset=12
      local.set 5
      local.get 2
      i32.load offset=16
      local.set 4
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
        local.set 6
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
        i32.const 12
        i32.add
        local.set 3
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 3
        call $via_QTS_bjson_decode_63
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 4
      end
      local.get 3
      i32.const -1
      global.get 1
      select
      local.set 3
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 4
          br_if 1 (;@2;)
          local.get 5
          i32.load offset=12
          local.tee 4
          i32.const 1
          i32.shr_u
          local.set 3
          local.get 4
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 1
            local.get 3
            i32.const -2147483648
            i32.or
            i32.store
            i32.const 0
            local.set 3
            br 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 3
          call $via_QTS_bjson_decode_819
          i32.const 1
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
        local.get 5
        i32.const 16
        i32.add
        global.set 0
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
    i32.store offset=4
    local.get 2
    local.get 3
    i32.store offset=8
    local.get 2
    local.get 5
    i32.store offset=12
    local.get 2
    local.get 4
    i32.store offset=16
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store
    i32.const 0)
  ;; Function 185
  ;; Direct call path from QTS_bjson_encode
  (func $via_QTS_bjson_encode_185 (type 0) (param i32 i32)
    (local i32 i32 i32 i32 i32)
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
      i32.load offset=4
      local.set 1
      local.get 3
      i32.load offset=8
      local.set 4
      local.get 3
      i32.load offset=12
      local.set 5
      local.get 3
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
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 5
        global.set 0
        local.get 1
        i32.const 0
        i32.lt_s
        local.set 4
        local.get 0
        i32.const 4
        i32.add
        local.set 3
      end
      local.get 1
      i32.const 1
      i32.shl
      i32.const 1
      i32.or
      local.get 0
      i32.const 0
      local.get 2
      local.get 4
      global.get 1
      select
      local.tee 2
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      global.get 1
      select
      select
      local.set 0
      block  ;; label = @2
        local.get 2
        i32.eqz
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 4
          local.get 5
          i32.const 12
          i32.add
          global.get 1
          select
          local.set 4
          global.get 1
          i32.eqz
          local.get 6
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 4
            local.get 1
            call $via_QTS_bjson_encode_822
            i32.const 0
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 0
          end
          global.get 1
          if (result i32)  ;; label = @4
            local.get 0
          else
            local.get 0
            br_if 2 (;@2;)
            local.get 5
            i32.load offset=12
            i32.const 1
            i32.shl
          end
          local.set 0
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 3
          local.get 0
          call $via_QTS_bjson_encode_43
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 5
        i32.const 16
        i32.add
        global.set 0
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
    local.get 2
    local.get 4
    i32.store offset=8
    local.get 2
    local.get 5
    i32.store offset=12
    local.get 2
    local.get 3
    i32.store offset=16
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store)
  ;; Function 186
  (func $fn_186 (type 64) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 60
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
      local.set 11
      local.get 10
      i32.load offset=36
      local.set 12
      local.get 10
      i32.load offset=40
      local.set 13
      local.get 10
      i32.load offset=44
      local.set 15
      local.get 10
      i32.load offset=48
      local.set 14
      local.get 10
      i32.load offset=52
      local.set 16
      local.get 10
      i32.load offset=56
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
        local.set 8
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        i32.const 1
        local.set 16
        i32.const 2
        local.set 15
        local.get 0
        i32.load offset=52
        local.tee 11
        call $fn_153
        local.tee 12
        i32.const 67
        i32.sub
        local.set 9
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  block  ;; label = @8
                    local.get 9
                    br_table 5 (;@3;) 3 (;@5;) 3 (;@5;) 3 (;@5;) 2 (;@6;) 0 (;@8;)
                  end
                  local.get 12
                  i32.const 61
                  i32.ne
                  local.set 13
                end
                block  ;; label = @7
                  local.get 13
                  global.get 1
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 12
                      i32.const 189
                      i32.eq
                      local.tee 13
                      br_if 2 (;@7;)
                      local.get 12
                      i32.const 182
                      i32.ne
                      local.tee 13
                      br_if 4 (;@5;)
                      local.get 11
                      i32.load offset=256
                      local.get 11
                      i32.load offset=280
                      i32.add
                      local.tee 14
                      i32.load offset=1 align=1
                      local.tee 13
                      i32.const 8
                      i32.eq
                      local.tee 15
                      br_if 4 (;@5;)
                      local.get 14
                      i32.load16_u offset=5 align=1
                      local.set 14
                      local.get 13
                      i32.const 62
                      i32.ne
                      local.tee 15
                      if  ;; label = @10
                        local.get 13
                        i32.const 117
                        i32.eq
                        local.tee 15
                        br_if 5 (;@5;)
                        local.get 13
                        i32.const 81
                        i32.ne
                        local.tee 7
                        br_if 6 (;@4;)
                      end
                      local.get 11
                      i32.load8_u offset=106
                      i32.const 1
                      i32.and
                      i32.eqz
                      local.tee 7
                      br_if 5 (;@4;)
                    end
                    global.get 1
                    i32.eqz
                    local.get 8
                    i32.eqz
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      i32.const 15934
                      i32.const 0
                      call $via_QTS_Dump_28
                      i32.const 0
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    br_if 6 (;@2;)
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 11
                    i32.load offset=256
                    local.get 11
                    i32.load offset=280
                    i32.add
                    local.tee 7
                    i32.load offset=1 align=1
                    local.set 13
                    i32.const 1
                    local.set 15
                    br 5 (;@3;)
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 11
                  i32.load offset=256
                  local.get 11
                  i32.load offset=280
                  i32.add
                  local.tee 7
                  i32.load16_u offset=5 align=1
                  local.set 14
                  local.get 7
                  i32.load offset=1 align=1
                  local.set 13
                  i32.const 1
                  local.set 15
                  br 4 (;@3;)
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                i32.const 3
                local.set 15
                br 3 (;@3;)
              end
            end
            local.get 1
            local.get 7
            i32.const -69
            i32.eq
            global.get 1
            select
            local.tee 1
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              local.get 8
              i32.const 1
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                i32.const 16461
                i32.const 0
                call $via_QTS_Dump_28
                i32.const 1
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              br_if 3 (;@2;)
            end
            local.get 1
            local.get 7
            i32.const -2
            i32.and
            i32.const -108
            i32.eq
            global.get 1
            select
            local.tee 1
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              local.get 8
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                i32.const 17120
                i32.const 0
                call $via_QTS_Dump_28
                i32.const 2
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              br_if 3 (;@2;)
            end
            local.get 1
            local.get 7
            i32.const -33
            i32.and
            i32.const 91
            i32.eq
            global.get 1
            select
            local.tee 1
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              local.get 8
              i32.const 3
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                i32.const 6379
                i32.const 0
                call $via_QTS_Dump_28
                i32.const 3
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              br_if 3 (;@2;)
            end
            global.get 1
            i32.eqz
            local.get 8
            i32.const 4
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              i32.const 16494
              i32.const 0
              call $via_QTS_Dump_28
              i32.const 4
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            br_if 2 (;@2;)
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i32.const 2
            i32.const 0
            local.get 11
            local.get 14
            call $fn_857
            local.tee 16
            select
            local.set 15
            local.get 16
            i32.eqz
            local.set 10
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 11
          i32.load offset=280
          local.set 9
          local.get 11
          i32.const -1
          i32.store offset=280
          local.get 11
          local.get 9
          i32.store offset=260
          i32.const -1
          local.set 7
        end
        block  ;; label = @3
          local.get 6
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 6
            local.get 12
            i32.const 67
            i32.sub
            global.get 1
            select
            local.set 6
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    block  ;; label = @9
                      local.get 6
                      br_table 2 (;@7;) 4 (;@5;) 4 (;@5;) 4 (;@5;) 3 (;@6;) 0 (;@9;)
                    end
                    local.get 12
                    i32.const 61
                    i32.ne
                    local.set 6
                  end
                  block  ;; label = @8
                    local.get 6
                    global.get 1
                    i32.const 2
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 12
                        i32.const 189
                        i32.eq
                        local.tee 6
                        br_if 2 (;@8;)
                        local.get 12
                        i32.const 182
                        i32.ne
                        local.tee 6
                        br_if 5 (;@5;)
                        local.get 10
                        i32.eqz
                        local.set 6
                      end
                      local.get 6
                      global.get 1
                      i32.const 2
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        global.get 1
                        i32.eqz
                        local.get 8
                        i32.const 5
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          call $fn_59
                          i32.const 5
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
                          br_if 9 (;@2;)
                          local.get 0
                          i32.load offset=52
                          local.set 6
                        end
                        global.get 1
                        i32.eqz
                        local.get 8
                        i32.const 6
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 6
                          i32.const 185
                          call $fn_21
                          i32.const 6
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                        end
                        global.get 1
                        i32.eqz
                        local.get 8
                        i32.const 7
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 13
                          call $fn_30
                          i32.const 7
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 0
                          i32.load offset=52
                          i32.const 256
                          i32.add
                          local.set 6
                        end
                        global.get 1
                        i32.eqz
                        local.get 8
                        i32.const 8
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 6
                          local.get 7
                          call $via_QTS_bjson_encode_32
                          i32.const 8
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 0
                          i32.load offset=52
                          i32.const 256
                          i32.add
                          local.set 6
                        end
                        global.get 1
                        i32.eqz
                        local.get 8
                        i32.const 9
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 6
                          local.get 14
                          call $via_QTS_bjson_encode_27
                          i32.const 9
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 11
                          local.get 7
                          i32.const 1
                          call $fn_107
                          local.set 6
                          i32.const 59
                          local.set 12
                          local.get 0
                          i32.load offset=52
                          local.set 0
                        end
                        global.get 1
                        i32.eqz
                        local.get 8
                        i32.const 10
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          i32.const 59
                          call $fn_21
                          i32.const 10
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                        end
                        global.get 1
                        i32.eqz
                        br_if 7 (;@3;)
                      end
                      local.get 12
                      i32.const 182
                      global.get 1
                      select
                      local.set 12
                      global.get 1
                      i32.eqz
                      local.get 8
                      i32.const 11
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 11
                        i32.const 182
                        call $fn_21
                        i32.const 11
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                      global.get 1
                      i32.eqz
                      local.get 8
                      i32.const 12
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 13
                        call $fn_30
                        i32.const 12
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 0
                        i32.load offset=52
                        i32.const 256
                        i32.add
                        local.set 0
                      end
                      global.get 1
                      i32.eqz
                      local.get 8
                      i32.const 13
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 14
                        call $via_QTS_bjson_encode_27
                        i32.const 13
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                      global.get 1
                      i32.eqz
                      br_if 6 (;@3;)
                    end
                    global.get 1
                    i32.eqz
                    local.get 8
                    i32.const 14
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 11
                      i32.const 62
                      call $fn_21
                      i32.const 14
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    local.get 8
                    i32.const 15
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 13
                      call $fn_30
                      i32.const 15
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      i32.const 61
                      local.set 12
                      br 6 (;@3;)
                    end
                  end
                  global.get 1
                  i32.eqz
                  local.get 8
                  i32.const 16
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 11
                    i32.const 190
                    call $fn_21
                    i32.const 16
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  local.get 8
                  i32.const 17
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 13
                    call $fn_30
                    i32.const 17
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 0
                    i32.load offset=52
                    i32.const 256
                    i32.add
                    local.set 0
                  end
                  global.get 1
                  i32.eqz
                  local.get 8
                  i32.const 18
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 14
                    call $via_QTS_bjson_encode_27
                    i32.const 18
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    i32.const 189
                    local.set 12
                    br 5 (;@3;)
                  end
                end
                global.get 1
                i32.eqz
                local.get 8
                i32.const 19
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 11
                  i32.const 69
                  call $fn_21
                  i32.const 19
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  i32.const 67
                  local.set 12
                  br 4 (;@3;)
                end
              end
              global.get 1
              i32.eqz
              local.get 8
              i32.const 20
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 11
                i32.const 112
                call $fn_21
                i32.const 20
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 0
                i32.load offset=52
                local.set 6
              end
              global.get 1
              i32.eqz
              local.get 8
              i32.const 21
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 6
                i32.const 20
                call $fn_21
                i32.const 21
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                i32.const 71
                local.set 12
                local.get 0
                i32.load offset=52
                local.set 0
              end
              global.get 1
              i32.eqz
              local.get 8
              i32.const 22
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                i32.const 71
                call $fn_21
                i32.const 22
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              br_if 2 (;@3;)
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              call $fn_47
              unreachable
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 16
            i32.const 1
            i32.xor
            local.get 12
            i32.const 182
            i32.ne
            i32.or
            local.tee 6
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          local.get 8
          i32.const 23
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            call $fn_59
            i32.const 23
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 7
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 7
            i32.const 0
            i32.lt_s
            br_if 2 (;@2;)
            local.get 0
            i32.load offset=52
            local.set 6
          end
          global.get 1
          i32.eqz
          local.get 8
          i32.const 24
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 6
            i32.const 185
            call $fn_21
            i32.const 24
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          local.get 8
          i32.const 25
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 13
            call $fn_30
            i32.const 25
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.load offset=52
            i32.const 256
            i32.add
            local.set 6
          end
          global.get 1
          i32.eqz
          local.get 8
          i32.const 26
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 6
            local.get 7
            call $via_QTS_bjson_encode_32
            i32.const 26
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.load offset=52
            i32.const 256
            i32.add
            local.set 0
          end
          global.get 1
          i32.eqz
          local.get 8
          i32.const 27
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 14
            call $via_QTS_bjson_encode_27
            i32.const 27
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 11
            local.get 7
            i32.const 1
            call $fn_107
            drop
            i32.const 59
            local.set 12
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          local.get 12
          i32.store
          local.get 2
          local.get 14
          i32.store
          local.get 3
          local.get 13
          i32.store
          local.get 4
          local.get 7
          i32.store
          local.get 5
          if  ;; label = @4
            local.get 5
            local.get 15
            i32.store
          end
          i32.const 0
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        i32.const -1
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
    local.get 11
    i32.store offset=32
    local.get 9
    local.get 12
    i32.store offset=36
    local.get 9
    local.get 13
    i32.store offset=40
    local.get 9
    local.get 15
    i32.store offset=44
    local.get 9
    local.get 14
    i32.store offset=48
    local.get 9
    local.get 16
    i32.store offset=52
    local.get 9
    local.get 10
    i32.store offset=56
    global.get 2
    global.get 2
    i32.load
    i32.const 60
    i32.add
    i32.store
    i32.const 0)
  ;; Function 187
  (func $fn_187 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 48
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=8
      local.set 3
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
      local.set 8
      local.get 4
      i32.load offset=28
      local.set 9
      local.get 4
      i32.load offset=32
      local.set 10
      local.get 4
      i32.load offset=36
      local.set 11
      local.get 4
      i32.load offset=40
      local.set 12
      local.get 4
      i32.load offset=44
      local.set 13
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
        local.set 2
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 32
        i32.sub
        local.tee 9
        global.set 0
        local.get 0
        i32.load offset=8
        local.tee 3
        i32.const 40
        i32.ne
        local.set 7
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 7
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 3
                    i32.const -41
                    i32.ne
                    local.tee 3
                    br_if 2 (;@6;)
                    local.get 0
                    i32.load offset=52
                    local.tee 3
                    i32.load8_u offset=104
                    i32.const 1
                    i32.and
                    i32.eqz
                    local.set 7
                  end
                  local.get 7
                  global.get 1
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.eqz
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      i32.const 16779
                      i32.const 0
                      call $via_QTS_Dump_28
                      i32.const 0
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    br_if 5 (;@3;)
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 3
                    i32.load offset=100
                    i32.eqz
                    local.set 3
                  end
                  local.get 3
                  global.get 1
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 1
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      i32.const 11172
                      i32.const 0
                      call $via_QTS_Dump_28
                      i32.const 1
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    br_if 5 (;@3;)
                  end
                  local.get 3
                  i32.const -1
                  global.get 1
                  select
                  local.set 3
                  global.get 1
                  i32.eqz
                  local.get 2
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    call $fn_24
                    i32.const 2
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 7
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 7
                    br_if 6 (;@2;)
                    local.get 0
                    i32.load offset=8
                    local.tee 6
                    i32.const 41
                    i32.sub
                    local.set 7
                  end
                  block  ;; label = @8
                    block  ;; label = @9
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 7
                            br_table 3 (;@9;) 1 (;@11;) 1 (;@11;) 3 (;@9;) 0 (;@12;)
                          end
                          local.get 6
                          i32.const 125
                          i32.eq
                          local.tee 5
                          local.get 6
                          i32.const 93
                          i32.eq
                          local.get 6
                          i32.const 58
                          i32.sub
                          i32.const 2
                          i32.lt_u
                          i32.or
                          i32.or
                          local.tee 7
                          br_if 2 (;@9;)
                        end
                        local.get 0
                        i32.load offset=32
                        local.tee 7
                        br_if 1 (;@9;)
                        local.get 6
                        i32.const 42
                        i32.ne
                        local.set 7
                      end
                      i32.const 0
                      local.get 6
                      i32.const 0
                      local.get 12
                      local.get 7
                      global.get 1
                      select
                      local.tee 12
                      global.get 1
                      i32.const 2
                      i32.eq
                      i32.or
                      global.get 1
                      select
                      select
                      local.set 6
                      local.get 12
                      i32.eqz
                      global.get 1
                      i32.const 2
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        global.get 1
                        i32.eqz
                        local.get 2
                        i32.const 3
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          call $fn_24
                          i32.const 3
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                          local.set 7
                        end
                        global.get 1
                        if (result i32)  ;; label = @11
                          local.get 6
                        else
                          local.get 7
                          br_if 9 (;@2;)
                          i32.const 1
                        end
                        local.set 6
                      end
                      global.get 1
                      i32.eqz
                      local.get 2
                      i32.const 4
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 1
                        call $fn_187
                        i32.const 4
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
                        i32.eqz
                        local.tee 1
                        br_if 2 (;@8;)
                        br 8 (;@2;)
                      end
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=52
                      local.set 1
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 5
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 1
                      i32.const 6
                      call $fn_21
                      i32.const 5
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    local.get 6
                    i32.const 0
                    global.get 1
                    select
                    local.set 6
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 0
                    i32.load offset=52
                    local.tee 3
                    i32.load8_u offset=104
                    local.set 1
                  end
                  local.get 6
                  global.get 1
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 6
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      call $fn_59
                      i32.const 6
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 6
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 7
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      call $fn_59
                      i32.const 7
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 3
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      i32.const 124
                      i32.const 123
                      local.get 1
                      i32.const 3
                      i32.eq
                      local.tee 7
                      local.tee 5
                      select
                      local.set 11
                      local.get 0
                      i32.load offset=52
                      local.set 8
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 8
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 8
                      local.get 11
                      call $fn_21
                      i32.const 8
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=52
                      local.set 8
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 9
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 8
                      i32.const 14
                      call $fn_21
                      i32.const 9
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=52
                      local.set 8
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 10
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 8
                      i32.const 6
                      call $fn_21
                      i32.const 10
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=52
                      local.set 8
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 11
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 8
                      i32.const 6
                      call $fn_21
                      i32.const 11
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 12
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 6
                      call $fn_37
                      i32.const 12
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=52
                      local.set 8
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 13
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 8
                      i32.const 131
                      call $fn_21
                      i32.const 13
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    local.get 5
                    global.get 1
                    i32.const 2
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 0
                        i32.load offset=52
                        local.set 7
                      end
                      global.get 1
                      i32.eqz
                      local.get 2
                      i32.const 14
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 7
                        i32.const 137
                        call $fn_21
                        i32.const 14
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=52
                      local.set 7
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 15
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 7
                      i32.const 128
                      call $fn_21
                      i32.const 15
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=52
                      local.set 7
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 16
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 7
                      i32.const 62
                      call $fn_21
                      i32.const 16
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 17
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      i32.const 109
                      call $fn_30
                      i32.const 17
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 18
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      i32.const 105
                      i32.const -1
                      call $fn_36
                      i32.const 18
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 7
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 19
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 3
                      call $fn_37
                      i32.const 19
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=52
                      local.set 8
                      local.get 5
                      i32.eqz
                      local.set 5
                    end
                    block  ;; label = @9
                      local.get 5
                      global.get 1
                      i32.const 2
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        global.get 1
                        i32.eqz
                        local.get 2
                        i32.const 20
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 8
                          i32.const 135
                          call $fn_21
                          i32.const 20
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                        end
                        global.get 1
                        i32.eqz
                        br_if 1 (;@9;)
                      end
                      global.get 1
                      i32.eqz
                      local.get 2
                      i32.const 21
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 8
                        i32.const 61
                        call $fn_21
                        i32.const 21
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                      global.get 1
                      i32.eqz
                      local.get 2
                      i32.const 22
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        i32.const 68
                        call $fn_30
                        i32.const 22
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 0
                        i32.load offset=52
                        local.set 5
                      end
                      global.get 1
                      i32.eqz
                      local.get 2
                      i32.const 23
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 5
                        i32.const 136
                        call $fn_21
                        i32.const 23
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=52
                      local.set 5
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 24
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 5
                      i32.const 17
                      call $fn_21
                      i32.const 24
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 25
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      i32.const 105
                      i32.const -1
                      call $fn_36
                      i32.const 25
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 8
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=52
                      local.set 5
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 26
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 5
                      i32.const 14
                      call $fn_21
                      i32.const 26
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 27
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      i32.const 106
                      local.get 6
                      call $fn_36
                      i32.const 27
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 6
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 28
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 8
                      call $fn_37
                      i32.const 28
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=52
                      local.set 6
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 29
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 6
                      i32.const 1
                      call $fn_21
                      i32.const 29
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=52
                      i32.const 256
                      i32.add
                      local.set 6
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 30
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 6
                      i32.const 2
                      call $via_QTS_bjson_encode_32
                      i32.const 30
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=52
                      local.set 6
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 31
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 6
                      i32.const 169
                      call $fn_21
                      i32.const 31
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 32
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      i32.const 105
                      i32.const -1
                      call $fn_36
                      i32.const 32
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 6
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 1
                      i32.const 3
                      i32.ne
                      local.tee 8
                      i32.eqz
                      local.set 5
                    end
                    local.get 5
                    global.get 1
                    i32.const 2
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 0
                        i32.load offset=52
                        local.set 5
                      end
                      global.get 1
                      i32.eqz
                      local.get 2
                      i32.const 33
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 5
                        i32.const 137
                        call $fn_21
                        i32.const 33
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=52
                      local.set 5
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 34
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 5
                      i32.const 132
                      call $fn_21
                      i32.const 34
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=52
                      i32.const 256
                      i32.add
                      local.set 5
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 35
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 5
                      i32.const 0
                      call $fn_22
                      i32.const 35
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 36
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      i32.const 105
                      i32.const -1
                      call $fn_36
                      i32.const 36
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 5
                    end
                    local.get 8
                    local.get 8
                    i32.eqz
                    global.get 1
                    select
                    local.tee 8
                    global.get 1
                    i32.const 2
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 0
                        i32.load offset=52
                        local.set 8
                      end
                      global.get 1
                      i32.eqz
                      local.get 2
                      i32.const 37
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 8
                        i32.const 137
                        call $fn_21
                        i32.const 37
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=52
                      local.set 8
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 38
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 8
                      i32.const 128
                      call $fn_21
                      i32.const 38
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=52
                      local.set 8
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 39
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 8
                      i32.const 62
                      call $fn_21
                      i32.const 39
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 40
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      i32.const 109
                      call $fn_30
                      i32.const 40
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 41
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      i32.const 104
                      local.get 3
                      call $fn_36
                      i32.const 41
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 8
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=52
                      local.set 8
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 42
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 8
                      i32.const 61
                      call $fn_21
                      i32.const 42
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 43
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      i32.const 68
                      call $fn_30
                      i32.const 43
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 44
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 5
                      call $fn_37
                      i32.const 44
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=52
                      local.set 5
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 45
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 5
                      i32.const 15
                      call $fn_21
                      i32.const 45
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=52
                      local.set 5
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 46
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 5
                      i32.const 15
                      call $fn_21
                      i32.const 46
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=52
                      local.set 5
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 47
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 5
                      i32.const 15
                      call $fn_21
                      i32.const 47
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 48
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      i32.const 1
                      call $fn_269
                      i32.const 48
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 49
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 6
                      call $fn_37
                      i32.const 49
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=52
                      local.set 6
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 50
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 6
                      i32.const 132
                      call $fn_21
                      i32.const 50
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=52
                      i32.const 256
                      i32.add
                      local.set 6
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 51
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 6
                      i32.const 1
                      call $fn_22
                      i32.const 51
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 52
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      i32.const 105
                      i32.const -1
                      call $fn_36
                      i32.const 52
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 6
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 1
                      i32.const 3
                      i32.ne
                      local.tee 1
                      i32.eqz
                      local.set 5
                    end
                    local.get 5
                    global.get 1
                    i32.const 2
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 0
                        i32.load offset=52
                        local.set 5
                      end
                      global.get 1
                      i32.eqz
                      local.get 2
                      i32.const 53
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 5
                        i32.const 137
                        call $fn_21
                        i32.const 53
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=52
                      local.set 5
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 54
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 5
                      i32.const 128
                      call $fn_21
                      i32.const 54
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=52
                      local.set 5
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 55
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 5
                      i32.const 62
                      call $fn_21
                      i32.const 55
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 56
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      i32.const 109
                      call $fn_30
                      i32.const 56
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 57
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      i32.const 104
                      local.get 3
                      call $fn_36
                      i32.const 57
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 3
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 58
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      i32.const 106
                      local.get 7
                      call $fn_36
                      i32.const 58
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 3
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 59
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 6
                      call $fn_37
                      i32.const 59
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=52
                      local.set 3
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 60
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 3
                      i32.const 132
                      call $fn_21
                      i32.const 60
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=52
                      i32.const 256
                      i32.add
                      local.set 3
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 61
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 3
                      i32.const 2
                      call $fn_22
                      i32.const 61
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 62
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      i32.const 105
                      i32.const -1
                      call $fn_36
                      i32.const 62
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 3
                    end
                    local.get 1
                    local.get 1
                    i32.eqz
                    global.get 1
                    select
                    local.tee 1
                    global.get 1
                    i32.const 2
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 0
                        i32.load offset=52
                        local.set 1
                      end
                      global.get 1
                      i32.eqz
                      local.get 2
                      i32.const 63
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 1
                        i32.const 137
                        call $fn_21
                        i32.const 63
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 64
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 3
                      call $fn_37
                      i32.const 64
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=52
                      local.set 1
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 65
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 1
                      i32.const 49
                      call $fn_21
                      i32.const 65
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    local.get 3
                    i32.const 0
                    global.get 1
                    select
                    local.set 3
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 66
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      i32.const 0
                      call $fn_30
                      i32.const 66
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=52
                      i32.const 256
                      i32.add
                      local.set 1
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 67
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 1
                      i32.const 4
                      call $fn_22
                      i32.const 67
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 68
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 7
                      call $fn_37
                      i32.const 68
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=52
                      local.set 1
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 69
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 1
                      i32.const 61
                      call $fn_21
                      i32.const 69
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 70
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      i32.const 68
                      call $fn_30
                      i32.const 70
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=52
                      local.set 1
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 71
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 1
                      i32.const 15
                      call $fn_21
                      i32.const 71
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=52
                      local.set 1
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 72
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 1
                      i32.const 15
                      call $fn_21
                      i32.const 72
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=52
                      local.set 0
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 73
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      i32.const 15
                      call $fn_21
                      i32.const 73
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    br_if 6 (;@2;)
                  end
                  global.get 1
                  i32.const 2
                  i32.eq
                  local.get 10
                  local.get 1
                  local.get 1
                  i32.const 3
                  i32.eq
                  global.get 1
                  select
                  local.tee 1
                  global.get 1
                  select
                  i32.or
                  if  ;; label = @8
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 74
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 3
                      i32.const 137
                      call $fn_21
                      i32.const 74
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    if (result i32)  ;; label = @9
                      local.get 3
                    else
                      local.get 0
                      i32.load offset=52
                    end
                    local.set 3
                  end
                  global.get 1
                  i32.eqz
                  local.get 2
                  i32.const 75
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 3
                    i32.const 134
                    call $fn_21
                    i32.const 75
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  local.get 2
                  i32.const 76
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    i32.const 104
                    i32.const -1
                    call $fn_36
                    i32.const 76
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 1
                  end
                  global.get 1
                  i32.eqz
                  local.get 2
                  i32.const 77
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    i32.const 1
                    call $fn_269
                    i32.const 77
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  br_if 2 (;@5;)
                end
                global.get 1
                i32.eqz
                local.get 2
                i32.const 78
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  i32.const 0
                  i32.const 1
                  call $fn_168
                  i32.const 78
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
                  i32.const -92
                  i32.ne
                  local.tee 3
                  br_if 1 (;@6;)
                  local.get 0
                  i32.load offset=12
                  local.set 1
                end
                global.get 1
                i32.eqz
                local.get 2
                i32.const 79
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  i32.const 3
                  i32.const 0
                  local.get 1
                  call $fn_211
                  i32.const 79
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 3
                end
                global.get 1
                i32.eqz
                br_if 4 (;@2;)
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 0
                i32.const 137
                call $fn_74
                local.set 3
              end
              block  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  global.get 1
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=44
                      i32.const 1
                      call $fn_100
                      local.tee 3
                      i32.const -59
                      i32.eq
                      local.set 7
                      local.get 7
                      local.get 3
                      i32.const 10
                      i32.eq
                      i32.or
                      local.tee 3
                      br_if 3 (;@6;)
                      local.get 0
                      i32.load offset=32
                      local.set 8
                      local.get 0
                      i32.load offset=12
                      local.set 6
                      i32.const -1
                      local.set 3
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 80
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      call $fn_24
                      i32.const 80
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 7
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 7
                      br_if 7 (;@2;)
                      local.get 0
                      i32.load offset=8
                      local.tee 7
                      i32.const 40
                      i32.eq
                      local.set 5
                    end
                    block  ;; label = @9
                      global.get 1
                      i32.const 2
                      i32.eq
                      local.get 10
                      local.get 5
                      global.get 1
                      select
                      i32.or
                      if  ;; label = @10
                        global.get 1
                        i32.eqz
                        local.get 2
                        i32.const 81
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          i32.const 0
                          i32.const 1
                          call $fn_168
                          i32.const 81
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                          local.set 7
                        end
                        global.get 1
                        if (result i32)  ;; label = @11
                          local.get 7
                        else
                          local.get 7
                          i32.const -92
                          i32.eq
                          local.tee 7
                          br_if 2 (;@9;)
                          local.get 0
                          i32.load offset=8
                        end
                        local.set 7
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 7
                        i32.const -125
                        i32.ne
                        local.tee 7
                        br_if 3 (;@7;)
                        local.get 0
                        i32.load offset=24
                        local.tee 7
                        br_if 3 (;@7;)
                        local.get 0
                        i32.load offset=44
                        i32.const 1
                        call $fn_100
                        i32.const -92
                        i32.ne
                        local.tee 7
                        br_if 3 (;@7;)
                      end
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 82
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      i32.const 3
                      i32.const 2
                      local.get 6
                      call $fn_211
                      i32.const 82
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 3
                    end
                    global.get 1
                    i32.eqz
                    br_if 6 (;@2;)
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 0
                    i32.load offset=8
                    local.tee 3
                    i32.const -125
                    i32.eq
                    local.set 7
                  end
                  global.get 1
                  i32.const 2
                  i32.eq
                  local.get 10
                  local.get 7
                  global.get 1
                  select
                  i32.or
                  if  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=44
                      i32.const 1
                      call $fn_100
                      i32.const -92
                      i32.eq
                      local.set 3
                    end
                    local.get 3
                    global.get 1
                    i32.const 2
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 0
                        i32.load offset=12
                        local.set 1
                      end
                      global.get 1
                      i32.eqz
                      local.get 2
                      i32.const 83
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        i32.const 3
                        i32.const 0
                        local.get 1
                        call $fn_211
                        i32.const 83
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 3
                      end
                      global.get 1
                      i32.eqz
                      br_if 7 (;@2;)
                    end
                    global.get 1
                    if (result i32)  ;; label = @9
                      local.get 3
                    else
                      local.get 0
                      i32.load offset=8
                    end
                    local.set 3
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 3
                    i32.const 32
                    i32.or
                    i32.const 123
                    i32.ne
                    local.tee 3
                    br_if 2 (;@6;)
                    local.get 9
                    i32.const 20
                    i32.add
                    local.set 3
                  end
                  global.get 1
                  i32.eqz
                  local.get 2
                  i32.const 84
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 3
                    i32.const 0
                    call $fn_168
                    i32.const 84
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 3
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 3
                    i32.const 61
                    i32.ne
                    local.tee 3
                    br_if 2 (;@6;)
                    local.get 9
                    i32.load offset=20
                    i32.const 2
                    i32.and
                    local.set 1
                  end
                  global.get 1
                  i32.eqz
                  local.get 2
                  i32.const 85
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    i32.const 0
                    i32.const 0
                    i32.const 0
                    local.get 1
                    i32.const 1
                    i32.const 0
                    call $fn_210
                    i32.const 85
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
                    i32.const 31
                    i32.shr_s
                    local.set 3
                    br 6 (;@2;)
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 0
                  local.get 8
                  i32.store offset=32
                  local.get 0
                  local.get 6
                  i32.store offset=44
                end
                global.get 1
                i32.eqz
                local.get 2
                i32.const 86
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  call $fn_24
                  i32.const 86
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 7
                end
                global.get 1
                i32.const 1
                local.get 7
                select
                i32.eqz
                br_if 4 (;@2;)
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                i32.const 0
                local.set 7
                i32.const -1
                local.set 3
                local.get 0
                i32.load offset=8
                i32.const -125
                i32.eq
                if (result i32)  ;; label = @7
                  local.get 0
                  i32.load offset=16
                else
                  local.get 7
                end
                local.set 7
              end
              global.get 1
              i32.eqz
              local.get 2
              i32.const 87
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                i32.const -94
                local.get 1
                call $fn_593
                i32.const 87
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
                local.get 0
                i32.load offset=8
                local.tee 6
                i32.const -90
                i32.eq
                local.set 5
              end
              local.get 5
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                local.get 2
                i32.const 88
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  call $fn_59
                  i32.const 88
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 6
                end
                loop  ;; label = @7
                  global.get 1
                  i32.eqz
                  local.get 2
                  i32.const 89
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    call $fn_24
                    i32.const 89
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 5
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 5
                    br_if 6 (;@2;)
                    local.get 0
                    i32.load offset=52
                    local.set 5
                  end
                  global.get 1
                  i32.eqz
                  local.get 2
                  i32.const 90
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 5
                    i32.const 17
                    call $fn_21
                    i32.const 90
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 0
                    i32.load offset=52
                    local.set 5
                  end
                  global.get 1
                  i32.eqz
                  local.get 2
                  i32.const 91
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 5
                    i32.const 174
                    call $fn_21
                    i32.const 91
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  local.get 2
                  i32.const 92
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    i32.const 104
                    local.get 6
                    call $fn_36
                    i32.const 92
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 5
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 0
                    i32.load offset=52
                    local.set 5
                  end
                  global.get 1
                  i32.eqz
                  local.get 2
                  i32.const 93
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 5
                    i32.const 14
                    call $fn_21
                    i32.const 93
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  local.get 2
                  i32.const 94
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    i32.const 8
                    local.get 1
                    call $fn_300
                    i32.const 94
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 5
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 5
                    br_if 6 (;@2;)
                    local.get 0
                    i32.load offset=8
                    i32.const -90
                    i32.eq
                    local.tee 5
                    br_if 1 (;@7;)
                  end
                end
                global.get 1
                i32.eqz
                local.get 2
                i32.const 95
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 6
                  call $fn_37
                  i32.const 95
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                if (result i32)  ;; label = @7
                  local.get 6
                else
                  local.get 0
                  i32.load offset=8
                end
                local.set 6
              end
              local.get 5
              local.get 6
              i32.const 63
              i32.eq
              global.get 1
              select
              local.tee 5
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                local.get 2
                i32.const 96
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  call $fn_24
                  i32.const 96
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 6
                end
                global.get 1
                i32.const 1
                local.get 6
                select
                i32.eqz
                br_if 4 (;@2;)
                global.get 1
                i32.eqz
                local.get 2
                i32.const 97
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  i32.const 104
                  i32.const -1
                  call $fn_36
                  i32.const 97
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 6
                end
                global.get 1
                i32.eqz
                local.get 2
                i32.const 98
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  call $fn_83
                  i32.const 98
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 5
                end
                global.get 1
                i32.const 1
                local.get 5
                select
                i32.eqz
                br_if 4 (;@2;)
                global.get 1
                i32.eqz
                local.get 2
                i32.const 99
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  i32.const 58
                  call $fn_44
                  i32.const 99
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 5
                end
                global.get 1
                i32.const 1
                local.get 5
                select
                i32.eqz
                br_if 4 (;@2;)
                global.get 1
                i32.eqz
                local.get 2
                i32.const 100
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  i32.const 106
                  i32.const -1
                  call $fn_36
                  i32.const 100
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 8
                end
                global.get 1
                i32.eqz
                local.get 2
                i32.const 101
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 6
                  call $fn_37
                  i32.const 101
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                local.get 2
                i32.const 102
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  call $fn_187
                  i32.const 102
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 6
                end
                global.get 1
                i32.const 1
                local.get 6
                select
                i32.eqz
                br_if 4 (;@2;)
                global.get 1
                i32.eqz
                local.get 2
                i32.const 103
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 8
                  call $fn_37
                  i32.const 103
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                if (result i32)  ;; label = @7
                  local.get 6
                else
                  local.get 0
                  i32.load offset=8
                end
                local.set 6
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 6
                i32.const 61
                i32.ne
                local.tee 8
                local.get 6
                i32.const 123
                i32.add
                i32.const 11
                i32.gt_u
                i32.and
                i32.eqz
                local.set 3
              end
              local.get 3
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 0
                  i32.load offset=12
                  local.set 3
                end
                global.get 1
                i32.eqz
                local.get 2
                i32.const 104
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  call $fn_24
                  i32.const 104
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 5
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 5
                  br_if 4 (;@3;)
                  local.get 9
                  i32.const 24
                  i32.add
                  local.set 11
                  local.get 9
                  i32.const 16
                  i32.add
                  local.set 10
                  local.get 9
                  i32.const 12
                  i32.add
                  local.set 13
                  local.get 9
                  i32.const 28
                  i32.add
                  local.set 5
                end
                global.get 1
                i32.eqz
                local.get 2
                i32.const 105
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 5
                  local.get 11
                  local.get 10
                  local.get 13
                  i32.const 0
                  local.get 8
                  local.get 6
                  call $fn_186
                  i32.const 105
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 5
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 5
                  i32.const 0
                  i32.lt_s
                  local.tee 5
                  br_if 4 (;@3;)
                end
                global.get 1
                i32.eqz
                local.get 2
                i32.const 106
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  call $fn_187
                  i32.const 106
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 1
                end
                local.get 1
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 9
                    i32.load offset=16
                    local.set 1
                    local.get 0
                    i32.load
                    local.set 0
                  end
                  global.get 1
                  i32.eqz
                  local.get 2
                  i32.const 107
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    call $fn_26
                    i32.const 107
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  br_if 4 (;@3;)
                end
                block  ;; label = @7
                  local.get 1
                  local.get 6
                  i32.const 61
                  i32.eq
                  global.get 1
                  select
                  local.tee 1
                  global.get 1
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 9
                      i32.load offset=28
                      local.tee 1
                      i32.const 182
                      i32.ne
                      local.get 1
                      i32.const 59
                      i32.ne
                      local.tee 6
                      i32.and
                      local.tee 3
                      br_if 2 (;@7;)
                      local.get 7
                      local.get 9
                      i32.load offset=16
                      i32.ne
                      local.tee 3
                      br_if 2 (;@7;)
                    end
                    global.get 1
                    i32.eqz
                    local.get 2
                    i32.const 108
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 7
                      call $fn_170
                      i32.const 108
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                  global.get 1
                  i32.eqz
                  local.get 2
                  i32.const 109
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 3
                    call $fn_99
                    i32.const 109
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 6
                    i32.const 32235
                    i32.add
                    i32.load8_u
                    local.set 3
                    local.get 0
                    i32.load offset=52
                    local.set 1
                  end
                  global.get 1
                  i32.eqz
                  local.get 2
                  i32.const 110
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 1
                    local.get 3
                    call $fn_21
                    i32.const 110
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 9
                    i32.load offset=28
                    local.set 1
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 9
                  i32.load offset=16
                  local.set 6
                  local.get 9
                  i32.load offset=12
                  local.set 5
                  local.get 9
                  i32.load offset=24
                  local.set 7
                  i32.const 0
                  local.set 3
                end
                global.get 1
                i32.eqz
                local.get 2
                i32.const 111
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  local.get 7
                  local.get 6
                  local.get 5
                  i32.const 2
                  i32.const 0
                  call $fn_209
                  i32.const 111
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                br_if 4 (;@2;)
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                i32.const 0
                local.set 3
                local.get 6
                i32.const 111
                i32.add
                i32.const 2
                i32.gt_u
                local.tee 5
                br_if 4 (;@2;)
              end
              global.get 1
              i32.eqz
              local.get 2
              i32.const 112
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                call $fn_24
                i32.const 112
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
                br_if 3 (;@3;)
                local.get 9
                i32.const 16
                i32.add
                local.set 8
                local.get 9
                i32.const 12
                i32.add
                local.set 11
                local.get 9
                i32.const 8
                i32.add
                local.set 10
                local.get 9
                i32.const 24
                i32.add
                local.set 5
                local.get 9
                i32.const 28
                i32.add
                local.set 3
              end
              global.get 1
              i32.eqz
              local.get 2
              i32.const 113
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 3
                local.get 5
                local.get 8
                local.get 11
                local.get 10
                i32.const 1
                local.get 6
                call $fn_186
                i32.const 113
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
                i32.const 0
                i32.lt_s
                local.tee 3
                br_if 3 (;@3;)
                local.get 0
                i32.load offset=52
                local.set 3
              end
              global.get 1
              i32.eqz
              local.get 2
              i32.const 114
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 3
                i32.const 17
                call $fn_21
                i32.const 114
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              local.get 3
              local.get 6
              i32.const -109
              i32.eq
              global.get 1
              select
              local.tee 3
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 0
                  i32.load offset=52
                  local.set 3
                end
                global.get 1
                i32.eqz
                local.get 2
                i32.const 115
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 3
                  i32.const 174
                  call $fn_21
                  i32.const 115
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
                i32.const 105
                i32.const 104
                local.get 6
                i32.const -110
                i32.eq
                select
                local.set 3
              end
              global.get 1
              i32.eqz
              local.get 2
              i32.const 116
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 3
                i32.const -1
                call $fn_36
                i32.const 116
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
                local.get 0
                i32.load offset=52
                local.set 3
              end
              global.get 1
              i32.eqz
              local.get 2
              i32.const 117
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 3
                i32.const 14
                call $fn_21
                i32.const 117
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              local.get 2
              i32.const 118
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                call $fn_187
                i32.const 118
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 1
              end
              local.get 1
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 9
                  i32.load offset=16
                  local.set 1
                  local.get 0
                  i32.load
                  local.set 0
                end
                global.get 1
                i32.eqz
                local.get 2
                i32.const 119
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  call $fn_26
                  i32.const 119
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                br_if 3 (;@3;)
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 9
                i32.load offset=28
                local.tee 1
                i32.const 182
                i32.ne
                local.get 1
                i32.const 59
                i32.ne
                local.tee 5
                i32.and
                local.set 3
              end
              block  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 3
                  br_if 1 (;@6;)
                  local.get 7
                  local.get 9
                  i32.load offset=16
                  i32.ne
                  local.tee 3
                  br_if 1 (;@6;)
                end
                global.get 1
                i32.eqz
                local.get 2
                i32.const 120
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 7
                  call $fn_170
                  i32.const 120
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
                local.get 9
                i32.load offset=8
                local.tee 3
                i32.const 4
                i32.ge_u
                br_if 2 (;@4;)
                local.get 0
                i32.load offset=52
                local.set 7
                i32.const 387323153
                local.get 3
                i32.const 3
                i32.shl
                i32.shr_u
                i32.const 23
                i32.and
                local.set 5
              end
              global.get 1
              i32.eqz
              local.get 2
              i32.const 121
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 7
                local.get 5
                call $fn_21
                i32.const 121
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 9
                i32.load offset=12
                local.set 8
                local.get 9
                i32.load offset=24
                local.set 7
                local.get 9
                i32.load offset=16
                local.set 5
              end
              global.get 1
              i32.eqz
              local.get 2
              i32.const 122
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                local.get 7
                local.get 5
                local.get 8
                i32.const 1
                i32.const 0
                call $fn_209
                i32.const 122
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              local.get 2
              i32.const 123
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                i32.const 106
                i32.const -1
                call $fn_36
                i32.const 123
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 1
              end
              global.get 1
              i32.eqz
              local.get 2
              i32.const 124
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 6
                call $fn_37
                i32.const 124
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              loop  ;; label = @6
                local.get 3
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 0
                    i32.load offset=52
                    local.set 7
                  end
                  global.get 1
                  i32.eqz
                  local.get 2
                  i32.const 125
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 7
                    i32.const 15
                    call $fn_21
                    i32.const 125
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 3
                    i32.const 1
                    i32.sub
                    local.set 3
                    br 2 (;@6;)
                  end
                end
              end
            end
            global.get 1
            i32.eqz
            local.get 2
            i32.const 126
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              call $fn_37
              i32.const 126
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 3
              br 3 (;@2;)
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            call $fn_47
            unreachable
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
        local.get 9
        i32.const 32
        i32.add
        global.set 0
        local.get 3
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
    local.get 3
    i32.store offset=8
    local.get 4
    local.get 5
    i32.store offset=12
    local.get 4
    local.get 6
    i32.store offset=16
    local.get 4
    local.get 7
    i32.store offset=20
    local.get 4
    local.get 8
    i32.store offset=24
    local.get 4
    local.get 9
    i32.store offset=28
    local.get 4
    local.get 10
    i32.store offset=32
    local.get 4
    local.get 11
    i32.store offset=36
    local.get 4
    local.get 12
    i32.store offset=40
    local.get 4
    local.get 13
    i32.store offset=44
    global.get 2
    global.get 2
    i32.load
    i32.const 48
    i32.add
    i32.store
    i32.const 0)
  ;; Function 188
  (func $fn_188 (type 26) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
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
      local.tee 8
      i32.load
      local.set 0
      local.get 8
      i32.load offset=4
      local.set 1
      local.get 8
      i32.load offset=8
      local.set 2
      local.get 8
      i32.load offset=12
      local.set 3
      local.get 8
      i32.load offset=16
      local.set 4
      local.get 8
      i32.load offset=20
      local.set 5
      local.get 8
      i32.load offset=24
      local.set 7
      local.get 8
      i32.load offset=28
      local.set 9
      local.get 8
      i32.load offset=32
      local.set 8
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
        i32.eqz
        if  ;; label = @3
          global.get 0
          i32.const -64
          i32.add
          local.tee 7
          global.set 0
          local.get 1
          i32.load
          local.get 2
          i32.le_u
          local.set 9
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 9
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
                  i32.store offset=52
                  local.get 7
                  local.get 3
                  i32.store offset=48
                  local.get 7
                  i32.const 48
                  i32.add
                  local.set 1
                end
                global.get 1
                i32.eqz
                local.get 6
                i32.eqz
                i32.or
                if  ;; label = @7
                  local.get 0
                  i32.const 23016
                  local.get 1
                  call $fn_55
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
                i32.load offset=4
                local.get 4
                i32.ge_s
                local.set 9
              end
              block  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 9
                  br_if 1 (;@6;)
                  local.get 1
                  local.get 4
                  i32.store offset=4
                  local.get 4
                  i32.const 65535
                  i32.lt_s
                  local.tee 9
                  br_if 1 (;@6;)
                  local.get 7
                  local.get 2
                  i32.store offset=4
                  local.get 7
                  local.get 3
                  i32.store
                end
                global.get 1
                i32.eqz
                local.get 6
                i32.const 1
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  i32.const 23056
                  local.get 7
                  call $fn_55
                  i32.const 1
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
              if (result i32)  ;; label = @6
                local.get 8
              else
                local.get 1
                i32.load offset=8
                local.get 2
                i32.const 1
                i32.shl
                i32.add
                local.tee 9
                i32.load16_u
                local.tee 3
                i32.const 65535
                i32.ne
              end
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 9
                local.get 3
                local.get 4
                i32.ne
                global.get 1
                select
                local.tee 9
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 7
                    local.get 2
                    i32.store offset=40
                    local.get 7
                    local.get 4
                    i32.store offset=36
                    local.get 7
                    local.get 3
                    i32.store offset=32
                    local.get 7
                    i32.const 32
                    i32.add
                    local.set 1
                  end
                  global.get 1
                  i32.eqz
                  local.get 6
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    i32.const 22977
                    local.get 1
                    call $fn_55
                    i32.const 2
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  br_if 2 (;@5;)
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 5
                  local.get 1
                  i32.load offset=12
                  local.get 2
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.tee 1
                  i32.eq
                  local.tee 3
                  br_if 4 (;@3;)
                  local.get 7
                  local.get 2
                  i32.store offset=24
                  local.get 7
                  local.get 5
                  i32.store offset=20
                  local.get 7
                  local.get 1
                  i32.store offset=16
                  local.get 7
                  i32.const 16
                  i32.add
                  local.set 1
                end
                global.get 1
                i32.eqz
                local.get 6
                i32.const 3
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  i32.const 22934
                  local.get 1
                  call $fn_55
                  i32.const 3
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
                local.get 9
                local.get 4
                i32.store16
                local.get 1
                i32.load offset=12
                local.get 2
                i32.const 2
                i32.shl
                i32.add
                local.get 5
                i32.store
                local.get 1
                i32.const 24
                i32.add
                local.set 4
                local.get 1
                i32.load offset=20
                i32.const 1
                i32.add
                local.set 5
                local.get 1
                i32.const 16
                i32.add
                local.set 3
              end
              global.get 1
              i32.eqz
              local.get 6
              i32.const 4
              i32.eq
              i32.or
              if (result i32)  ;; label = @6
                local.get 0
                local.get 3
                i32.const 4
                local.get 4
                local.get 5
                call $fn_85
                i32.const 4
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              else
                local.get 0
              end
              global.get 1
              i32.or
              i32.eqz
              br_if 1 (;@4;)
            end
            i32.const -1
            global.get 1
            i32.eqz
            br_if 2 (;@2;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 1
            local.get 1
            i32.load offset=20
            local.tee 0
            i32.const 1
            i32.add
            i32.store offset=20
            local.get 1
            i32.load offset=16
            local.tee 1
            local.get 0
            i32.const 2
            i32.shl
            i32.add
            local.get 2
            i32.store
          end
        end
        local.get 1
        i32.const 0
        global.get 1
        select
      end
      local.set 1
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 7
        i32.const -64
        i32.sub
        global.set 0
        local.get 1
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
    local.get 9
    i32.store offset=28
    local.get 6
    local.get 8
    i32.store offset=32
    global.get 2
    global.get 2
    i32.load
    i32.const 36
    i32.add
    i32.store
    i32.const 0)
  ;; Function 189
  (func $fn_189 (type 4) (param i32) (result i32)
    (local i32 i32 i32 i32 i32)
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
      i32.load offset=4
      local.set 3
      local.get 2
      i32.load offset=8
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
        local.set 1
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 3
        global.set 0
        local.get 0
        i32.load offset=8
        local.tee 5
        i32.const -86
        i32.eq
        local.set 4
      end
      block  ;; label = @2
        global.get 1
        if (result i32)  ;; label = @3
          local.get 4
        else
          local.get 4
          br_if 1 (;@2;)
          local.get 5
          i32.const 59
          i32.ne
        end
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 5
            i32.const 125
            i32.eq
            br_if 2 (;@2;)
            local.get 0
            i32.load offset=32
            br_if 2 (;@2;)
            local.get 3
            i32.const 59
            i32.store
          end
          global.get 1
          i32.eqz
          local.get 1
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 23856
            local.get 3
            call $via_QTS_Dump_28
            i32.const 0
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i32.const -1
            local.set 2
            br 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        local.get 1
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          call $fn_24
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
        local.get 3
        i32.const 16
        i32.add
        global.set 0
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
    local.get 3
    i32.store offset=4
    local.get 1
    local.get 2
    i32.store offset=8
    global.get 2
    global.get 2
    i32.load
    i32.const 12
    i32.add
    i32.store
    i32.const 0)
  ;; Function 190
  (func $fn_190 (type 1) (param i32 i32 i32) (result i32)
    (local i32)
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
      i32.load offset=4
      local.set 1
      local.get 2
      i32.load offset=8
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
      local.get 3
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_22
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
        i32.load offset=4
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 3
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 2
        call $fn_191
        drop
        i32.const 1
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
  ;; Function 191
  (func $fn_191 (type 3) (param i32 i32) (result i32)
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
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i32.load offset=4
      local.set 1
      local.get 2
      i32.load offset=8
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
      if (result i32)  ;; label = @2
        local.get 2
      else
        local.get 0
        i32.load offset=8
        local.get 0
        i32.load offset=4
        local.tee 2
        i32.sub
        i32.const 3
        i32.le_u
      end
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        local.get 3
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $via_QTS_bjson_encode_604
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 0
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        local.get 0
        i32.load
        i32.add
        local.get 1
        i32.store align=1
        local.get 0
        local.get 2
        i32.const 4
        i32.add
        i32.store offset=4
        i32.const 0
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
  ;; Function 192
  ;; Direct callers in the API: QTS_ExecutePendingJob, QTS_FreeContext, QTS_NewContext
  (func $fn_192 (type 9) (param i32)
    (local i32 i32 i32 i32 i32 i32 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 32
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
      i64.load offset=8 align=4
      local.set 7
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
        local.set 2
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        local.tee 1
        i32.const 1
        i32.sub
        local.tee 3
        i32.store
        local.get 1
        i32.const 1
        i32.gt_s
        local.set 1
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          br_if 1 (;@2;)
          local.get 3
          i32.eqz
          local.set 1
        end
        local.get 1
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.load offset=16
            local.set 3
            i32.const 0
            local.set 1
          end
          global.get 1
          i32.eqz
          local.get 2
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 0
            call $fn_762
            i32.const 0
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 0
            i64.load offset=208
            local.set 7
          end
          global.get 1
          i32.eqz
          local.get 2
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 7
            call $fn_20
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 0
            i64.load offset=216
            local.set 7
          end
          global.get 1
          i32.eqz
          local.get 2
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 7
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
          if  ;; label = @4
            local.get 0
            i64.load offset=192
            local.set 7
          end
          global.get 1
          i32.eqz
          local.get 2
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 7
            call $fn_20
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
            local.get 0
            i64.load offset=200
            local.set 7
          end
          global.get 1
          i32.eqz
          local.get 2
          i32.const 4
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 7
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
            local.get 0
            i64.load offset=184
            local.set 7
          end
          global.get 1
          i32.eqz
          local.get 2
          i32.const 5
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 7
            call $fn_20
            i32.const 5
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          local.get 5
          local.get 0
          i32.const 104
          i32.add
          global.get 1
          select
          local.set 5
          loop  ;; label = @4
            local.get 4
            local.get 6
            local.get 1
            i32.const 8
            i32.eq
            global.get 1
            select
            local.tee 6
            global.get 1
            select
            local.tee 4
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 1
              i32.const 0
              global.get 1
              select
              local.set 1
              loop  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  local.get 3
                  i32.load offset=64
                  i32.lt_s
                  local.set 6
                  local.get 0
                  i32.load offset=56
                  local.set 5
                end
                local.get 6
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 5
                    local.get 1
                    i32.const 3
                    i32.shl
                    local.tee 6
                    i32.add
                    local.tee 5
                    i64.load
                    local.set 7
                  end
                  global.get 1
                  i32.eqz
                  local.get 2
                  i32.const 6
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 7
                    call $fn_20
                    i32.const 6
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 1
                    i32.const 1
                    i32.add
                    local.set 1
                    br 2 (;@6;)
                  end
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 3
                i32.const 16
                i32.add
                local.set 1
                local.get 3
                i32.load offset=4
                local.set 3
              end
              global.get 1
              i32.eqz
              local.get 2
              i32.const 7
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 1
                local.get 5
                local.get 3
                call_indirect (type 0)
                i32.const 7
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 0
                i64.load offset=168
                local.set 7
              end
              global.get 1
              i32.eqz
              local.get 2
              i32.const 8
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 7
                call $fn_20
                i32.const 8
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 0
                i64.load offset=176
                local.set 7
              end
              global.get 1
              i32.eqz
              local.get 2
              i32.const 9
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 7
                call $fn_20
                i32.const 9
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 0
                i64.load offset=96
                local.set 7
              end
              global.get 1
              i32.eqz
              local.get 2
              i32.const 10
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 7
                call $fn_20
                i32.const 10
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 0
                i64.load offset=80
                local.set 7
              end
              global.get 1
              i32.eqz
              local.get 2
              i32.const 11
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 7
                call $fn_20
                i32.const 11
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 0
                i64.load offset=88
                local.set 7
              end
              global.get 1
              i32.eqz
              local.get 2
              i32.const 12
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 7
                call $fn_20
                i32.const 12
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 0
                i64.load offset=72
                local.set 7
              end
              global.get 1
              i32.eqz
              local.get 2
              i32.const 13
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 7
                call $fn_20
                i32.const 13
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 0
                i64.load offset=64
                local.set 7
              end
              global.get 1
              i32.eqz
              local.get 2
              i32.const 14
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 7
                call $fn_20
                i32.const 14
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 0
                i32.load offset=36
                local.set 3
                local.get 0
                i32.load offset=16
                local.set 1
              end
              global.get 1
              i32.eqz
              local.get 2
              i32.const 15
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 1
                local.get 3
                call $fn_348
                i32.const 15
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 0
                i32.load offset=40
                local.set 3
                local.get 0
                i32.load offset=16
                local.set 1
              end
              global.get 1
              i32.eqz
              local.get 2
              i32.const 16
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 1
                local.get 3
                call $fn_348
                i32.const 16
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 0
                i32.load offset=44
                local.set 3
                local.get 0
                i32.load offset=16
                local.set 1
              end
              global.get 1
              i32.eqz
              local.get 2
              i32.const 17
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 1
                local.get 3
                call $fn_348
                i32.const 17
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 0
                i32.load offset=48
                local.set 3
                local.get 0
                i32.load offset=16
                local.set 1
              end
              global.get 1
              i32.eqz
              local.get 2
              i32.const 18
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 1
                local.get 3
                call $fn_348
                i32.const 18
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 0
                i32.load offset=52
                local.set 3
                local.get 0
                i32.load offset=16
                local.set 1
              end
              global.get 1
              i32.eqz
              local.get 2
              i32.const 19
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 1
                local.get 3
                call $fn_348
                i32.const 19
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 0
                i32.load offset=20
                local.tee 1
                local.get 0
                i32.load offset=24
                local.tee 3
                i32.store offset=4
                local.get 3
                local.get 1
                i32.store
                local.get 0
                i64.const 0
                i64.store offset=20 align=4
                local.get 0
                i32.load offset=8
                local.tee 1
                local.get 0
                i32.load offset=12
                local.tee 3
                i32.store offset=4
                local.get 3
                local.get 1
                i32.store
                local.get 0
                i64.const 0
                i64.store offset=8
                local.get 0
                i32.load offset=16
                local.tee 1
                i32.const 16
                i32.add
                local.set 3
                local.get 1
                i32.load offset=4
                local.set 1
              end
              global.get 1
              i32.eqz
              local.get 2
              i32.const 20
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 3
                local.get 0
                local.get 1
                call_indirect (type 0)
                i32.const 20
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              br_if 3 (;@2;)
            end
            local.get 4
            i32.eqz
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 5
                local.get 1
                i32.const 3
                i32.shl
                i32.add
                local.tee 6
                i64.load
                local.set 7
              end
              global.get 1
              i32.eqz
              local.get 2
              i32.const 21
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 7
                call $fn_20
                i32.const 21
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 1
                i32.const 1
                i32.add
                local.set 1
                br 2 (;@4;)
              end
            end
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i32.const 22294
          i32.const 18527
          i32.const 2344
          i32.const 4891
          call $host_b
          unreachable
        end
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
    local.get 2
    local.get 7
    i64.store offset=8 align=4
    local.get 2
    local.get 3
    i32.store offset=16
    local.get 2
    local.get 5
    i32.store offset=20
    local.get 2
    local.get 6
    i32.store offset=24
    local.get 2
    local.get 4
    i32.store offset=28
    global.get 2
    global.get 2
    i32.load
    i32.const 32
    i32.add
    i32.store)
  ;; Function 193
  (func $fn_193 (type 14) (param i32 i32 i64) (result i32)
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
        call $via_QTS_Dump_662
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
  ;; Function 194
  ;; Direct call path from QTS_NewContext
  (func $via_QTS_NewContext_194 (type 32) (param i32 i64 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 76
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
      i64.load offset=24 align=4
      local.set 16
      local.get 4
      i32.load offset=32
      local.set 8
      local.get 4
      i32.load offset=36
      local.set 7
      local.get 4
      i32.load offset=40
      local.set 9
      local.get 4
      i64.load offset=44 align=4
      local.set 17
      local.get 4
      i32.load offset=52
      local.set 10
      local.get 4
      i32.load offset=56
      local.set 11
      local.get 4
      i32.load offset=60
      local.set 12
      local.get 4
      i32.load offset=64
      local.set 13
      local.get 4
      i32.load offset=68
      local.set 14
      local.get 4
      i32.load offset=72
      local.set 15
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
        global.get 0
        i32.const 96
        i32.sub
        local.tee 10
        global.set 0
        local.get 3
        i32.const 0
        local.get 3
        i32.const 0
        i32.gt_s
        local.tee 5
        select
        local.set 13
      end
      loop  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 11
            local.get 13
            i32.eq
            if  ;; label = @5
              i32.const 0
              local.set 14
              br 2 (;@3;)
            end
            i32.const -1
            local.set 14
            local.get 11
            i32.const 4
            i32.shl
            local.get 2
            i32.add
            local.tee 3
            i32.load
            local.set 5
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 5
            call $via_QTS_NewContext_697
            i32.const 0
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 8
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 8
            i32.eqz
            br_if 1 (;@3;)
            local.get 3
            i32.load8_u offset=4
            local.set 9
            local.get 3
            i32.load8_u offset=5
            local.set 5
            i64.const 12884901888
            local.set 16
          end
          block (result i32)  ;; label = @4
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
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  block  ;; label = @16
                                    local.get 5
                                    br_table 2 (;@14;) 3 (;@13;) 3 (;@13;) 8 (;@8;) 10 (;@6;) 4 (;@12;) 5 (;@11;) 11 (;@5;) 8 (;@8;) 0 (;@16;) 6 (;@10;) 7 (;@9;) 9 (;@7;)
                                  end
                                  local.get 3
                                  i32.load offset=8
                                  local.set 5
                                end
                                global.get 1
                                i32.eqz
                                local.get 6
                                i32.const 1
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 5
                                  call $via_QTS_NewContext_697
                                  i32.const 1
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                  local.set 5
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 3
                                  i32.load offset=12
                                  i32.const 1
                                  i32.add
                                  local.set 3
                                end
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      global.get 1
                                      i32.eqz
                                      if  ;; label = @18
                                        block  ;; label = @19
                                          local.get 3
                                          br_table 3 (;@16;) 0 (;@19;) 2 (;@17;) 12 (;@7;)
                                        end
                                        local.get 0
                                        i64.load offset=208
                                        local.set 16
                                      end
                                      global.get 1
                                      i32.eqz
                                      local.get 6
                                      i32.const 2
                                      i32.eq
                                      i32.or
                                      if  ;; label = @18
                                        local.get 0
                                        local.get 16
                                        local.get 5
                                        local.get 16
                                        i32.const 0
                                        call $fn_25
                                        i32.const 2
                                        global.get 1
                                        i32.const 1
                                        i32.eq
                                        br_if 17 (;@1;)
                                        drop
                                        local.set 16
                                      end
                                      global.get 1
                                      i32.eqz
                                      br_if 2 (;@15;)
                                    end
                                    global.get 1
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 0
                                      i32.load offset=56
                                      local.tee 3
                                      i64.load offset=16
                                      local.set 16
                                    end
                                    global.get 1
                                    i32.eqz
                                    local.get 6
                                    i32.const 3
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      local.get 0
                                      local.get 16
                                      local.get 5
                                      local.get 16
                                      i32.const 0
                                      call $fn_25
                                      i32.const 3
                                      global.get 1
                                      i32.const 1
                                      i32.eq
                                      br_if 16 (;@1;)
                                      drop
                                      local.set 16
                                    end
                                    global.get 1
                                    i32.eqz
                                    br_if 1 (;@15;)
                                  end
                                  global.get 1
                                  i32.eqz
                                  local.get 6
                                  i32.const 4
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    local.get 0
                                    local.get 1
                                    local.get 5
                                    local.get 1
                                    i32.const 0
                                    call $fn_25
                                    i32.const 4
                                    global.get 1
                                    i32.const 1
                                    i32.eq
                                    br_if 15 (;@1;)
                                    drop
                                    local.set 16
                                  end
                                end
                                global.get 1
                                i32.eqz
                                local.get 6
                                i32.const 5
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 5
                                  call $fn_26
                                  i32.const 5
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  i32.const -1
                                  local.tee 5
                                  local.get 16
                                  i64.const -4294967296
                                  i64.and
                                  local.tee 17
                                  i64.const 25769803776
                                  i64.eq
                                  br_if 11 (;@4;)
                                  drop
                                  local.get 8
                                  i32.const 225
                                  i32.eq
                                  local.tee 3
                                  if  ;; label = @16
                                    i32.const 1
                                    local.set 9
                                    br 11 (;@5;)
                                  end
                                  local.get 8
                                  i32.const 234
                                  i32.ne
                                  local.tee 3
                                  br_if 10 (;@5;)
                                  i32.const 0
                                  local.set 9
                                  br 10 (;@5;)
                                end
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                block  ;; label = @15
                                  local.get 8
                                  i32.const 225
                                  i32.eq
                                  local.tee 5
                                  if  ;; label = @16
                                    i32.const 1
                                    local.set 9
                                    br 1 (;@15;)
                                  end
                                  local.get 8
                                  i32.const 234
                                  i32.ne
                                  local.tee 5
                                  br_if 0 (;@15;)
                                  i32.const 0
                                  local.set 9
                                end
                              end
                              global.get 1
                              i32.eqz
                              local.get 6
                              i32.const 6
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 0
                                local.get 1
                                local.get 8
                                i32.const 2
                                local.get 3
                                local.get 9
                                call $fn_419
                                i32.const 6
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                                local.set 3
                              end
                              local.get 3
                              i32.const 31
                              i32.shr_s
                              global.get 1
                              i32.eqz
                              br_if 9 (;@4;)
                              drop
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              i64.const 12884901888
                              local.set 17
                              local.get 3
                              i32.load offset=8
                              local.set 5
                            end
                            local.get 5
                            global.get 1
                            i32.const 2
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 10
                                local.get 3
                                i32.load
                                i32.store offset=16
                                local.get 10
                                i32.const 32
                                i32.add
                                local.set 5
                                local.get 10
                                i32.const 16
                                i32.add
                                local.set 7
                              end
                              global.get 1
                              i32.eqz
                              local.get 6
                              i32.const 7
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 5
                                i32.const 64
                                i32.const 8529
                                local.get 7
                                call $fn_103
                                i32.const 7
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                                local.set 7
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 3
                                i32.load offset=8
                                local.set 15
                                i32.const 10
                                i32.const 8
                                local.get 3
                                i32.load8_u offset=5
                                i32.const 2
                                i32.eq
                                select
                                local.set 12
                                local.get 3
                                i32.load16_s offset=6
                                local.set 7
                              end
                              global.get 1
                              i32.eqz
                              local.get 6
                              i32.const 8
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 0
                                local.get 15
                                local.get 5
                                i32.const 0
                                local.get 12
                                local.get 7
                                call $via_QTS_NewContext_403
                                i32.const 8
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                                local.set 16
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                i32.const -1
                                local.tee 5
                                local.get 16
                                i64.const 25769803776
                                i64.eq
                                local.tee 7
                                br_if 10 (;@4;)
                                drop
                              end
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 3
                              i32.load offset=12
                              i32.eqz
                              local.set 5
                            end
                            block  ;; label = @13
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 5
                                br_if 1 (;@13;)
                                local.get 10
                                local.get 3
                                i32.load
                                i32.store
                                local.get 10
                                i32.const 32
                                i32.add
                                local.set 5
                              end
                              global.get 1
                              i32.eqz
                              local.get 6
                              i32.const 9
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 5
                                i32.const 64
                                i32.const 8522
                                local.get 10
                                call $fn_103
                                i32.const 9
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                                local.set 7
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 3
                                i32.load offset=12
                                local.set 12
                                i32.const 11
                                i32.const 9
                                local.get 3
                                i32.load8_u offset=5
                                i32.const 2
                                i32.eq
                                select
                                local.set 7
                                local.get 3
                                i32.load16_s offset=6
                                local.set 3
                              end
                              global.get 1
                              i32.eqz
                              local.get 6
                              i32.const 10
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 0
                                local.get 12
                                local.get 5
                                i32.const 1
                                local.get 7
                                local.get 3
                                call $via_QTS_NewContext_403
                                i32.const 10
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                                local.set 17
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 17
                                i64.const 25769803776
                                i64.ne
                                local.tee 3
                                br_if 1 (;@13;)
                              end
                              global.get 1
                              i32.eqz
                              local.get 6
                              i32.const 11
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 0
                                local.get 16
                                call $fn_20
                                i32.const 11
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                              end
                              i32.const -1
                              global.get 1
                              i32.eqz
                              br_if 9 (;@4;)
                              drop
                            end
                            local.get 3
                            local.get 9
                            i32.const 7424
                            i32.or
                            global.get 1
                            select
                            local.set 3
                            global.get 1
                            i32.eqz
                            local.get 6
                            i32.const 12
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              local.get 1
                              local.get 8
                              i64.const 12884901888
                              local.get 16
                              local.get 17
                              local.get 3
                              call $fn_121
                              i32.const 12
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                              local.set 3
                            end
                            global.get 1
                            i32.eqz
                            local.get 6
                            i32.const 13
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              local.get 16
                              call $fn_20
                              i32.const 13
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                            end
                            global.get 1
                            i32.eqz
                            local.get 6
                            i32.const 14
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              local.get 17
                              call $fn_20
                              i32.const 14
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                            end
                            local.get 3
                            i32.const 31
                            i32.shr_s
                            global.get 1
                            i32.eqz
                            br_if 8 (;@4;)
                            drop
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 3
                            i64.load offset=8
                            local.tee 16
                            i64.const 2147483648
                            i64.add
                            local.tee 17
                            i64.const 4294967295
                            i64.le_u
                            local.tee 3
                            if  ;; label = @13
                              local.get 16
                              i64.const 4294967295
                              i64.and
                              local.set 16
                              br 8 (;@5;)
                            end
                            i64.const -42949672960
                            local.get 16
                            f64.convert_i64_s
                            i64.reinterpret_f64
                            local.tee 16
                            i64.const 9221120279990763520
                            i64.sub
                            local.tee 17
                            local.get 16
                            i64.const 9223372036854775807
                            i64.and
                            i64.const 9218868437227405312
                            i64.gt_u
                            local.tee 3
                            select
                            local.set 16
                            br 7 (;@5;)
                          end
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          i64.const -42949672960
                          local.get 3
                          i64.load offset=8
                          local.tee 16
                          i64.const 9221120279990763520
                          i64.sub
                          local.tee 17
                          local.get 16
                          i64.const 9223372036854775807
                          i64.and
                          i64.const 9218868437227405312
                          i64.gt_u
                          local.tee 3
                          select
                          local.set 16
                          br 6 (;@5;)
                        end
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 3
                        i32.load offset=8
                        local.set 3
                      end
                      global.get 1
                      i32.eqz
                      local.get 6
                      i32.const 15
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 3
                        call $fn_88
                        i32.const 15
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 16
                      end
                      global.get 1
                      i32.eqz
                      br_if 4 (;@5;)
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 3
                      i32.load offset=8
                      i32.const 0
                      i32.ne
                      local.tee 3
                      i64.extend_i32_u
                      i64.const 4294967296
                      i64.or
                      local.set 16
                      br 4 (;@5;)
                    end
                  end
                  global.get 1
                  i32.eqz
                  local.get 6
                  i32.const 16
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    local.get 8
                    i32.const 2
                    local.get 3
                    local.get 9
                    call $fn_419
                    i32.const 16
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 3
                  end
                  local.get 3
                  i32.const 31
                  i32.shr_s
                  global.get 1
                  i32.eqz
                  br_if 3 (;@4;)
                  drop
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  call $fn_47
                  unreachable
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 3
                i64.load32_u offset=8
                local.set 16
              end
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 17
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              local.get 8
              local.get 16
              local.get 9
              call $fn_31
              i32.const 17
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 3
            end
            local.get 5
            local.get 3
            i32.const 31
            i32.shr_s
            global.get 1
            select
          end
          local.set 5
          global.get 1
          i32.eqz
          local.get 6
          i32.const 18
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 8
            call $fn_26
            i32.const 18
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 11
            i32.const 1
            i32.add
            local.set 11
            local.get 5
            i32.eqz
            local.tee 3
            br_if 2 (;@2;)
          end
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 10
        i32.const 96
        i32.add
        global.set 0
        local.get 14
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
    local.get 4
    local.get 16
    i64.store offset=24 align=4
    local.get 4
    local.get 8
    i32.store offset=32
    local.get 4
    local.get 7
    i32.store offset=36
    local.get 4
    local.get 9
    i32.store offset=40
    local.get 4
    local.get 17
    i64.store offset=44 align=4
    local.get 4
    local.get 10
    i32.store offset=52
    local.get 4
    local.get 11
    i32.store offset=56
    local.get 4
    local.get 12
    i32.store offset=60
    local.get 4
    local.get 13
    i32.store offset=64
    local.get 4
    local.get 14
    i32.store offset=68
    local.get 4
    local.get 15
    i32.store offset=72
    global.get 2
    global.get 2
    i32.load
    i32.const 76
    i32.add
    i32.store
    i32.const 0)
  ;; Function 195
  (func $fn_195 (type 13) (param i32 i32) (result i64)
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
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i32.load offset=8
      local.set 3
      local.get 2
      i64.load offset=12 align=4
      local.set 5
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
        local.set 4
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.load offset=4
        i32.const 1
        i32.eq
        local.set 3
      end
      local.get 3
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          i64.load32_u offset=8
          local.set 5
          local.get 0
          i32.load offset=16
          local.tee 0
          i32.const 16
          i32.add
          local.set 3
          local.get 0
          i32.load offset=4
          local.set 0
        end
        global.get 1
        i32.eqz
        local.get 4
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 3
          local.get 1
          local.get 0
          call_indirect (type 0)
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 5
          i64.const 30064771072
          i64.or
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i64.extend_i32_u
        i64.const -38654705664
        i64.or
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
    local.get 5
    i64.store offset=12 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store
    i64.const 0)
  ;; Function 196
  (func $fn_196 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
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
      local.set 7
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
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        local.tee 5
        i32.const 16
        i32.add
        local.set 7
        local.get 5
        i32.load offset=8
        local.set 5
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 7
        local.get 1
        local.get 2
        local.get 5
        call_indirect (type 1)
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 1
      end
      global.get 1
      i32.const 2
      i32.eq
      local.get 5
      local.get 2
      i32.eqz
      local.get 1
      i32.or
      i32.eqz
      global.get 1
      select
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        local.get 6
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          call $fn_202
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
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
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        i32.load offset=12
        local.set 0
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 1
        local.get 0
        call_indirect (type 4)
        i32.const 2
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
        local.get 2
        i32.sub
        local.tee 2
        local.get 0
        i32.le_u
        local.set 0
        local.get 3
        local.get 2
        i32.const 0
        local.get 0
        select
        i32.store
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
    local.get 7
    i32.store offset=20
    global.get 2
    global.get 2
    i32.load
    i32.const 24
    i32.add
    i32.store
    i32.const 0)
  ;; Function 197
  (func $fn_197 (type 38) (param i32 i64 i32 i64 i32) (result i32)
    (local i32 i32 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 32
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 5
      i32.load
      local.set 0
      local.get 5
      i64.load offset=12 align=4
      local.set 3
      local.get 5
      i32.load offset=20
      local.set 4
      local.get 5
      i64.load offset=24 align=4
      local.set 7
      local.get 5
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
        local.get 1
        local.set 7
        local.get 2
        i32.const 0
        i32.ge_s
        if (result i64)  ;; label = @3
          local.get 2
          i64.extend_i32_u
        else
          local.get 2
          f64.convert_i32_u
          i64.reinterpret_f64
          local.tee 1
          i64.const 9218868437227405312
          i64.gt_u
          local.set 2
          i64.const -42949672960
          local.get 1
          i64.const 9221120279990763520
          i64.sub
          local.get 2
          select
        end
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 7
        local.get 1
        local.get 3
        local.get 4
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
    i64.store offset=12 align=4
    local.get 2
    local.get 4
    i32.store offset=20
    local.get 2
    local.get 7
    i64.store offset=24 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 32
    i32.add
    i32.store
    i32.const 0)
  ;; Function 198
  (func $fn_198 (type 17) (param i32 i64 i32) (result i64)
    (local i64 i64 i64 i64 i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 44
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 7
      i32.load
      local.set 0
      local.get 7
      i32.load offset=12
      local.set 2
      local.get 7
      i64.load offset=16 align=4
      local.set 3
      local.get 7
      i64.load offset=24 align=4
      local.set 4
      local.get 7
      i64.load offset=32 align=4
      local.set 6
      local.get 7
      i32.load offset=40
      local.set 9
      local.get 7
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
        local.set 8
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
            local.get 8
            i32.eqz
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              i32.const 237
              local.get 1
              i32.const 0
              call $fn_25
              i32.const 0
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 3
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 3
              i64.const -4294967296
              i64.and
              local.tee 4
              i64.const 8589934592
              i64.ne
              local.tee 2
              if  ;; label = @6
                local.get 4
                i64.const 25769803776
                i64.eq
                br_if 4 (;@2;)
                local.get 4
                i64.const 12884901888
                i64.ne
                local.tee 2
                br_if 3 (;@3;)
              end
            end
            global.get 1
            i32.eqz
            local.get 8
            i32.const 1
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              i32.const 226
              local.get 1
              i32.const 0
              call $fn_25
              i32.const 1
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 3
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 3
              i64.const -4294967296
              i64.and
              local.tee 4
              i64.const 25769803776
              i64.eq
              local.tee 2
              br_if 3 (;@2;)
            end
            global.get 1
            i32.eqz
            local.get 8
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              local.get 3
              call $fn_245
              i32.const 2
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 4
            end
            global.get 1
            i32.eqz
            local.get 8
            i32.const 3
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 3
              call $fn_20
              i32.const 3
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 4
              i64.const -4294967296
              i64.and
              local.tee 1
              i64.const 25769803776
              i64.eq
              local.tee 2
              if  ;; label = @6
                local.get 4
                return
              end
              i64.const 25769803776
              local.set 3
            end
            global.get 1
            i32.eqz
            local.get 8
            i32.const 4
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 4
              i32.const 110
              local.get 4
              i32.const 0
              call $fn_25
              i32.const 4
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 6
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 6
              i64.const -4294967296
              i64.and
              local.tee 1
              i64.const 25769803776
              i64.eq
              local.set 2
            end
            block  ;; label = @5
              global.get 1
              i32.const 1
              local.get 2
              select
              i32.eqz
              br_if 0 (;@5;)
              global.get 1
              i32.eqz
              local.get 8
              i32.const 5
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                i32.const 57
                call $fn_137
                i32.const 5
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 1
              end
              local.get 2
              local.get 1
              i64.const 25769803776
              i64.eq
              global.get 1
              select
              local.tee 2
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                local.get 8
                i32.const 6
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 6
                  call $fn_20
                  i32.const 6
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
              local.get 8
              i32.const 7
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                i32.const 16
                call $fn_64
                i32.const 7
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 2
              end
              global.get 1
              i32.const 2
              i32.eq
              local.get 9
              local.get 2
              i32.eqz
              global.get 1
              select
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                local.get 8
                i32.const 8
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  call $fn_20
                  i32.const 8
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                local.get 8
                i32.const 9
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 6
                  call $fn_20
                  i32.const 9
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
                local.get 4
                i64.const -38654705664
                i64.ge_u
                if  ;; label = @7
                  local.get 4
                  i32.wrap_i64
                  local.tee 9
                  i32.load
                  i32.const 1
                  i32.add
                  local.set 7
                  local.get 9
                  local.get 7
                  i32.store
                end
                local.get 2
                local.get 6
                i64.store offset=8
                local.get 2
                local.get 4
                i64.store
                local.get 1
                i64.const -4294967296
                i64.ge_u
                if  ;; label = @7
                  local.get 1
                  i32.wrap_i64
                  local.get 2
                  i32.store offset=32
                end
                local.get 1
                local.set 3
              end
            end
            global.get 1
            i32.eqz
            local.get 8
            i32.const 10
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 4
              call $fn_20
              i32.const 10
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 3
              return
            end
          end
          global.get 1
          i32.eqz
          local.get 8
          i32.const 11
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.const 226
            local.get 1
            i32.const 0
            call $fn_25
            i32.const 11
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
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            local.tee 2
            br_if 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 3
          call $fn_49
          i32.eqz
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
          local.get 8
          i32.const 12
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 3
            call $fn_20
            i32.const 12
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          local.get 8
          i32.const 13
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 15695
            i32.const 0
            call $fn_23
            i32.const 13
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i64.const 25769803776
            return
          end
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 14
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 3
          call $fn_245
          i32.const 14
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 15
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 3
          call $fn_20
          i32.const 15
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 3
        local.get 1
        global.get 1
        select
        local.set 3
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 3
        return
      end
      unreachable
    end
    local.set 7
    global.get 2
    i32.load
    local.get 7
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 7
    local.get 0
    i32.store
    local.get 7
    local.get 1
    i64.store offset=4 align=4
    local.get 7
    local.get 2
    i32.store offset=12
    local.get 7
    local.get 3
    i64.store offset=16 align=4
    local.get 7
    local.get 4
    i64.store offset=24 align=4
    local.get 7
    local.get 6
    i64.store offset=32 align=4
    local.get 7
    local.get 9
    i32.store offset=40
    global.get 2
    global.get 2
    i32.load
    i32.const 44
    i32.add
    i32.store
    i64.const 0)
  ;; Function 199
  (func $fn_199 (type 65) (param i32 i32 i64 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 48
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
      local.set 8
      local.get 4
      i32.load offset=32
      local.set 9
      local.get 4
      i32.load offset=36
      local.set 10
      local.get 4
      i32.load offset=40
      local.set 11
      local.get 4
      i32.load offset=44
      local.set 12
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
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 32
        i32.sub
        local.tee 8
        global.set 0
        local.get 2
        i64.const -4294967296
        i64.and
        i64.const -30064771072
        i64.ne
        local.set 5
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 5
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            local.get 7
            i32.eqz
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 2
              call $fn_65
              i32.const 0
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
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.eq
              local.tee 5
              br_if 2 (;@3;)
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 1
            call $fn_66
            local.tee 10
            local.get 3
            call $fn_66
            local.tee 11
            i32.add
            local.get 2
            i32.wrap_i64
            local.tee 9
            i32.load offset=4
            local.tee 6
            i32.const 2147483647
            i32.and
            i32.add
            local.set 12
            local.get 8
            i32.const 8
            i32.add
            local.set 5
            local.get 6
            i32.const 31
            i32.shr_u
            local.set 6
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 5
            local.get 12
            local.get 6
            call $fn_284
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 6
          end
          global.get 1
          i32.const 1
          local.get 6
          select
          i32.eqz
          br_if 0 (;@3;)
          global.get 1
          i32.eqz
          local.get 7
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 5
            local.get 1
            local.get 10
            call $fn_278
            i32.const 2
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 1
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 9
            i32.load offset=4
            i32.const 2147483647
            i32.and
            local.set 1
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 5
            local.get 9
            i32.const 0
            local.get 1
            call $fn_77
            drop
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 4
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 5
            local.get 3
            local.get 11
            call $fn_278
            drop
            i32.const 4
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 5
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 2
            call $fn_20
            i32.const 5
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 6
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 5
            call $fn_61
            i32.const 6
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 2
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 7
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 2
          call $fn_20
          i32.const 7
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 2
        i64.const 25769803776
        global.get 1
        select
        local.set 2
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 8
        i32.const 32
        i32.add
        global.set 0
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
    local.get 8
    i32.store offset=28
    local.get 4
    local.get 9
    i32.store offset=32
    local.get 4
    local.get 10
    i32.store offset=36
    local.get 4
    local.get 11
    i32.store offset=40
    local.get 4
    local.get 12
    i32.store offset=44
    global.get 2
    global.get 2
    i32.load
    i32.const 48
    i32.add
    i32.store
    i64.const 0)

  ;; Function 1209
  ;; Initial table slot: 277
  (func $fn_1209 (type 2) (param i32 i64 i32 i32) (result i64)
    local.get 0
    local.get 3
    i64.load
    call $fn_38
    local.tee 1
    i64.const -4294967296
    i64.and
    i64.const 25769803776
    i64.ne
    if (result i64)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.get 3
          i64.load offset=8
          call $fn_49
          local.tee 2
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 1
            call $fn_19
            br 1 (;@3;)
          end
          local.get 0
          i32.const 0
          local.get 1
          i32.wrap_i64
          local.get 2
          call $fn_74
          local.set 3
          local.get 0
          local.get 2
          call $fn_25
          local.get 0
          local.get 1
          call $fn_19
          local.get 3
          i32.const 0
          i32.ge_s
          br_if 1 (;@2;)
        end
        i64.const 25769803776
        return
      end
      local.get 3
      i32.const 0
      i32.ne
      i64.extend_i32_u
      i64.const 4294967296
      i64.or
    else
      local.get 1
    end)
  ;; Function 1210
  ;; Initial table slot: 276
  (func $fn_1210 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64 i64 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 3
    i64.load
    local.set 1
    i64.const 25769803776
    local.set 6
    local.get 0
    call $fn_103
    local.tee 7
    i64.const 25769803776
    i64.ne
    if  ;; label = @1
      i64.const 12884901888
      local.set 4
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.get 1
          i32.const 0
          call $fn_197
          local.tee 1
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 0
            local.get 1
            i32.const 110
            local.get 1
            i32.const 0
            call $fn_24
            local.tee 4
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 0
              local.get 1
              local.get 4
              local.get 2
              i32.const 12
              i32.add
              call $fn_57
              local.tee 5
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.eq
              br_if 1 (;@4;)
              local.get 2
              i32.load offset=12
              if  ;; label = @6
                local.get 7
                local.set 6
                br 4 (;@2;)
              end
              block  ;; label = @6
                block  ;; label = @7
                  local.get 5
                  i64.const -4294967297
                  i64.le_u
                  if  ;; label = @8
                    local.get 0
                    call $fn_37
                    br 1 (;@7;)
                  end
                  local.get 0
                  local.get 5
                  i64.const 0
                  call $fn_80
                  local.tee 8
                  i64.const -4294967296
                  i64.and
                  i64.const 25769803776
                  i64.eq
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 5
                  i64.const 1
                  call $fn_80
                  local.tee 9
                  i64.const -4294967296
                  i64.and
                  i64.const 25769803776
                  i64.eq
                  if  ;; label = @8
                    local.get 0
                    local.get 8
                    call $fn_19
                    br 1 (;@7;)
                  end
                  local.get 0
                  local.get 7
                  local.get 8
                  local.get 9
                  i32.const 16391
                  call $fn_160
                  i32.const 0
                  i32.ge_s
                  br_if 1 (;@6;)
                end
                local.get 0
                local.get 5
                call $fn_19
                br 2 (;@4;)
              end
              local.get 0
              local.get 5
              call $fn_19
              br 0 (;@5;)
            end
            unreachable
          end
          local.get 1
          i64.const -4294967296
          i64.lt_u
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          i32.const 1
          call $fn_68
          drop
        end
        local.get 0
        local.get 4
        call $fn_19
        local.get 1
        local.set 4
        local.get 7
        local.set 1
      end
      local.get 0
      local.get 4
      call $fn_19
      local.get 0
      local.get 1
      call $fn_19
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 6)
  ;; Function 1211
  ;; Initial table slot: 275
  (func $fn_1211 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    i64.const 4294967297
    local.set 1
    block  ;; label = @1
      local.get 3
      i64.load
      local.tee 10
      i64.const -4294967296
      i64.lt_u
      br_if 0 (;@1;)
      i64.const 25769803776
      local.set 1
      local.get 0
      local.get 2
      i32.const 44
      i32.add
      local.get 2
      i32.const 40
      i32.add
      local.get 10
      i32.wrap_i64
      local.tee 8
      i32.const 3
      call $fn_119
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=44
      local.set 6
      local.get 2
      i32.load offset=40
      local.set 7
      i32.const 0
      local.set 3
      block (result i64)  ;; label = @2
        block  ;; label = @3
          loop  ;; label = @4
            local.get 3
            local.get 7
            i32.ne
            if  ;; label = @5
              local.get 0
              local.get 2
              i32.const 8
              i32.add
              local.tee 9
              local.get 8
              local.get 6
              local.get 3
              i32.const 3
              i32.shl
              i32.add
              i32.load offset=4
              call $fn_74
              local.tee 5
              i32.const 0
              i32.lt_s
              br_if 2 (;@3;)
              block  ;; label = @6
                local.get 5
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                local.get 9
                call $fn_78
                local.get 2
                i32.load offset=8
                local.tee 5
                i32.const 1
                i32.and
                i32.eqz
                local.get 4
                i32.eqz
                local.get 5
                i32.const 2
                i32.and
                i32.eqz
                i32.or
                i32.and
                br_if 0 (;@6;)
                i64.const 4294967296
                br 4 (;@2;)
              end
              local.get 3
              i32.const 1
              i32.add
              local.set 3
              br 1 (;@4;)
            end
          end
          local.get 0
          local.get 10
          call $fn_156
          local.tee 3
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 3
          i32.const 1
          i32.ne
          i64.extend_i32_u
          i64.const 4294967296
          i64.or
          br 1 (;@2;)
        end
        i64.const 25769803776
      end
      local.set 1
      local.get 0
      local.get 6
      local.get 7
      call $fn_88
    end
    local.get 2
    i32.const 48
    i32.add
    global.set 0
    local.get 1)
  ;; Function 1212
  ;; Initial table slot: 273
  (func $fn_1212 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i32)
    i64.const 12884901888
    local.set 1
    block  ;; label = @1
      local.get 0
      local.get 3
      i64.load
      call $fn_38
      local.tee 4
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      i32.const 1
      local.get 2
      local.get 2
      i32.const 1
      i32.le_s
      select
      local.set 5
      i32.const 1
      local.set 2
      loop  ;; label = @2
        local.get 2
        local.get 5
        i32.eq
        if  ;; label = @3
          local.get 4
          return
        end
        local.get 3
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        i64.load
        local.tee 1
        i64.const 4294967296
        i64.or
        i64.const -4294967296
        i64.and
        i64.const 12884901888
        i64.ne
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_38
          local.tee 1
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 2 (;@1;)
          local.get 0
          local.get 4
          local.get 1
          i64.const 12884901888
          i32.const 1
          call $fn_739
          br_if 2 (;@1;)
          local.get 0
          local.get 1
          call $fn_19
        end
        local.get 2
        i32.const 1
        i32.add
        local.set 2
        br 0 (;@2;)
      end
      unreachable
    end
    local.get 0
    local.get 4
    call $fn_19
    local.get 0
    local.get 1
    call $fn_19
    i64.const 25769803776)
  ;; Function 1213
  ;; Initial table slot: 272
  (func $fn_1213 (type 2) (param i32 i64 i32 i32) (result i64)
    local.get 0
    local.get 3
    i64.load
    local.get 3
    i64.load offset=8
    call $fn_69
    i64.extend_i32_u
    i64.const 4294967296
    i64.or)
  ;; Function 1214
  ;; Initial table slot: 271
  (func $fn_1214 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    i64.const 25769803776
    local.set 4
    local.get 0
    local.get 3
    i64.load
    call $fn_38
    local.tee 5
    i64.const -4294967296
    i64.and
    i64.const 25769803776
    i64.ne
    if  ;; label = @1
      block (result i64)  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.get 2
          i32.const 28
          i32.add
          local.get 2
          i32.const 24
          i32.add
          local.get 5
          i32.wrap_i64
          i32.const 3
          call $fn_119
          if  ;; label = @4
            i64.const 12884901888
            local.set 1
            local.get 2
            i32.load offset=24
            local.set 7
            local.get 2
            i32.load offset=28
            local.set 8
            br 1 (;@3;)
          end
          local.get 0
          call $fn_103
          local.set 1
          local.get 2
          i32.load offset=24
          local.set 7
          local.get 2
          i32.load offset=28
          local.set 8
          local.get 1
          i64.const 25769803776
          i64.eq
          if  ;; label = @4
            i64.const 25769803776
            local.set 1
            br 1 (;@3;)
          end
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 3
            local.get 7
            i32.ne
            if  ;; label = @5
              local.get 0
              local.get 8
              local.get 3
              i32.const 3
              i32.shl
              i32.add
              local.tee 9
              i32.load offset=4
              call $fn_87
              local.tee 4
              i64.const 25769803776
              i64.eq
              br_if 2 (;@3;)
              local.get 2
              local.get 4
              i64.store offset=8
              local.get 2
              local.get 5
              i64.store
              local.get 0
              local.get 5
              local.get 0
              local.get 2
              i32.const 0
              call $fn_840
              local.set 6
              local.get 0
              local.get 4
              call $fn_19
              local.get 6
              i64.const -4294967296
              i64.and
              local.tee 4
              i64.const 12884901888
              i64.ne
              if  ;; label = @6
                local.get 4
                i64.const 25769803776
                i64.eq
                br_if 3 (;@3;)
                local.get 0
                local.get 1
                local.get 9
                i32.load offset=4
                local.get 6
                i32.const 16391
                call $fn_30
                i32.const 0
                i32.lt_s
                br_if 3 (;@3;)
              end
              local.get 3
              i32.const 1
              i32.add
              local.set 3
              br 1 (;@4;)
            end
          end
          local.get 0
          local.get 8
          local.get 7
          call $fn_88
          local.get 1
          br 1 (;@2;)
        end
        local.get 0
        local.get 8
        local.get 7
        call $fn_88
        local.get 0
        local.get 5
        call $fn_19
        local.get 1
        local.set 5
        i64.const 25769803776
      end
      local.set 4
      local.get 0
      local.get 5
      call $fn_19
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0
    local.get 4)
  ;; Function 1215
  ;; Initial table slot: 267
  (func $fn_1215 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    local.get 0
    local.get 3
    i64.load
    i32.const 17
    local.get 4
    call $via_QTS_Dump_311)
  ;; Function 1216
  ;; Initial table slot: 266
  (func $fn_1216 (type 2) (param i32 i64 i32 i32) (result i64)
    local.get 0
    local.get 3
    i64.load
    i32.const 2
    i32.const 0
    call $via_QTS_Dump_311)
  ;; Function 1217
  ;; Initial table slot: 265
  (func $fn_1217 (type 2) (param i32 i64 i32 i32) (result i64)
    local.get 0
    local.get 3
    i64.load
    i32.const 1
    i32.const 0
    call $via_QTS_Dump_311)
  ;; Function 1218
  ;; Initial table slot: 264
  (func $fn_1218 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64)
    i64.const 25769803776
    local.set 4
    local.get 0
    local.get 3
    i64.load
    local.tee 1
    local.get 3
    i64.load offset=8
    call $fn_824
    if (result i64)  ;; label = @1
      i64.const 25769803776
    else
      local.get 1
      i64.const -38654705664
      i64.ge_u
      if  ;; label = @2
        local.get 1
        i32.wrap_i64
        local.tee 0
        local.get 0
        i32.load
        i32.const 1
        i32.add
        i32.store
      end
      local.get 1
    end)
  ;; Function 1219
  ;; Initial table slot: 262
  (func $fn_1219 (type 2) (param i32 i64 i32 i32) (result i64)
    local.get 0
    local.get 3
    i64.load
    local.tee 1
    local.get 3
    i64.load offset=8
    i32.const 1
    call $fn_280
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      i64.const 25769803776
      return
    end
    local.get 1
    i64.const -38654705664
    i64.ge_u
    if  ;; label = @1
      local.get 1
      i32.wrap_i64
      local.tee 0
      local.get 0
      i32.load
      i32.const 1
      i32.add
      i32.store
    end
    local.get 1)
  ;; Function 1220
  ;; Initial table slot: 260
  (func $fn_1220 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64)
    local.get 3
    i64.load
    local.tee 1
    i64.const -4294967297
    i64.gt_u
    local.get 1
    i64.const -4294967296
    i64.and
    i64.const 8589934592
    i64.eq
    i32.or
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.const 14745
      i32.const 0
      call $fn_22
      i64.const 25769803776
      return
    end
    block  ;; label = @1
      local.get 0
      local.get 1
      call $fn_144
      local.tee 1
      i64.const 25769803776
      i64.ne
      if  ;; label = @2
        local.get 3
        i64.load offset=8
        local.tee 4
        i64.const -4294967296
        i64.and
        i64.const 12884901888
        i64.eq
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        local.get 4
        call $fn_824
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        call $fn_19
      end
      i64.const 25769803776
      return
    end
    local.get 1)
  ;; Function 1221
  ;; Initial table slot: 287
  (func $fn_1221 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i64 i64 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    i64.const 25769803776
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.get 1
        call $fn_38
        local.tee 1
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        br_if 0 (;@2;)
        local.get 0
        local.get 3
        i64.load
        call $fn_49
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 0
          local.get 2
          local.get 1
          i32.wrap_i64
          local.get 3
          call $fn_74
          local.tee 7
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 7
          if  ;; label = @4
            i64.const 12884901888
            local.set 5
            block  ;; label = @5
              local.get 2
              i32.load8_u
              i32.const 16
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.const 24
              i32.const 16
              local.get 4
              select
              i32.add
              i64.load
              local.tee 5
              i64.const -38654705664
              i64.lt_u
              br_if 0 (;@5;)
              local.get 5
              i32.wrap_i64
              local.tee 4
              local.get 4
              i32.load
              i32.const 1
              i32.add
              i32.store
            end
            local.get 0
            local.get 2
            call $fn_78
            br 3 (;@1;)
          end
          local.get 0
          local.get 1
          call $fn_334
          local.tee 1
          i64.const -4294967296
          i64.and
          local.tee 6
          i64.const 8589934592
          i64.eq
          if  ;; label = @4
            i64.const 12884901888
            local.set 5
            br 3 (;@1;)
          end
          local.get 6
          i64.const 25769803776
          i64.eq
          br_if 2 (;@1;)
          local.get 0
          call $fn_127
          i32.eqz
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      i32.const 0
      local.set 3
    end
    local.get 0
    local.get 3
    call $fn_25
    local.get 0
    local.get 1
    call $fn_19
    local.get 2
    i32.const 32
    i32.add
    global.set 0
    local.get 5)
  ;; Function 1222
  ;; Initial table slot: 286
  (func $fn_1222 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i64 i64 i64)
    local.get 3
    i64.load offset=8
    local.set 5
    local.get 3
    i64.load
    local.set 6
    i64.const 25769803776
    local.set 7
    block  ;; label = @1
      local.get 0
      local.get 1
      call $fn_38
      local.tee 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.ne
      if (result i64)  ;; label = @2
        local.get 0
        local.get 5
        call $fn_79
        br_if 1 (;@1;)
        local.get 0
        local.get 6
        call $fn_49
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        local.get 2
        i64.const 12884901888
        i64.const 12884901888
        local.get 5
        local.get 4
        select
        local.get 5
        i64.const 12884901888
        local.get 4
        select
        i32.const 21765
        i32.const 19717
        local.get 4
        select
        call $fn_120
        local.set 3
        local.get 0
        local.get 1
        call $fn_19
        local.get 0
        local.get 2
        call $fn_25
        i64.const 25769803776
        i64.const 12884901888
        local.get 3
        i32.const 0
        i32.lt_s
        select
      else
        i64.const 25769803776
      end
      return
    end
    local.get 0
    local.get 1
    call $fn_19
    i64.const 25769803776)
  ;; Function 1223
  ;; Initial table slot: 285
  (func $fn_1223 (type 21) (param i32 i64 i64) (result i64)
    (local i64)
    i64.const 12884901888
    local.set 3
    local.get 1
    i64.const 4294967296
    i64.or
    i64.const -4294967296
    i64.and
    i64.const 12884901888
    i64.eq
    if  ;; label = @1
      local.get 0
      call $fn_37
      i64.const 25769803776
      return
    end
    local.get 2
    i64.const -4294967296
    i64.and
    i64.const 8589934592
    i64.ne
    local.get 2
    i64.const -4294967297
    i64.le_u
    i32.and
    if (result i64)  ;; label = @1
      i64.const 12884901888
    else
      i64.const 25769803776
      i64.const 12884901888
      local.get 0
      local.get 1
      local.get 2
      i32.const 1
      call $fn_280
      i32.const 0
      i32.lt_s
      select
    end)
  ;; Function 1224
  ;; Initial table slot: 284
  (func $fn_1224 (type 7) (param i32 i64) (result i64)
    (local i64)
    local.get 0
    local.get 1
    call $fn_38
    local.tee 1
    i64.const -4294967296
    i64.and
    i64.const 25769803776
    i64.eq
    if  ;; label = @1
      local.get 1
      return
    end
    local.get 0
    local.get 1
    call $fn_220
    local.get 0
    local.get 1
    call $fn_19)
  ;; Function 1225
  ;; Initial table slot: 283
  (func $fn_1225 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 3
      i64.load
      call $fn_49
      local.tee 3
      i32.eqz
      if  ;; label = @2
        i64.const 12884901888
        local.set 1
        i64.const 25769803776
        local.set 4
        br 1 (;@1;)
      end
      i64.const 25769803776
      local.set 4
      local.get 0
      local.get 1
      call $fn_38
      local.tee 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      local.get 1
      i32.wrap_i64
      local.get 3
      call $fn_74
      local.tee 5
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 5
      i32.eqz
      if  ;; label = @2
        i64.const 4294967296
        local.set 4
        br 1 (;@1;)
      end
      local.get 2
      i64.load32_u
      local.get 0
      local.get 2
      call $fn_78
      i64.const 2
      i64.shr_u
      i64.const 1
      i64.and
      i64.const 4294967296
      i64.or
      local.set 4
    end
    local.get 0
    local.get 3
    call $fn_25
    local.get 0
    local.get 1
    call $fn_19
    local.get 2
    i32.const 32
    i32.add
    global.set 0
    local.get 4)
  ;; Function 1226
  ;; Initial table slot: 282
  (func $fn_1226 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64)
    block  ;; label = @1
      block (result i64)  ;; label = @2
        i64.const 4294967296
        local.get 3
        i64.load
        local.tee 4
        i64.const -4294967296
        i64.lt_u
        br_if 0 (;@2;)
        drop
        i64.const 25769803776
        local.get 0
        local.get 1
        call $fn_38
        local.tee 1
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        br_if 0 (;@2;)
        drop
        local.get 4
        i32.wrap_i64
        local.tee 2
        local.get 2
        i32.load
        i32.const 1
        i32.add
        i32.store
        local.get 1
        i32.wrap_i64
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 4
          call $fn_334
          local.tee 4
          i64.const -4294967296
          i64.and
          local.tee 5
          i64.const 25769803776
          i64.ne
          if  ;; label = @4
            local.get 2
            local.get 4
            i32.wrap_i64
            i32.eq
            local.get 5
            i64.const 8589934592
            i64.eq
            i32.or
            br_if 3 (;@1;)
            local.get 0
            call $fn_127
            i32.eqz
            br_if 1 (;@3;)
          end
        end
        local.get 0
        local.get 4
        call $fn_19
        local.get 0
        local.get 1
        call $fn_19
        i64.const 25769803776
      end
      return
    end
    local.get 0
    local.get 4
    call $fn_19
    local.get 0
    local.get 1
    call $fn_19
    local.get 5
    i64.const 8589934592
    i64.ne
    i64.extend_i32_u
    i64.const 4294967296
    i64.or)
  ;; Function 1227
  ;; Initial table slot: 281
  (func $fn_1227 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64)
    local.get 0
    local.get 3
    i64.load
    call $fn_49
    local.tee 2
    i32.eqz
    if  ;; label = @1
      i64.const 25769803776
      return
    end
    i64.const 25769803776
    local.set 4
    local.get 0
    local.get 1
    call $fn_38
    local.tee 1
    i64.const -4294967296
    i64.and
    i64.const 25769803776
    i64.eq
    if  ;; label = @1
      local.get 0
      local.get 2
      call $fn_25
      local.get 1
      return
    end
    local.get 0
    i32.const 0
    local.get 1
    i32.wrap_i64
    local.get 2
    call $fn_74
    local.set 3
    local.get 0
    local.get 2
    call $fn_25
    local.get 0
    local.get 1
    call $fn_19
    i64.const 25769803776
    local.get 3
    i32.const 0
    i32.ne
    i64.extend_i32_u
    i64.const 4294967296
    i64.or
    local.get 3
    i32.const 0
    i32.lt_s
    select)
  ;; Function 1228
  ;; Initial table slot: 280
  (func $fn_1228 (type 2) (param i32 i64 i32 i32) (result i64)
    local.get 0
    local.get 1
    call $fn_38)
  ;; Function 1229
  ;; Initial table slot: 279
  (func $fn_1229 (type 2) (param i32 i64 i32 i32) (result i64)
    local.get 0
    local.get 1
    i32.const 59
    i32.const 0
    i32.const 0
    call $via_QTS_Eval_288)
  ;; Function 1230
  ;; Initial table slot: 294
  (func $fn_1230 (type 17) (param i32 i64 i32) (result i64)
    (local i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    i64.const 12884901888
    local.set 4
    block  ;; label = @1
      local.get 1
      call $fn_434
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load8_u offset=18
      i32.const 4
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const -1
      local.get 0
      i32.const 12
      i32.add
      call $fn_768
      local.set 3
      local.get 0
      i32.load offset=12
      local.get 3
      local.get 2
      select
      i64.extend_i32_u
      local.set 4
    end
    local.get 0
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 1231
  ;; Initial table slot: 293
  (func $fn_1231 (type 7) (param i32 i64) (result i64)
    (local i64 i32)
    i64.const 12884901888
    local.set 2
    block  ;; label = @1
      local.get 1
      call $fn_434
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load8_u offset=18
      i32.const 4
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 3
      i32.load offset=68
      call $fn_51
      local.set 2
    end
    local.get 2)
  ;; Function 1232
  ;; Initial table slot: 292
  (func $fn_1232 (type 2) (param i32 i64 i32 i32) (result i64)
    i64.const 25769803776
    local.get 0
    local.get 3
    i64.load
    local.get 1
    call $fn_515
    local.tee 0
    i32.const 0
    i32.ne
    i64.extend_i32_u
    i64.const 4294967296
    i64.or
    local.get 0
    i32.const 0
    i32.lt_s
    select)
  ;; Function 1233
  ;; Initial table slot: 291
  (func $fn_1233 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i32)
    i64.const 25769803776
    local.set 4
    local.get 0
    local.get 1
    call $fn_79
    if (result i64)  ;; label = @1
      i64.const 25769803776
    else
      local.get 0
      local.get 1
      i32.wrap_i64
      local.tee 2
      i32.load16_u offset=6
      call $fn_255
      if (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load offset=32
          local.tee 2
          i32.load16_u offset=17 align=1
          local.tee 3
          i32.const 1024
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=84
          local.tee 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          local.get 5
          local.get 2
          i32.load offset=72
          call $fn_361
          return
        end
        local.get 3
        i32.const 2
        i32.shr_u
        i32.const 12
        i32.and
        i32.load offset=39192
      else
        i32.const 24068
      end
      local.get 0
      local.get 1
      i32.const 58
      local.get 1
      i32.const 0
      call $fn_24
      local.tee 1
      i64.const -4294967296
      i64.and
      i64.const 12884901888
      i64.eq
      if (result i64)  ;; label = @2
        local.get 0
        i32.const 47
        call $fn_51
      else
        local.get 1
      end
      i32.const 3232
      call $fn_198
    end)
  ;; Function 1234
  ;; Initial table slot: 290
  (func $fn_1234 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64 f64 f64 f64 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      local.get 1
      call $fn_79
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i64.load offset=64
      i32.const 14
      call $fn_105
      local.tee 5
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      local.get 5
      i32.wrap_i64
      local.tee 13
      local.get 1
      i64.const -4294967296
      i64.ge_u
      if (result i32)  ;; label = @2
        local.get 1
        i32.wrap_i64
        i32.load16_u offset=4
        i32.const 4096
        i32.and
      else
        i32.const 0
      end
      local.get 13
      i32.load16_u offset=4
      i32.const 61439
      i32.and
      i32.or
      i32.store16 offset=4
      block  ;; label = @2
        local.get 0
        i32.const 1
        local.get 2
        local.get 2
        i32.const 1
        i32.le_s
        select
        local.tee 14
        i32.const 1
        i32.sub
        local.tee 11
        i32.const 3
        i32.shl
        i32.const 24
        i32.add
        call $fn_39
        local.tee 10
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i64.const -38654705664
        i64.ge_u
        if  ;; label = @3
          local.get 1
          i32.wrap_i64
          local.tee 2
          local.get 2
          i32.load
          i32.const 1
          i32.add
          i32.store
        end
        local.get 10
        local.get 1
        i64.store
        local.get 3
        i64.load
        local.tee 4
        i64.const -38654705664
        i64.ge_u
        if  ;; label = @3
          local.get 4
          i32.wrap_i64
          local.tee 2
          local.get 2
          i32.load
          i32.const 1
          i32.add
          i32.store
        end
        local.get 10
        local.get 11
        i32.store offset=16
        local.get 10
        local.get 4
        i64.store offset=8
        local.get 10
        i32.const 24
        i32.add
        local.set 15
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 2
          local.get 11
          i32.ne
          if  ;; label = @4
            local.get 3
            local.get 2
            i32.const 1
            i32.add
            local.tee 12
            i32.const 3
            i32.shl
            i32.add
            i64.load
            local.tee 4
            i64.const -38654705664
            i64.ge_u
            if  ;; label = @5
              local.get 4
              i32.wrap_i64
              local.tee 16
              local.get 16
              i32.load
              i32.const 1
              i32.add
              i32.store
            end
            local.get 15
            local.get 2
            i32.const 3
            i32.shl
            i32.add
            local.get 4
            i64.store
            local.get 12
            local.set 2
            br 1 (;@3;)
          end
        end
        local.get 13
        local.get 10
        i32.store offset=32
        local.get 0
        local.get 1
        i32.const 50
        call $fn_826
        local.tee 2
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        i64.const 0
        local.set 4
        block  ;; label = @3
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          i32.const 50
          local.get 1
          i32.const 0
          call $fn_24
          local.tee 6
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 1 (;@2;)
          local.get 6
          i64.const 4294967295
          i64.le_u
          if  ;; label = @4
            local.get 6
            i32.wrap_i64
            local.tee 2
            local.get 11
            i32.sub
            i32.const 0
            local.get 2
            local.get 14
            i32.ge_s
            select
            i64.extend_i32_u
            local.set 4
            br 1 (;@3;)
          end
          block  ;; label = @4
            local.get 6
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            i32.const 8
            i32.sub
            i32.const -18
            i32.le_u
            if  ;; label = @5
              block  ;; label = @6
                local.get 6
                i64.const 9221120279990763520
                i64.add
                local.tee 4
                i64.const 9223372036854775807
                i64.and
                i64.const 9218868437227405312
                i64.gt_u
                br_if 0 (;@6;)
                local.get 4
                f64.reinterpret_i64
                f64.trunc
                local.tee 8
                local.get 11
                f64.convert_i32_u
                local.tee 9
                f64.le
                br_if 0 (;@6;)
                local.get 8
                local.get 9
                f64.sub
                local.set 7
              end
              local.get 7
              f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
              f64.le
              local.get 7
              f64.const -0x1p+31 (;=-2.14748e+09;)
              f64.ge
              i32.and
              i32.eqz
              if  ;; label = @6
                local.get 7
                i64.reinterpret_f64
                local.set 4
                br 2 (;@4;)
              end
              local.get 7
              i64.reinterpret_f64
              local.tee 4
              local.get 7
              i32.trunc_sat_f64_s
              local.tee 2
              f64.convert_i32_s
              i64.reinterpret_f64
              i64.ne
              br_if 1 (;@4;)
              local.get 2
              i64.extend_i32_u
              local.set 4
              br 2 (;@3;)
            end
            local.get 0
            local.get 6
            call $fn_19
            br 1 (;@3;)
          end
          i64.const -42949672960
          local.get 4
          i64.const 9221120279990763520
          i64.sub
          local.get 7
          i64.reinterpret_f64
          i64.const 9223372036854775807
          i64.and
          i64.const 9218868437227405312
          i64.gt_u
          select
          local.set 4
        end
        local.get 0
        local.get 5
        i32.const 50
        local.get 4
        i32.const 1
        call $fn_30
        drop
        local.get 0
        local.get 1
        i32.const 58
        local.get 1
        i32.const 0
        call $fn_24
        local.tee 4
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        br_if 0 (;@2;)
        local.get 0
        i32.const 24078
        local.get 4
        i64.const 32
        i64.shr_u
        i64.const 4294967291
        i64.sub
        i64.const -3
        i64.le_u
        if (result i64)  ;; label = @3
          local.get 0
          local.get 4
          call $fn_19
          local.get 0
          i32.const 47
          call $fn_51
        else
          local.get 4
        end
        i32.const 24671
        call $fn_198
        local.tee 1
        i64.const 25769803776
        i64.eq
        br_if 0 (;@2;)
        local.get 0
        local.get 5
        i32.const 58
        local.get 1
        i32.const 1
        call $fn_30
        drop
        local.get 5
        return
      end
      local.get 0
      local.get 5
      call $fn_19
    end
    i64.const 25769803776)
  ;; Function 1235
  ;; Initial table slot: 288
  (func $fn_1235 (type 2) (param i32 i64 i32 i32) (result i64)
    local.get 2
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 0
      local.get 1
      i64.const 12884901888
      i32.const 0
      i32.const 0
      call $fn_28
      return
    end
    local.get 0
    local.get 1
    local.get 3
    i64.load
    local.get 2
    i32.const 1
    i32.sub
    local.get 3
    i32.const 8
    i32.add
    call $fn_28)
  ;; Function 1236
  ;; Initial table slot: 296
  (func $fn_1236 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64)
    local.get 3
    i64.load
    local.tee 1
    i64.const -4294967297
    i64.gt_u
    local.get 1
    i64.const 32
    i64.shr_u
    i64.const 4294967291
    i64.sub
    i64.const -3
    i64.gt_u
    i32.or
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.const 6541
      i32.const 0
      call $fn_22
      i64.const 25769803776
      return
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                local.get 1
                i32.const 226
                local.get 1
                i32.const 0
                call $fn_24
                local.tee 5
                i64.const -4294967296
                i64.and
                local.tee 4
                i64.const 8589934592
                i64.ne
                if  ;; label = @7
                  local.get 4
                  i64.const 25769803776
                  i64.eq
                  br_if 3 (;@4;)
                  local.get 4
                  i64.const 12884901888
                  i64.ne
                  br_if 1 (;@6;)
                end
                local.get 1
                i64.const -38654705664
                i64.lt_u
                br_if 1 (;@5;)
                local.get 1
                i32.wrap_i64
                local.tee 2
                local.get 2
                i32.load
                i32.const 1
                i32.add
                i32.store
                br 1 (;@5;)
              end
              local.get 0
              local.get 1
              local.get 5
              call $fn_244
              local.set 1
              local.get 0
              local.get 5
              call $fn_19
              i64.const 25769803776
              local.set 4
              local.get 1
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.eq
              br_if 1 (;@4;)
            end
            i64.const 12884901888
            local.set 5
            local.get 0
            local.get 1
            i32.const 110
            local.get 1
            i32.const 0
            call $fn_24
            local.tee 6
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 2 (;@2;)
            local.get 0
            local.get 1
            local.get 0
            i64.load offset=168
            call $fn_515
            local.tee 2
            i32.const 0
            i32.lt_s
            br_if 2 (;@2;)
            local.get 2
            i32.eqz
            br_if 1 (;@3;)
            local.get 0
            local.get 6
            call $fn_19
            local.get 1
            local.set 4
          end
          local.get 4
          return
        end
        i64.const 25769803776
        local.set 5
        local.get 0
        i32.const 42
        call $fn_136
        local.tee 4
        i64.const 25769803776
        i64.eq
        br_if 0 (;@2;)
        local.get 0
        i32.const 16
        call $fn_39
        local.tee 2
        br_if 1 (;@1;)
        local.get 4
        local.set 5
      end
      local.get 0
      local.get 6
      call $fn_19
      local.get 0
      local.get 1
      call $fn_19
      local.get 0
      local.get 5
      call $fn_19
      i64.const 25769803776
      return
    end
    local.get 2
    local.get 6
    i64.store offset=8
    local.get 2
    local.get 1
    i64.store
    local.get 4
    i64.const -4294967296
    i64.ge_u
    if  ;; label = @1
      local.get 4
      i32.wrap_i64
      local.get 2
      i32.store offset=32
    end
    local.get 4)

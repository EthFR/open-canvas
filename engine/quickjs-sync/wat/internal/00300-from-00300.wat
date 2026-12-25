  ;; Function 300
  (func $fn_300 (type 6) (param i32 i32 i32)
    loop  ;; label = @1
      local.get 1
      local.get 2
      i32.le_s
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=52
        i32.const 179
        call $fn_20
        local.get 0
        i32.load offset=52
        i32.const 256
        i32.add
        local.get 1
        i32.const 65535
        i32.and
        call $via_QTS_bjson_encode_26
        local.get 0
        i32.load offset=52
        i32.load offset=204
        local.get 1
        i32.const 3
        i32.shl
        i32.add
        i32.load
        local.set 1
        br 1 (;@1;)
      end
    end)
  ;; Function 301
  (func $fn_301 (type 4) (param i32) (result i32)
    local.get 0
    i32.const 0
    call $fn_229)
  ;; Function 302
  (func $fn_302 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 1
      i32.const -79
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=52
      local.tee 1
      i32.load8_u offset=106
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 1
        i32.load offset=40
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=56
        br_if 1 (;@1;)
      end
      i32.const 1
      local.set 2
    end
    local.get 2)
  ;; Function 303
  (func $fn_303 (type 1) (param i32 i32 i32) (result i32)
    (local i32)
    local.get 0
    local.get 0
    i32.load offset=52
    local.tee 3
    local.get 1
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.const 39
              i32.ne
              if  ;; label = @6
                local.get 1
                i32.const 81
                i32.eq
                local.get 1
                i32.const 62
                i32.eq
                i32.or
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i32.const 45
                  i32.ne
                  br_if 2 (;@5;)
                  local.get 3
                  i32.load8_u offset=104
                  i32.const 1
                  i32.ne
                  br_if 2 (;@5;)
                  local.get 0
                  i32.const 9645
                  i32.const 0
                  call $via_QTS_Dump_27
                  i32.const -1
                  return
                end
                local.get 3
                i32.load8_u offset=106
                i32.const 1
                i32.and
                i32.eqz
                br_if 1 (;@5;)
                local.get 0
                i32.const 15964
                i32.const 0
                call $via_QTS_Dump_27
                i32.const -1
                return
              end
              local.get 2
              i32.const -79
              i32.eq
              br_if 3 (;@2;)
              local.get 2
              i32.const -61
              i32.eq
              br_if 1 (;@4;)
              local.get 2
              i32.const -47
              i32.ne
              local.get 2
              i32.const -55
              i32.ne
              i32.and
              br_if 2 (;@3;)
              local.get 0
              i32.const 15241
              i32.const 0
              call $via_QTS_Dump_27
              i32.const -1
              return
            end
            local.get 2
            i32.const -79
            i32.eq
            br_if 2 (;@2;)
            local.get 2
            i32.const -61
            i32.eq
            br_if 0 (;@4;)
            i32.const 1
            local.get 2
            i32.const -47
            i32.eq
            br_if 3 (;@1;)
            drop
            local.get 2
            i32.const -55
            i32.ne
            br_if 1 (;@3;)
            i32.const 2
            br 3 (;@1;)
          end
          i32.const 5
          br 2 (;@1;)
        end
        call $fn_46
        unreachable
      end
      i32.const 6
    end
    call $fn_168
    i32.const 31
    i32.shr_s)
  ;; Function 304
  (func $fn_304 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=244
    local.tee 3
    i32.const 0
    local.get 3
    i32.const 0
    i32.gt_s
    select
    local.set 3
    loop  ;; label = @1
      local.get 2
      local.get 3
      i32.eq
      if  ;; label = @2
        i32.const 0
        return
      end
      local.get 2
      i32.const 4
      i32.shl
      local.get 2
      i32.const 1
      i32.add
      local.set 2
      local.get 0
      i32.load offset=252
      i32.add
      local.tee 4
      i32.load offset=12
      local.get 1
      i32.ne
      br_if 0 (;@1;)
    end
    local.get 4)
  ;; Function 305
  (func $fn_305 (type 4) (param i32) (result i32)
    local.get 0
    i32.const 2
    call $fn_593)
  ;; Function 306
  (func $fn_306 (type 16) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    loop  ;; label = @1
      block  ;; label = @2
        local.get 2
        local.get 3
        i32.le_s
        br_if 0 (;@2;)
        local.get 1
        local.get 3
        i32.add
        local.tee 5
        i32.load8_u
        local.tee 6
        i32.const 2
        i32.shl
        local.tee 7
        i32.load8_u offset=27968
        local.set 8
        block  ;; label = @3
          block  ;; label = @4
            local.get 6
            i32.const 180
            i32.ne
            if  ;; label = @5
              local.get 6
              i32.const 196
              i32.ne
              br_if 1 (;@4;)
              local.get 4
              local.get 5
              i32.load offset=1 align=1
              i32.store
              br 2 (;@3;)
            end
            local.get 0
            local.get 5
            i32.load offset=1 align=1
            local.tee 5
            i32.const 0
            call $fn_106
            br_if 2 (;@2;)
            local.get 0
            i32.load offset=292
            local.get 5
            i32.const 20
            i32.mul
            i32.add
            i32.load offset=16
            i32.eqz
            br_if 1 (;@3;)
            i32.const 19835
            i32.const 18527
            i32.const 33532
            i32.const 16186
            call $host_b
            unreachable
          end
          local.get 7
          i32.const 27968
          i32.add
          i32.load8_u offset=3
          local.tee 6
          i32.const 28
          i32.gt_u
          br_if 0 (;@3;)
          i32.const 1
          local.get 6
          i32.shl
          local.tee 6
          i32.const 58720256
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 6
            i32.const 201326592
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 6
              i32.const 272629760
              i32.and
              i32.eqz
              br_if 2 (;@3;)
              local.get 0
              local.get 5
              i32.load offset=1 align=1
              i32.const -1
              call $fn_106
              drop
              br 2 (;@3;)
            end
            local.get 0
            local.get 5
            i32.load offset=5 align=1
            i32.const -1
            call $fn_106
            drop
          end
          local.get 0
          i32.load
          local.get 5
          i32.load offset=1 align=1
          call $fn_25
        end
        local.get 3
        local.get 8
        i32.add
        local.set 3
        br 1 (;@1;)
      end
    end
    local.get 3)
  ;; Function 307
  ;; Direct call path from QTS_Eval
  (func $via_QTS_Eval_307 (type 4) (param i32) (result i32)
    local.get 0
    i32.const 127
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.load8_u offset=53376
      i32.const 60
      i32.and
      return
    end
    local.get 0
    call $via_QTS_Eval_591)
  ;; Function 308
  (func $fn_308 (type 4) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 4
      i32.const 12
      i32.add
      local.get 0
      i32.const 68064
      i32.const 30
      call $via_QTS_Eval_797
      local.tee 1
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      i32.const 68160
      i32.add
      local.set 2
      local.get 4
      i32.load offset=12
      local.set 1
      loop  ;; label = @2
        local.get 1
        local.set 5
        local.get 2
        i32.load8_u
        local.tee 6
        i32.extend8_s
        i32.const 0
        i32.ge_s
        block (result i32)  ;; label = @3
          local.get 2
          i32.const 1
          i32.add
          local.get 6
          i32.const 63
          i32.and
          local.tee 1
          i32.const 48
          i32.lt_u
          br_if 0 (;@3;)
          drop
          local.get 1
          i32.const 55
          i32.le_u
          if  ;; label = @4
            local.get 2
            i32.load8_u offset=1
            local.get 1
            i32.const 8
            i32.shl
            i32.or
            i32.const 12240
            i32.sub
            local.set 1
            local.get 2
            i32.const 2
            i32.add
            br 1 (;@3;)
          end
          local.get 2
          i32.load8_u offset=2
          local.get 2
          i32.load8_u offset=1
          local.get 1
          i32.const 16777160
          i32.add
          i32.or
          i32.const 8
          i32.shl
          i32.or
          i32.const 2096
          i32.add
          local.set 1
          local.get 2
          i32.const 3
          i32.add
        end
        i32.add
        local.set 2
        local.get 0
        local.get 1
        local.get 5
        i32.add
        i32.const 1
        i32.add
        local.tee 1
        i32.ge_u
        br_if 0 (;@2;)
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 6
            i32.const 6
            i32.shr_u
            i32.const 1
            i32.sub
            br_table 1 (;@3;) 3 (;@1;) 2 (;@2;) 0 (;@4;)
          end
          local.get 2
          i32.const 1
          i32.sub
          i32.load8_u
          local.set 3
          br 2 (;@1;)
        end
        local.get 2
        i32.const 1
        i32.sub
        i32.load8_u
        local.get 0
        local.get 5
        i32.sub
        i32.add
        local.set 3
        br 1 (;@1;)
      end
      i32.const 230
      local.set 3
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 3)
  ;; Function 309
  (func $fn_309 (type 17) (param i32 i64 i32) (result i64)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block (result i64)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=4
          local.tee 2
          i32.const 0
          i32.ge_s
          br_if 0 (;@3;)
          local.get 1
          local.get 2
          i32.const 2147483647
          i32.and
          i64.extend_i32_u
          i64.lt_s
          br_if 1 (;@2;)
        end
        local.get 1
        i64.const 1
        i64.add
        br 1 (;@1;)
      end
      local.get 3
      local.get 1
      i64.store32 offset=12
      local.get 0
      local.get 3
      i32.const 12
      i32.add
      call $via_QTS_Dump_236
      drop
      local.get 3
      i64.load32_s offset=12
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 310
  (func $fn_310 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      global.get 0
      local.tee 5
      local.get 0
      i32.load offset=76
      i32.load offset=16
      i32.load offset=128
      i32.lt_u
      if  ;; label = @2
        local.get 0
        i32.const 4474
        i32.const 0
        call $fn_52
        i32.const -1
        local.set 4
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=4
      local.set 3
      i32.const -1
      local.set 4
      local.get 0
      local.get 1
      call $fn_812
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        i32.load offset=24
        local.tee 2
        i32.load8_u
        i32.const 124
        i32.ne
        if  ;; label = @3
          i32.const 0
          local.set 4
          br 2 (;@1;)
        end
        local.get 0
        local.get 2
        i32.const 1
        i32.add
        i32.store offset=24
        local.get 0
        i32.load offset=4
        local.set 2
        local.get 0
        local.get 3
        i32.const 5
        call $fn_293
        if  ;; label = @3
          local.get 0
          call $fn_233
          br 2 (;@1;)
        end
        local.get 0
        i32.load
        local.get 3
        i32.add
        i32.const 15
        i32.store8
        local.get 0
        i32.load
        local.get 3
        i32.add
        local.get 2
        local.get 3
        i32.sub
        i32.const 5
        i32.add
        i32.store offset=1 align=1
        local.get 0
        i32.const 13
        i32.const 0
        call $fn_189
        local.set 2
        local.get 0
        local.get 0
        i32.load8_u offset=60
        i32.const 1
        i32.add
        i32.store8 offset=60
        local.get 0
        local.get 1
        call $fn_812
        br_if 1 (;@1;)
        local.get 0
        i32.load
        local.get 2
        i32.add
        local.get 0
        i32.load offset=4
        local.get 2
        i32.sub
        i32.const 4
        i32.sub
        i32.store align=1
        br 0 (;@2;)
      end
      unreachable
    end
    local.get 5
    global.set 0
    local.get 4)
  ;; Function 311
  ;; Direct call path from QTS_Dump
  (func $via_QTS_Dump_311 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 4
    global.set 0
    i64.const 25769803776
    local.set 12
    local.get 0
    local.get 1
    call $fn_38
    local.tee 1
    i64.const -4294967296
    i64.and
    i64.const 25769803776
    i64.ne
    if  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.get 4
          i32.const 44
          i32.add
          local.get 4
          i32.const 40
          i32.add
          local.get 1
          i32.wrap_i64
          local.tee 8
          local.get 2
          i32.const 15
          i32.and
          call $fn_119
          if  ;; label = @4
            i64.const 12884901888
            local.set 12
            local.get 4
            i32.load offset=40
            local.set 5
            local.get 4
            i32.load offset=44
            local.set 6
            br 1 (;@3;)
          end
          local.get 0
          call $fn_66
          local.set 12
          local.get 4
          i32.load offset=40
          local.set 5
          local.get 4
          i32.load offset=44
          local.set 6
          local.get 12
          i64.const 25769803776
          i64.eq
          if  ;; label = @4
            i64.const 25769803776
            local.set 12
            br 1 (;@3;)
          end
          local.get 2
          i32.const 16
          i32.lt_u
          local.set 9
          local.get 3
          i32.const 1
          i32.sub
          local.set 10
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 2
            local.get 5
            i32.eq
            br_if 2 (;@2;)
            local.get 6
            local.get 2
            i32.const 3
            i32.shl
            i32.add
            i32.load offset=4
            local.set 3
            block  ;; label = @5
              block  ;; label = @6
                local.get 9
                i32.eqz
                if  ;; label = @7
                  local.get 0
                  local.get 4
                  i32.const 8
                  i32.add
                  local.get 8
                  local.get 3
                  call $fn_74
                  local.tee 11
                  i32.const 0
                  i32.le_s
                  if  ;; label = @8
                    local.get 11
                    i32.const 0
                    i32.ge_s
                    br_if 2 (;@6;)
                    br 5 (;@3;)
                  end
                  local.get 0
                  local.get 4
                  i32.const 8
                  i32.add
                  call $fn_78
                  local.get 4
                  i32.load offset=8
                  i32.const 4
                  i32.and
                  i32.eqz
                  br_if 1 (;@6;)
                end
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 10
                        br_table 1 (;@9;) 2 (;@8;) 0 (;@10;)
                      end
                      local.get 0
                      local.get 3
                      call $fn_87
                      local.tee 13
                      i64.const 25769803776
                      i64.ne
                      br_if 2 (;@7;)
                      br 6 (;@3;)
                    end
                    local.get 0
                    local.get 1
                    local.get 3
                    local.get 1
                    i32.const 0
                    call $fn_24
                    local.tee 13
                    i64.const -4294967296
                    i64.and
                    i64.const 25769803776
                    i64.ne
                    br_if 1 (;@7;)
                    br 5 (;@3;)
                  end
                  local.get 0
                  call $fn_66
                  local.tee 13
                  i64.const 25769803776
                  i64.eq
                  br_if 4 (;@3;)
                  local.get 0
                  local.get 3
                  call $fn_87
                  local.tee 14
                  i64.const 25769803776
                  i64.eq
                  br_if 2 (;@5;)
                  local.get 0
                  local.get 13
                  i64.const 0
                  local.get 14
                  i32.const 16391
                  call $fn_160
                  i32.const 0
                  i32.lt_s
                  br_if 2 (;@5;)
                  local.get 0
                  local.get 1
                  local.get 3
                  local.get 1
                  i32.const 0
                  call $fn_24
                  local.tee 14
                  i64.const -4294967296
                  i64.and
                  i64.const 25769803776
                  i64.eq
                  br_if 2 (;@5;)
                  local.get 0
                  local.get 13
                  i64.const 1
                  local.get 14
                  i32.const 16391
                  call $fn_160
                  i32.const 0
                  i32.lt_s
                  br_if 2 (;@5;)
                end
                local.get 0
                local.get 12
                local.get 7
                i64.extend_i32_u
                local.get 13
                i32.const 0
                call $fn_239
                i32.const 0
                i32.lt_s
                br_if 3 (;@3;)
                local.get 7
                i32.const 1
                i32.add
                local.set 7
              end
              local.get 2
              i32.const 1
              i32.add
              local.set 2
              br 1 (;@4;)
            end
          end
          local.get 0
          local.get 13
          call $fn_19
        end
        local.get 0
        local.get 12
        call $fn_19
        i64.const 25769803776
        local.set 12
      end
      local.get 0
      local.get 6
      local.get 5
      call $fn_88
      local.get 0
      local.get 1
      call $fn_19
    end
    local.get 4
    i32.const 48
    i32.add
    global.set 0
    local.get 12)
  ;; Function 312
  ;; Initial table slot: 201
  (func $fn_312 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i64 i64)
    local.get 0
    local.get 1
    local.get 4
    i32.const 3
    i32.and
    local.tee 2
    i32.const 35
    i32.add
    call $via_QTS_Eval_44
    i32.eqz
    if  ;; label = @1
      i64.const 25769803776
      return
    end
    i64.const 25769803776
    local.set 6
    local.get 0
    local.get 2
    i32.const 43
    i32.add
    call $fn_136
    local.tee 5
    i64.const 25769803776
    i64.ne
    if (result i64)  ;; label = @1
      local.get 0
      i32.const 16
      call $fn_39
      local.tee 2
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 5
        call $fn_19
        i64.const 25769803776
        return
      end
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
      local.get 2
      i32.const 0
      i32.store offset=12
      local.get 2
      local.get 4
      i32.const 2
      i32.shr_s
      i32.store offset=8
      local.get 2
      local.get 1
      i64.store
      local.get 5
      i64.const -4294967296
      i64.ge_u
      if  ;; label = @2
        local.get 5
        i32.wrap_i64
        local.get 2
        i32.store offset=32
      end
      local.get 5
    else
      i64.const 25769803776
    end)
  ;; Function 313
  (func $fn_313 (type 63) (param i32 i32 i64) (result i64)
    (local i32 i32 i64)
    local.get 1
    i32.load offset=16
    local.get 2
    i64.const 0
    local.get 2
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    i32.const 8
    i32.sub
    i32.const -17
    i32.ge_u
    select
    local.get 2
    local.get 2
    i64.const 9223372036854775807
    i64.and
    i64.const 2251756864012288
    i64.eq
    select
    local.tee 5
    local.get 1
    i32.load offset=20
    call $fn_320
    i32.const 2
    i32.shl
    i32.add
    local.set 4
    loop  ;; label = @1
      local.get 4
      i32.load
      local.tee 3
      i32.eqz
      if  ;; label = @2
        i64.const 4294967296
        return
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.load8_u offset=4
          br_if 0 (;@3;)
          local.get 1
          i32.load
          i32.eqz
          local.get 3
          i64.load offset=24
          local.tee 2
          i64.const -4294967296
          i64.and
          i64.const 12884901888
          i64.eq
          i32.or
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.wrap_i64
            i32.load
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 0
          local.get 2
          local.get 5
          call $via_QTS_IsEqual_553
          br_if 1 (;@2;)
        end
        local.get 3
        i32.const 16
        i32.add
        local.set 4
        br 1 (;@1;)
      end
    end
    local.get 4
    local.get 3
    i32.load offset=16
    i32.store
    local.get 0
    i32.load offset=16
    local.get 1
    local.get 3
    call $fn_504
    i64.const 4294967297)
  ;; Function 314
  ;; Initial table slot: 209
  (func $fn_314 (type 15) (param i32 i64 i32 i32 i32 i32) (result i64)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 1
      local.get 5
      i32.const 43
      i32.add
      call $via_QTS_Eval_44
      local.tee 3
      i32.eqz
      if  ;; label = @2
        local.get 4
        i32.const 0
        i32.store
        i64.const 25769803776
        local.set 1
        br 1 (;@1;)
      end
      i64.const 12884901888
      local.set 1
      block  ;; label = @2
        local.get 3
        i64.load
        local.tee 9
        i64.const -4294967296
        i64.and
        i64.const 12884901888
        i64.eq
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 9
          i64.const -4294967296
          i64.lt_u
          br_if 0 (;@3;)
          local.get 9
          i32.wrap_i64
          local.tee 2
          i32.load16_u offset=6
          local.get 5
          i32.const 35
          i32.add
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=32
          local.tee 6
          i32.eqz
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 3
            i32.load offset=12
            local.tee 8
            i32.eqz
            if  ;; label = @5
              local.get 6
              i32.load offset=8
              local.set 2
              br 1 (;@4;)
            end
            local.get 8
            i32.load offset=12
            local.set 2
            local.get 0
            i32.load offset=16
            local.get 8
            call $fn_501
          end
          local.get 6
          i32.const 4
          i32.add
          local.set 6
          loop  ;; label = @4
            local.get 2
            local.get 6
            i32.eq
            if  ;; label = @5
              local.get 3
              i32.const 0
              i32.store offset=12
              local.get 0
              local.get 3
              i64.load
              call $fn_19
              local.get 3
              i64.const 12884901888
              i64.store
              br 3 (;@2;)
            end
            local.get 2
            i32.const 4
            i32.sub
            i32.load8_u
            if  ;; label = @5
              local.get 2
              i32.load offset=4
              local.set 2
              br 1 (;@4;)
            end
          end
          local.get 2
          i32.const 8
          i32.sub
          local.tee 6
          local.get 6
          i32.load
          i32.const 1
          i32.add
          i32.store
          local.get 3
          local.get 6
          i32.store offset=12
          local.get 4
          i32.const 0
          i32.store
          local.get 3
          i32.load offset=8
          local.tee 3
          i32.eqz
          if  ;; label = @4
            local.get 2
            i64.load offset=16
            local.tee 1
            i64.const -38654705664
            i64.lt_u
            br_if 3 (;@1;)
            local.get 1
            i32.wrap_i64
            local.tee 0
            local.get 0
            i32.load
            i32.const 1
            i32.add
            i32.store
            br 3 (;@1;)
          end
          local.get 7
          local.get 2
          i64.load offset=16
          local.tee 1
          i64.store
          local.get 5
          i32.eqz
          if  ;; label = @4
            local.get 2
            i64.load offset=24
            local.set 1
          end
          local.get 7
          local.get 1
          i64.store offset=8
          local.get 3
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 1
            i64.const -38654705664
            i64.lt_u
            br_if 3 (;@1;)
            local.get 1
            i32.wrap_i64
            local.tee 0
            local.get 0
            i32.load
            i32.const 1
            i32.add
            i32.store
            br 3 (;@1;)
          end
          local.get 0
          i32.const 2
          local.get 7
          call $fn_339
          local.set 1
          br 2 (;@1;)
        end
        i32.const 19914
        i32.const 18527
        i32.const 51562
        i32.const 4916
        call $host_b
        unreachable
      end
      local.get 4
      i32.const 1
      i32.store
    end
    local.get 7
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 315
  (func $fn_315 (type 64) (param f64) (result i32)
    local.get 0
    i64.reinterpret_f64
    i64.const 52
    i64.shr_u
    i32.wrap_i64)
  ;; Function 316
  ;; Initial table slot: 30
  (func $fn_316 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    i64.const 25769803776
    local.set 15
    block  ;; label = @1
      local.get 0
      local.get 1
      local.get 4
      i32.const 35
      i32.add
      call $fn_86
      local.tee 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      i64.const 12884901888
      local.set 10
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.const 44
          call $fn_63
          local.tee 6
          i32.eqz
          if  ;; label = @4
            i64.const 12884901888
            local.set 13
            i64.const 12884901888
            local.set 12
            br 1 (;@3;)
          end
          local.get 6
          local.get 4
          i32.const 2
          i32.and
          local.tee 7
          i32.const 1
          i32.shr_u
          i32.store
          local.get 6
          local.get 6
          i32.const 4
          i32.add
          local.tee 8
          i32.store offset=8
          local.get 6
          local.get 8
          i32.store offset=4
          local.get 7
          if  ;; label = @4
            local.get 6
            i32.const 0
            i32.store offset=40
            local.get 0
            i32.load offset=16
            local.tee 7
            i32.load offset=112
            local.tee 8
            local.get 6
            i32.const 32
            i32.add
            local.tee 9
            i32.store offset=4
            local.get 6
            local.get 7
            i32.const 112
            i32.add
            i32.store offset=36
            local.get 6
            local.get 8
            i32.store offset=32
            local.get 7
            local.get 9
            i32.store offset=112
          end
          local.get 1
          i64.const -4294967296
          i64.ge_u
          if  ;; label = @4
            local.get 1
            i32.wrap_i64
            local.get 6
            i32.store offset=32
          end
          local.get 6
          i64.const 8589934593
          i64.store offset=20 align=4
          local.get 6
          local.get 0
          i32.const 8
          call $fn_63
          local.tee 7
          i32.store offset=16
          i64.const 12884901888
          local.set 13
          i64.const 12884901888
          local.set 12
          local.get 7
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          i32.const 4
          i32.store offset=28
          local.get 2
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          local.get 3
          i64.load
          local.tee 10
          i64.const 4294967296
          i64.or
          i64.const -4294967296
          i64.and
          i64.const 12884901888
          i64.eq
          br_if 1 (;@2;)
          block  ;; label = @4
            local.get 0
            local.get 1
            i32.const 108
            i32.const 70
            local.get 4
            i32.const 1
            i32.and
            local.tee 2
            select
            local.get 1
            i32.const 0
            call $fn_24
            local.tee 12
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 0 (;@4;)
            local.get 0
            local.get 12
            call $fn_48
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.const 10942
              i32.const 0
              call $fn_22
              br 1 (;@4;)
            end
            local.get 0
            local.get 10
            i32.const 0
            call $fn_197
            local.tee 10
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 1 (;@3;)
            local.get 0
            local.get 10
            i32.const 110
            local.get 10
            i32.const 0
            call $fn_24
            local.tee 13
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 1 (;@3;)
            block  ;; label = @5
              block  ;; label = @6
                loop  ;; label = @7
                  local.get 5
                  local.get 0
                  local.get 10
                  local.get 13
                  local.get 5
                  i32.const 20
                  i32.add
                  call $fn_57
                  local.tee 11
                  i64.store offset=24
                  local.get 11
                  i64.const -4294967296
                  i64.and
                  i64.const 25769803776
                  i64.eq
                  br_if 4 (;@3;)
                  local.get 5
                  i32.load offset=20
                  i32.eqz
                  if  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      if  ;; label = @10
                        local.get 0
                        local.get 12
                        local.get 1
                        i32.const 1
                        local.get 5
                        i32.const 24
                        i32.add
                        call $fn_28
                        local.tee 16
                        i64.const -4294967296
                        i64.and
                        i64.const 25769803776
                        i64.ne
                        br_if 1 (;@9;)
                        local.get 0
                        local.get 5
                        i64.load offset=24
                        call $fn_19
                        br 5 (;@5;)
                      end
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 11
                          i64.const -4294967297
                          i64.le_u
                          if  ;; label = @12
                            local.get 0
                            call $fn_37
                            i64.const 12884901888
                            local.set 11
                            br 1 (;@11;)
                          end
                          local.get 0
                          local.get 11
                          i64.const 0
                          call $fn_80
                          local.tee 11
                          i64.const -4294967296
                          i64.and
                          i64.const 25769803776
                          i64.ne
                          br_if 1 (;@10;)
                        end
                        i64.const 12884901888
                        local.set 14
                        br 4 (;@6;)
                      end
                      local.get 0
                      local.get 5
                      i64.load offset=24
                      i64.const 1
                      call $fn_80
                      local.tee 14
                      i64.const -4294967296
                      i64.and
                      i64.const 25769803776
                      i64.eq
                      br_if 3 (;@6;)
                      local.get 5
                      local.get 14
                      i64.store offset=8
                      local.get 5
                      local.get 11
                      i64.store
                      local.get 0
                      local.get 12
                      local.get 1
                      i32.const 2
                      local.get 5
                      call $fn_28
                      local.tee 16
                      i64.const -4294967296
                      i64.and
                      i64.const 25769803776
                      i64.eq
                      br_if 3 (;@6;)
                      local.get 0
                      local.get 11
                      call $fn_19
                      local.get 0
                      local.get 14
                      call $fn_19
                    end
                    local.get 0
                    local.get 16
                    call $fn_19
                    local.get 0
                    local.get 5
                    i64.load offset=24
                    call $fn_19
                    br 1 (;@7;)
                  end
                end
                local.get 0
                local.get 13
                call $fn_19
                local.get 0
                local.get 10
                call $fn_19
                local.get 0
                local.get 12
                call $fn_19
                br 4 (;@2;)
              end
              local.get 0
              local.get 5
              i64.load offset=24
              call $fn_19
              local.get 0
              local.get 11
              call $fn_19
              local.get 0
              local.get 14
              call $fn_19
            end
            local.get 0
            local.get 10
            i32.const 1
            call $fn_68
            drop
            br 1 (;@3;)
          end
          i64.const 12884901888
          local.set 10
        end
        local.get 0
        local.get 13
        call $fn_19
        local.get 0
        local.get 10
        call $fn_19
        local.get 0
        local.get 12
        call $fn_19
        local.get 0
        local.get 1
        call $fn_19
        br 1 (;@1;)
      end
      local.get 1
      local.set 15
    end
    local.get 5
    i32.const 32
    i32.add
    global.set 0
    local.get 15)
  ;; Function 317
  (func $fn_317 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i64)
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    call $via_QTS_Eval_288
    local.get 0
    local.get 1
    call $fn_19)
  ;; Function 318
  ;; Direct callers in the API: QTS_NewContext, QTS_NewRuntime
  (func $fn_318 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    loop  ;; label = @1
      block  ;; label = @2
        local.get 3
        local.get 5
        i32.eq
        if  ;; label = @3
          i32.const 0
          local.set 6
          br 1 (;@2;)
        end
        local.get 4
        i32.const 0
        i32.store offset=24
        local.get 4
        i64.const 0
        i64.store offset=16
        local.get 4
        i64.const 0
        i64.store offset=8
        local.get 4
        local.get 1
        local.get 5
        i32.const 12
        i32.mul
        i32.add
        local.tee 7
        i32.load offset=4
        i32.store offset=12
        local.get 4
        local.get 7
        i32.load offset=8
        i32.store offset=16
        local.get 2
        local.get 5
        i32.add
        local.set 8
        i32.const -1
        local.set 6
        local.get 5
        i32.const 1
        i32.add
        local.set 5
        local.get 0
        local.get 8
        local.get 4
        i32.const 8
        i32.add
        local.get 7
        i32.load
        call $fn_625
        i32.const 0
        i32.ge_s
        br_if 1 (;@1;)
      end
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0
    local.get 6)
  ;; Function 319
  (func $fn_319 (type 21) (param i32 i64 i64) (result i64)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 2
    i64.store offset=8
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.get 1
        call $via_QTS_Dump_213
        local.tee 4
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        local.get 4
        i32.eqz
        if  ;; label = @3
          local.get 0
          i64.const 12884901888
          i32.const 1
          local.get 3
          i32.const 8
          i32.add
          call $fn_393
          local.set 1
          br 2 (;@1;)
        end
        local.get 0
        local.get 1
        i32.const 64
        local.get 1
        i32.const 0
        call $fn_24
        local.tee 2
        i64.const -4294967296
        i64.and
        local.tee 1
        i64.const 25769803776
        i64.eq
        if  ;; label = @3
          local.get 2
          local.set 1
          br 2 (;@1;)
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i64.const -4294967296
            i64.ge_u
            if (result i64)  ;; label = @5
              block  ;; label = @6
                local.get 2
                i32.wrap_i64
                i32.load8_u offset=5
                i32.const 16
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                local.get 2
                call $fn_398
                local.tee 4
                i32.eqz
                if  ;; label = @7
                  local.get 0
                  local.get 2
                  call $fn_19
                  br 5 (;@2;)
                end
                local.get 0
                local.get 4
                i32.eq
                br_if 0 (;@6;)
                local.get 0
                local.get 2
                local.get 4
                i64.load offset=80
                call $fn_69
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                local.get 2
                call $fn_19
                br 2 (;@4;)
              end
              local.get 0
              local.get 2
              i32.const 235
              local.get 2
              i32.const 0
              call $fn_24
              local.set 1
              local.get 0
              local.get 2
              call $fn_19
              local.get 1
              i64.const -4294967296
              i64.and
              local.tee 2
              i64.const 25769803776
              i64.eq
              br_if 4 (;@1;)
              i64.const 12884901888
              local.get 1
              local.get 2
              i64.const 8589934592
              i64.eq
              select
              local.tee 2
              i64.const -4294967296
              i64.and
            else
              local.get 1
            end
            i64.const 12884901888
            i64.ne
            br_if 1 (;@3;)
          end
          local.get 0
          i64.const 12884901888
          i32.const 1
          local.get 3
          i32.const 8
          i32.add
          call $fn_393
          local.set 1
          br 2 (;@1;)
        end
        local.get 0
        local.get 2
        i32.const 1
        local.get 3
        i32.const 8
        i32.add
        call $fn_175
        local.set 1
        local.get 0
        local.get 2
        call $fn_19
        br 1 (;@1;)
      end
      i64.const 25769803776
      local.set 1
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 320
  (func $fn_320 (type 46) (param i64 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block (result f64)  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          i32.const 8
                          local.get 0
                          i64.const 32
                          i64.shr_u
                          i32.wrap_i64
                          local.tee 3
                          local.get 3
                          i32.const 8
                          i32.sub
                          i32.const -17
                          i32.lt_u
                          select
                          local.tee 3
                          i32.const 9
                          i32.add
                          br_table 8 (;@3;) 3 (;@8;) 1 (;@10;) 2 (;@9;) 10 (;@1;) 10 (;@1;) 10 (;@1;) 10 (;@1;) 3 (;@8;) 4 (;@7;) 0 (;@11;) 10 (;@1;) 10 (;@1;) 10 (;@1;) 10 (;@1;) 10 (;@1;) 7 (;@4;) 5 (;@6;) 10 (;@1;)
                        end
                        local.get 0
                        i32.wrap_i64
                        i32.const 1
                        i32.xor
                        i32.const 1640531527
                        i32.mul
                        i32.const 32
                        local.get 1
                        i32.sub
                        i32.shr_u
                        local.set 2
                        br 9 (;@1;)
                      end
                      local.get 0
                      i32.wrap_i64
                      i32.const 0
                      call $fn_510
                      i32.const -7
                      i32.xor
                      i32.const 1640531527
                      i32.mul
                      i32.const 32
                      local.get 1
                      i32.sub
                      i32.shr_u
                      local.set 2
                      br 8 (;@1;)
                    end
                    local.get 0
                    i32.const 0
                    call $fn_675
                    i32.const -7
                    i32.xor
                    i32.const 1640531527
                    i32.mul
                    i32.const 32
                    local.get 1
                    i32.sub
                    i32.shr_u
                    local.set 2
                    br 7 (;@1;)
                  end
                  local.get 3
                  local.get 0
                  i32.wrap_i64
                  i32.xor
                  i32.const 1640531527
                  i32.mul
                  i32.const 32
                  local.get 1
                  i32.sub
                  i32.shr_u
                  local.set 2
                  br 6 (;@1;)
                end
                local.get 0
                i32.wrap_i64
                f64.convert_i32_s
                br 1 (;@5;)
              end
              f64.const nan (;=nan;)
              local.get 0
              i64.const 9221120279990763520
              i64.add
              local.tee 0
              f64.reinterpret_i64
              local.get 0
              i64.const 9223372036854775807
              i64.and
              i64.const 9218868437227405312
              i64.gt_u
              select
            end
            i64.reinterpret_f64
            i64.const 8
            i64.xor
            i64.const 7046029254386353131
            i64.mul
            i32.const 64
            local.get 1
            i32.sub
            i64.extend_i32_u
            i64.shr_u
            i32.wrap_i64
            local.set 2
            br 3 (;@1;)
          end
          local.get 4
          local.get 0
          i64.store32 offset=8
          local.get 4
          i64.const 4294967296
          i64.store align=4
          local.get 4
          local.set 3
          i32.const 1
          br 1 (;@2;)
        end
        local.get 0
        i32.wrap_i64
        local.tee 3
        i32.load offset=4
      end
      local.set 2
      local.get 3
      i32.const 8
      i32.add
      local.set 5
      i32.const 1
      local.set 3
      loop  ;; label = @2
        local.get 2
        i32.const 1
        i32.sub
        local.tee 2
        i32.const 0
        i32.lt_s
        i32.eqz
        if  ;; label = @3
          local.get 5
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.get 3
          i32.const 263
          i32.mul
          i32.add
          local.set 3
          br 1 (;@2;)
        end
      end
      local.get 3
      i32.const -9
      i32.xor
      i32.const 1640531527
      i32.mul
      i32.const 32
      local.get 1
      i32.sub
      i32.shr_u
      local.set 2
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 321
  ;; Direct call path from QTS_Eval
  (func $via_QTS_Eval_321 (type 13) (param i32 i32) (result i64)
    (local i64 i64 i32 i32 i32)
    local.get 1
    i32.load offset=32
    i32.eqz
    if  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          global.get 0
          local.tee 6
          local.get 0
          i32.load offset=16
          local.tee 5
          i32.load offset=128
          i32.lt_u
          if  ;; label = @4
            local.get 0
            call $fn_116
            local.get 1
            i32.load offset=64
            i32.load offset=32
            local.set 0
            i64.const 25769803776
            local.set 2
            br 1 (;@3;)
          end
          local.get 0
          local.get 1
          i64.extend_i32_u
          local.get 1
          i64.load offset=16
          i64.const 12884901888
          local.get 1
          i32.load offset=24
          local.get 1
          i32.load offset=72
          i32.const 4
          call $fn_221
          local.tee 2
          i64.const -4294967296
          i64.and
          local.tee 3
          i64.const 25769803776
          i64.ne
          local.get 3
          i64.const 12884901888
          i64.ne
          local.tee 4
          i32.and
          br_if 1 (;@2;)
          local.get 1
          i32.load offset=64
          i32.load offset=32
          local.set 0
          local.get 4
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=96
          i32.const 8
          i32.sub
          local.tee 4
          i64.load
          local.set 2
          local.get 4
          i64.const 12884901888
          i64.store
        end
        local.get 1
        i32.const 1
        i32.store offset=32
        local.get 5
        local.get 0
        local.get 1
        i32.const 56
        i32.add
        call $fn_732
        local.get 5
        local.get 1
        call $fn_765
      end
      local.get 6
      global.set 0
      local.get 2
      return
    end
    i32.const 17645
    i32.const 18527
    i32.const 20369
    i32.const 14868
    call $host_b
    unreachable)
  ;; Function 322
  (func $fn_322 (type 9) (param i32)
    local.get 0
    i32.const 3361
    i32.const 0
    call $fn_22)
  ;; Function 323
  ;; Direct call path from QTS_Eval
  (func $via_QTS_Eval_323 (type 0) (param i32 i32)
    local.get 0
    local.get 1
    i64.load offset=8
    call $fn_34
    local.get 0
    local.get 1
    i64.load offset=16
    call $fn_34
    local.get 0
    local.get 1
    i64.load offset=24
    call $fn_34
    local.get 0
    i32.const 16
    i32.add
    local.get 1
    local.get 0
    i32.load offset=4
    call_indirect (type 0))
  ;; Function 324
  ;; Direct call path from QTS_Eval
  (func $via_QTS_Eval_324 (type 31) (param i32 i64 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 5
    global.set 0
    block (result i32)  ;; label = @1
      i32.const 0
      local.get 1
      i64.const -4294967296
      i64.lt_u
      br_if 0 (;@1;)
      drop
      i32.const 0
      local.get 1
      i32.wrap_i64
      local.tee 4
      i32.load16_u offset=6
      i32.const 51
      i32.ne
      br_if 0 (;@1;)
      drop
      local.get 4
      i32.load offset=32
    end
    local.set 7
    local.get 5
    i64.const 0
    i64.store offset=40 align=4
    block  ;; label = @1
      loop  ;; label = @2
        local.get 6
        i32.const 2
        i32.ne
        if  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.const 32
            call $fn_63
            local.tee 8
            if  ;; label = @5
              local.get 8
              i32.const 8
              i32.add
              local.set 9
              i32.const 0
              local.set 4
              loop  ;; label = @6
                local.get 4
                i32.const 2
                i32.eq
                br_if 2 (;@4;)
                local.get 3
                local.get 4
                i32.const 3
                i32.shl
                local.tee 10
                i32.add
                i64.load
                local.tee 12
                i64.const -38654705664
                i64.ge_u
                if  ;; label = @7
                  local.get 12
                  i32.wrap_i64
                  local.tee 11
                  local.get 11
                  i32.load
                  i32.const 1
                  i32.add
                  i32.store
                end
                local.get 9
                local.get 10
                i32.add
                local.get 12
                i64.store
                local.get 4
                i32.const 1
                i32.add
                local.set 4
                br 0 (;@6;)
              end
              unreachable
            end
            i32.const -1
            local.set 4
            local.get 6
            i32.const 1
            i32.ne
            br_if 3 (;@1;)
            local.get 0
            i32.load offset=16
            local.get 5
            i32.load offset=40
            call $via_QTS_Eval_323
            br 3 (;@1;)
          end
          local.get 2
          local.get 6
          i32.const 3
          i32.shl
          i32.add
          i64.load
          local.tee 12
          i64.const 12884901888
          local.get 0
          local.get 12
          call $fn_48
          select
          local.tee 12
          i64.const -38654705664
          i64.ge_u
          if  ;; label = @4
            local.get 12
            i32.wrap_i64
            local.tee 4
            local.get 4
            i32.load
            i32.const 1
            i32.add
            i32.store
          end
          local.get 8
          local.get 12
          i64.store offset=24
          local.get 5
          i32.const 40
          i32.add
          local.get 6
          i32.const 2
          i32.shl
          i32.add
          local.get 8
          i32.store
          local.get 6
          i32.const 1
          i32.add
          local.set 6
          br 1 (;@2;)
        end
      end
      block  ;; label = @2
        local.get 7
        i32.load
        local.tee 4
        i32.eqz
        if  ;; label = @3
          local.get 7
          i32.const 4
          i32.add
          local.set 3
          i32.const 0
          local.set 4
          loop  ;; label = @4
            local.get 4
            i32.const 2
            i32.eq
            br_if 2 (;@2;)
            local.get 3
            local.get 4
            i32.const 3
            i32.shl
            i32.add
            local.tee 2
            i32.load
            local.tee 6
            local.get 5
            i32.const 40
            i32.add
            local.get 4
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.tee 0
            i32.store offset=4
            local.get 0
            local.get 2
            i32.store offset=4
            local.get 0
            local.get 6
            i32.store
            local.get 2
            local.get 0
            i32.store
            local.get 4
            i32.const 1
            i32.add
            local.set 4
            br 0 (;@4;)
          end
          unreachable
        end
        block  ;; label = @3
          local.get 4
          i32.const 2
          i32.ne
          br_if 0 (;@3;)
          i32.const 2
          local.set 4
          local.get 7
          i32.load offset=20
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=16
          local.tee 2
          i32.load offset=160
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          local.get 7
          i64.load offset=24
          i32.const 1
          local.get 2
          i32.load offset=164
          local.get 3
          call_indirect (type 65)
          local.get 7
          i32.load
          local.set 4
        end
        local.get 5
        local.get 5
        i32.const 40
        i32.add
        local.get 4
        i32.const 1
        i32.sub
        local.tee 3
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 2
        i64.load offset=8
        i64.store
        local.get 5
        local.get 2
        i64.load offset=16
        i64.store offset=8
        local.get 5
        local.get 2
        i64.load offset=24
        i64.store offset=16
        i32.const 0
        local.set 4
        local.get 5
        local.get 3
        i32.const 0
        i32.ne
        i64.extend_i32_u
        i64.const 4294967296
        i64.or
        i64.store offset=24
        local.get 5
        local.get 7
        i64.load offset=24
        i64.store offset=32
        local.get 0
        i32.const 64
        i32.const 5
        local.get 5
        call $fn_335
        loop  ;; label = @3
          local.get 4
          i32.const 2
          i32.eq
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=16
          local.get 5
          i32.const 40
          i32.add
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          i32.load
          call $via_QTS_Eval_323
          local.get 4
          i32.const 1
          i32.add
          local.set 4
          br 0 (;@3;)
        end
        unreachable
      end
      local.get 7
      i32.const 1
      i32.store offset=20
      i32.const 0
      local.set 4
    end
    local.get 5
    i32.const 48
    i32.add
    global.set 0
    local.get 4)
  ;; Function 325
  (func $fn_325 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    i32.const -1
    local.set 3
    block  ;; label = @1
      local.get 0
      i32.load offset=20
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.const 1073741824
          i32.ge_s
          if  ;; label = @4
            local.get 0
            i32.load
            i32.const 13201
            i32.const 0
            call $fn_54
            br 1 (;@3;)
          end
          local.get 1
          local.get 0
          i32.load offset=12
          i32.const 3
          i32.mul
          i32.const 2
          i32.div_s
          local.tee 4
          local.get 1
          local.get 4
          i32.gt_s
          select
          local.set 1
          local.get 0
          i32.load offset=16
          local.tee 4
          local.get 2
          i32.const 256
          i32.lt_s
          i32.or
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 1
            call $fn_509
            local.set 3
            br 3 (;@1;)
          end
          local.get 0
          i32.load
          local.get 0
          i32.load offset=4
          local.get 1
          local.get 4
          i32.shl
          local.get 4
          i32.sub
          i32.const 17
          i32.add
          local.get 5
          i32.const 12
          i32.add
          call $fn_195
          local.tee 2
          br_if 1 (;@2;)
        end
        local.get 0
        call $fn_430
        br 1 (;@1;)
      end
      local.get 5
      i32.load offset=12
      local.set 3
      local.get 0
      local.get 2
      i32.store offset=4
      local.get 0
      i32.const 1073741823
      local.get 3
      local.get 0
      i32.load offset=16
      i32.shr_u
      local.get 1
      i32.add
      local.tee 0
      local.get 0
      i32.const 1073741823
      i32.ge_s
      select
      i32.store offset=12
      i32.const 0
      local.set 3
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 3)
  ;; Function 326
  (func $fn_326 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block (result i32)  ;; label = @3
          local.get 2
          i32.const 2
          i32.le_u
          if  ;; label = @4
            local.get 2
            local.get 1
            i32.load offset=8
            i32.const 30
            i32.shr_u
            i32.eq
            if  ;; label = @5
              local.get 0
              local.get 1
              call $fn_179
              local.tee 4
              i32.const 237
              i32.gt_s
              br_if 3 (;@2;)
              local.get 1
              local.get 1
              i32.load
              i32.const 1
              i32.sub
              i32.store
              local.get 4
              return
            end
            local.get 0
            i32.load offset=52
            local.get 0
            i32.load offset=36
            i32.const 1
            i32.sub
            local.get 1
            local.get 2
            call $fn_510
            i32.const 1073741823
            i32.and
            local.tee 8
            i32.and
            local.tee 9
            i32.const 2
            i32.shl
            i32.add
            local.set 3
            local.get 1
            i32.load offset=4
            i32.const 2147483647
            i32.and
            local.set 5
            loop  ;; label = @5
              local.get 2
              local.get 3
              i32.load
              local.tee 4
              i32.eqz
              br_if 2 (;@3;)
              drop
              block  ;; label = @6
                local.get 0
                i32.load offset=56
                local.get 4
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.tee 3
                i32.load offset=8
                local.tee 6
                i32.const 1073741823
                i32.and
                local.get 8
                i32.ne
                local.get 6
                i32.const 30
                i32.shr_u
                local.get 2
                i32.ne
                i32.or
                br_if 0 (;@6;)
                local.get 3
                i32.load offset=4
                i32.const 2147483647
                i32.and
                local.get 5
                i32.ne
                br_if 0 (;@6;)
                local.get 3
                i32.const 0
                local.get 1
                i32.const 0
                local.get 5
                call $fn_411
                br_if 0 (;@6;)
                local.get 4
                i32.const 238
                i32.lt_s
                br_if 5 (;@1;)
                local.get 3
                local.get 3
                i32.load
                i32.const 1
                i32.add
                i32.store
                br 5 (;@1;)
              end
              local.get 3
              i32.const 12
              i32.add
              local.set 3
              br 0 (;@5;)
            end
            unreachable
          end
          i32.const 1073741823
          i32.const 0
          local.get 2
          i32.const 3
          i32.ne
          select
          local.set 8
          i32.const 3
        end
        local.set 5
        block  ;; label = @3
          local.get 0
          i32.load offset=60
          br_if 0 (;@3;)
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.const 16
              i32.add
              local.tee 10
              local.get 0
              i32.load offset=56
              i32.const 711
              local.get 0
              i32.load offset=44
              i32.const 3
              i32.mul
              i32.const 2
              i32.div_s
              local.tee 2
              local.get 2
              i32.const 711
              i32.le_s
              select
              local.tee 4
              i32.const 2
              i32.shl
              local.get 0
              i32.load offset=8
              call_indirect (type 1)
              local.tee 6
              if  ;; label = @6
                local.get 0
                i32.load offset=44
                local.tee 7
                local.set 3
                local.get 7
                br_if 2 (;@4;)
                local.get 10
                i32.const 16
                local.get 0
                i32.load
                call_indirect (type 3)
                local.tee 2
                br_if 1 (;@5;)
                local.get 10
                local.get 6
                local.get 0
                i32.load offset=4
                call_indirect (type 0)
              end
              i32.const 0
              local.set 4
              local.get 1
              br_if 4 (;@1;)
              br 3 (;@2;)
            end
            local.get 2
            i64.const 0
            i64.store offset=4 align=1
            local.get 2
            i32.const 0
            i32.store offset=12 align=1
            i32.const 1
            local.set 3
            local.get 2
            i32.const 1
            i32.store
            local.get 2
            i32.const -1073741824
            i32.store offset=8
            local.get 6
            local.get 2
            i32.store
            local.get 0
            local.get 0
            i32.load offset=40
            i32.const 1
            i32.add
            i32.store offset=40
          end
          local.get 0
          local.get 3
          i32.store offset=60
          local.get 0
          local.get 6
          i32.store offset=56
          local.get 0
          local.get 4
          i32.store offset=44
          local.get 7
          local.get 4
          local.get 4
          local.get 7
          i32.lt_u
          select
          local.set 7
          local.get 4
          i32.const 1
          i32.sub
          local.set 4
          loop  ;; label = @4
            local.get 3
            local.get 7
            i32.eq
            br_if 1 (;@3;)
            local.get 6
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            i32.const 1
            local.get 3
            i32.const 1
            i32.add
            local.tee 2
            i32.const 1
            i32.shl
            i32.const 1
            i32.or
            local.get 3
            local.get 4
            i32.eq
            select
            i32.store
            local.get 2
            local.set 3
            br 0 (;@4;)
          end
          unreachable
        end
        block  ;; label = @3
          local.get 1
          if  ;; label = @4
            local.get 1
            i32.load offset=8
            local.tee 2
            i32.const 1073741823
            i32.le_u
            if  ;; label = @5
              local.get 1
              local.get 2
              local.get 5
              i32.const 30
              i32.shl
              i32.or
              i32.store offset=8
              local.get 1
              local.set 3
              br 2 (;@3;)
            end
            local.get 0
            i32.const 16
            i32.add
            local.get 1
            i32.load offset=4
            local.tee 2
            i32.const 31
            i32.shr_s
            local.get 2
            i32.const 2147483647
            i32.and
            local.get 2
            i32.const 31
            i32.shr_u
            i32.shl
            i32.add
            i32.const 17
            i32.add
            local.get 0
            i32.load
            call_indirect (type 3)
            local.tee 3
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 4
              br 4 (;@1;)
            end
            local.get 3
            i32.const 1
            i32.store
            local.get 3
            local.get 1
            i32.load offset=4
            i32.const -2147483648
            i32.and
            local.tee 2
            local.get 3
            i32.load offset=4
            i32.const 2147483647
            i32.and
            i32.or
            i32.store offset=4
            local.get 3
            local.get 1
            i32.load offset=4
            i32.const 2147483647
            i32.and
            local.get 2
            i32.or
            i32.store offset=4
            local.get 1
            i32.load offset=4
            local.tee 2
            i32.const 2147483647
            i32.and
            local.get 2
            i32.const 31
            i32.shr_u
            i32.shl
            local.get 2
            i32.const -1
            i32.xor
            i32.const 31
            i32.shr_u
            i32.add
            local.tee 2
            if  ;; label = @5
              local.get 3
              i32.const 16
              i32.add
              local.get 1
              i32.const 16
              i32.add
              local.get 2
              memory.copy
            end
            local.get 0
            local.get 1
            call $fn_399
            br 1 (;@3;)
          end
          local.get 0
          i32.const 16
          i32.add
          i32.const 16
          local.get 0
          i32.load
          call_indirect (type 3)
          local.tee 3
          i32.eqz
          if  ;; label = @4
            i32.const 0
            return
          end
          local.get 3
          i64.const -9223372036854775807
          i64.store align=4
        end
        local.get 0
        local.get 0
        i32.load offset=56
        local.get 0
        i32.load offset=60
        local.tee 4
        i32.const 2
        i32.shl
        i32.add
        local.tee 1
        i32.load
        i32.const 1
        i32.shr_u
        i32.store offset=60
        local.get 1
        local.get 3
        i32.store
        local.get 3
        local.get 5
        i32.const 30
        i32.shl
        local.get 8
        i32.or
        i32.store offset=8
        local.get 3
        local.get 4
        i32.store offset=12
        local.get 0
        local.get 0
        i32.load offset=40
        i32.const 1
        i32.add
        i32.store offset=40
        local.get 5
        i32.const 3
        i32.eq
        br_if 0 (;@2;)
        local.get 3
        local.get 0
        i32.load offset=52
        local.get 9
        i32.const 2
        i32.shl
        i32.add
        local.tee 1
        i32.load
        i32.store offset=12
        local.get 1
        local.get 4
        i32.store
        local.get 0
        i32.load offset=40
        local.get 0
        i32.load offset=48
        i32.lt_s
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load offset=36
        i32.const 1
        i32.shl
        call $fn_669
        drop
      end
      local.get 4
      return
    end
    local.get 0
    local.get 1
    call $fn_399
    local.get 4)
  ;; Function 327
  (func $fn_327 (type 47) (param i32 i32 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 f64)
    global.get 0
    i32.const 304
    i32.sub
    local.tee 10
    global.set 0
    local.get 10
    local.get 1
    i32.store offset=300
    i32.const 95
    i32.const 256
    local.get 4
    i32.const 32
    i32.and
    select
    local.set 11
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block (result i32)  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block (result i32)  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        local.get 1
                                        i32.load8_u
                                        local.tee 6
                                        i32.const 43
                                        i32.sub
                                        br_table 1 (;@17;) 3 (;@15;) 0 (;@18;) 3 (;@15;)
                                      end
                                      i32.const 1
                                      local.set 14
                                      local.get 10
                                      local.get 1
                                      i32.const 1
                                      i32.add
                                      local.tee 1
                                      i32.store offset=300
                                      br 1 (;@16;)
                                    end
                                    local.get 10
                                    local.get 1
                                    i32.const 1
                                    i32.add
                                    local.tee 1
                                    i32.store offset=300
                                  end
                                  local.get 4
                                  i32.const 1024
                                  i32.lt_u
                                  br_if 1 (;@14;)
                                  local.get 1
                                  i32.load8_u
                                  local.set 6
                                end
                                local.get 6
                                i32.const 255
                                i32.and
                                i32.const 48
                                i32.ne
                                br_if 0 (;@14;)
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      local.get 1
                                      i32.load8_u offset=1
                                      local.tee 5
                                      i32.const 120
                                      i32.ne
                                      if  ;; label = @18
                                        local.get 5
                                        i32.const 111
                                        i32.eq
                                        br_if 2 (;@16;)
                                        local.get 5
                                        i32.const 88
                                        i32.ne
                                        br_if 1 (;@17;)
                                      end
                                      local.get 3
                                      i32.const -17
                                      i32.and
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 1
                                        i32.const 2
                                        i32.add
                                        local.set 6
                                        i32.const 16
                                        br 9 (;@9;)
                                      end
                                      local.get 5
                                      i32.const 98
                                      i32.eq
                                      local.get 5
                                      i32.const 111
                                      i32.eq
                                      i32.or
                                      br_if 13 (;@4;)
                                      br 9 (;@8;)
                                    end
                                    local.get 3
                                    local.get 5
                                    i32.const 79
                                    i32.ne
                                    i32.or
                                    br_if 1 (;@15;)
                                    br 3 (;@13;)
                                  end
                                  local.get 3
                                  i32.eqz
                                  br_if 2 (;@13;)
                                  br 4 (;@11;)
                                end
                                block  ;; label = @15
                                  local.get 5
                                  i32.const 98
                                  i32.ne
                                  if  ;; label = @16
                                    local.get 3
                                    i32.eqz
                                    local.set 12
                                    local.get 3
                                    local.get 5
                                    i32.const 66
                                    i32.ne
                                    i32.or
                                    br_if 8 (;@8;)
                                    br 1 (;@15;)
                                  end
                                  local.get 3
                                  br_if 4 (;@11;)
                                end
                                local.get 4
                                i32.const 4
                                i32.and
                                i32.eqz
                                br_if 2 (;@12;)
                                local.get 1
                                i32.const 2
                                i32.add
                                local.set 6
                                i32.const 2
                                br 5 (;@9;)
                              end
                              local.get 4
                              i32.const 385
                              i32.and
                              br_if 7 (;@6;)
                              local.get 1
                              i32.const 3667
                              local.get 10
                              i32.const 300
                              i32.add
                              call $fn_409
                              i32.eqz
                              if  ;; label = @14
                                local.get 10
                                i32.load offset=300
                                br 9 (;@5;)
                              end
                              i64.const 9221120194091417600
                              i64.const -2251842763358208
                              local.get 14
                              select
                              local.set 17
                              br 12 (;@1;)
                            end
                            local.get 4
                            i32.const 4
                            i32.and
                            br_if 2 (;@10;)
                          end
                          i32.const 10
                          local.set 3
                        end
                        i32.const 0
                        local.set 12
                        br 6 (;@4;)
                      end
                      local.get 1
                      i32.const 2
                      i32.add
                      local.set 6
                      i32.const 8
                    end
                    local.set 3
                    i32.const 0
                    local.set 12
                    br 1 (;@7;)
                  end
                  local.get 12
                  i32.eqz
                  local.get 5
                  i32.extend8_s
                  i32.const 48
                  i32.lt_s
                  local.get 5
                  i32.const 57
                  i32.gt_u
                  i32.or
                  i32.or
                  br_if 1 (;@6;)
                  block  ;; label = @8
                    local.get 4
                    i32.const 16
                    i32.and
                    i32.eqz
                    if  ;; label = @9
                      i32.const 0
                      local.set 12
                      br 1 (;@8;)
                    end
                    local.get 1
                    i32.const 1
                    i32.add
                    local.set 6
                    i32.const 1
                    local.set 7
                    loop  ;; label = @9
                      local.get 1
                      local.get 7
                      i32.add
                      local.get 7
                      i32.const 1
                      i32.add
                      local.set 7
                      i32.load8_u
                      local.tee 5
                      i32.const 248
                      i32.and
                      i32.const 48
                      i32.eq
                      br_if 0 (;@9;)
                    end
                    i32.const 8
                    local.set 3
                    i32.const 256
                    local.set 11
                    i32.const 1
                    local.set 12
                    local.get 5
                    i32.const 254
                    i32.and
                    i32.const 56
                    i32.ne
                    br_if 1 (;@7;)
                  end
                  local.get 1
                  local.set 6
                  i32.const 10
                  local.set 3
                  br 4 (;@3;)
                end
                local.get 10
                local.get 6
                i32.store offset=300
                local.get 6
                i32.load8_u
                call $fn_115
                local.get 3
                i32.lt_u
                br_if 3 (;@3;)
                br 4 (;@2;)
              end
              local.get 1
            end
            local.set 6
            local.get 3
            i32.const 10
            local.get 3
            select
            local.set 3
            i32.const 0
            local.set 12
            br 1 (;@3;)
          end
          local.get 1
          local.set 6
        end
        local.get 4
        i32.const 384
        i32.and
        local.set 15
        i32.const 0
        local.set 1
        local.get 3
        i32.const 10
        i32.ne
        local.set 5
        block (result i32)  ;; label = @3
          loop  ;; label = @4
            block  ;; label = @5
              local.get 1
              local.get 6
              i32.add
              local.tee 8
              i32.load8_u
              local.tee 7
              i32.extend8_s
              local.set 9
              local.get 7
              call $fn_115
              local.get 3
              i32.ge_s
              if  ;; label = @6
                local.get 9
                local.get 11
                i32.ne
                br_if 1 (;@5;)
                block  ;; label = @7
                  local.get 5
                  local.get 1
                  i32.const 1
                  i32.ne
                  i32.or
                  br_if 0 (;@7;)
                  local.get 8
                  i32.const 1
                  i32.sub
                  i32.load8_u
                  i32.const 48
                  i32.ne
                  br_if 0 (;@7;)
                  i32.const 1
                  br 4 (;@3;)
                end
                local.get 8
                i32.load8_u offset=1
                call $fn_115
                local.get 3
                i32.ge_s
                br_if 1 (;@5;)
              end
              local.get 10
              local.get 6
              local.get 1
              i32.const 1
              i32.add
              local.tee 1
              i32.add
              i32.store offset=300
              br 1 (;@4;)
            end
          end
          local.get 1
        end
        local.set 9
        local.get 1
        local.get 6
        i32.add
        local.set 5
        block  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.const 1
            i32.and
            br_if 0 (;@4;)
            local.get 7
            i32.const 46
            i32.eq
            if  ;; label = @5
              local.get 9
              i32.eqz
              if  ;; label = @6
                local.get 8
                i32.load8_u offset=1
                call $fn_115
                local.get 3
                i32.ge_s
                br_if 2 (;@4;)
              end
              local.get 10
              local.get 8
              i32.const 1
              i32.add
              local.tee 5
              i32.store offset=300
              local.get 11
              local.get 8
              i32.load8_s offset=1
              local.tee 7
              i32.eq
              br_if 3 (;@2;)
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 7
                  i32.const 255
                  i32.and
                  call $fn_115
                  local.get 3
                  i32.ge_s
                  if  ;; label = @8
                    i32.const 1
                    local.set 13
                    local.get 11
                    local.get 7
                    i32.extend8_s
                    i32.ne
                    br_if 1 (;@7;)
                    local.get 5
                    i32.load8_u offset=1
                    call $fn_115
                    local.get 3
                    i32.ge_s
                    br_if 1 (;@7;)
                  end
                  local.get 10
                  local.get 5
                  i32.const 1
                  i32.add
                  local.tee 1
                  i32.store offset=300
                  local.get 5
                  i32.load8_u offset=1
                  local.set 7
                  local.get 1
                  local.set 5
                  br 1 (;@6;)
                end
              end
              local.get 5
              local.set 8
            end
            local.get 6
            local.get 8
            i32.ge_u
            br_if 1 (;@3;)
            block  ;; label = @5
              local.get 7
              i32.const 255
              i32.and
              local.tee 1
              i32.const 101
              i32.ne
              if  ;; label = @6
                local.get 3
                i32.const 10
                i32.eq
                local.get 1
                i32.const 69
                i32.eq
                i32.and
                br_if 1 (;@5;)
                local.get 7
                i32.const 32
                i32.or
                i32.const 255
                i32.and
                i32.const 112
                i32.ne
                local.get 3
                i32.const 16
                i32.gt_u
                i32.or
                br_if 3 (;@3;)
                i32.const 1
                local.get 3
                i32.shl
                i32.const 65796
                i32.and
                br_if 1 (;@5;)
                br 3 (;@3;)
              end
              local.get 3
              i32.const 10
              i32.ne
              br_if 2 (;@3;)
            end
            i32.const 1
            local.set 13
            local.get 8
            i32.const 1
            i32.add
            local.set 1
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 8
                  i32.load8_u offset=1
                  i32.const 43
                  i32.sub
                  br_table 0 (;@7;) 2 (;@5;) 1 (;@6;) 2 (;@5;)
                end
                local.get 8
                i32.const 2
                i32.add
                local.set 1
                br 1 (;@5;)
              end
              local.get 8
              i32.const 2
              i32.add
              local.set 1
            end
            local.get 1
            i32.load8_u
            i32.const 58
            i32.sub
            i32.const 255
            i32.and
            i32.const 246
            i32.lt_u
            br_if 1 (;@3;)
            local.get 1
            local.set 5
            loop  ;; label = @5
              local.get 10
              local.get 5
              local.tee 1
              i32.const 1
              i32.add
              local.tee 5
              i32.store offset=300
              local.get 1
              i32.load8_s offset=1
              local.tee 8
              i32.const 58
              i32.sub
              i32.const 255
              i32.and
              i32.const 245
              i32.gt_u
              br_if 0 (;@5;)
              local.get 8
              local.get 11
              i32.ne
              if  ;; label = @6
                local.get 5
                local.set 8
                br 3 (;@3;)
              end
              local.get 5
              local.set 8
              local.get 1
              i32.load8_u offset=2
              i32.const 58
              i32.sub
              i32.const 255
              i32.and
              i32.const 245
              i32.gt_u
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
        end
        local.get 6
        local.get 8
        i32.eq
        br_if 0 (;@2;)
        local.get 10
        i32.const 224
        i32.add
        local.set 11
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 8
                    local.get 6
                    i32.sub
                    local.tee 8
                    i32.const 2
                    i32.add
                    local.tee 16
                    i32.const 65
                    i32.ge_u
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=16
                      local.tee 1
                      i32.const 16
                      i32.add
                      local.get 16
                      local.get 1
                      i32.load
                      call_indirect (type 3)
                      local.tee 11
                      i32.eqz
                      br_if 1 (;@8;)
                    end
                    i32.const 0
                    local.set 1
                    i32.const 0
                    local.set 7
                    local.get 14
                    if  ;; label = @9
                      local.get 11
                      i32.const 45
                      i32.store8
                      i32.const 1
                      local.set 7
                    end
                    local.get 8
                    i32.const 0
                    local.get 8
                    i32.const 0
                    i32.gt_s
                    select
                    local.set 8
                    loop  ;; label = @9
                      local.get 1
                      local.get 8
                      i32.eq
                      i32.eqz
                      if  ;; label = @10
                        local.get 1
                        local.get 6
                        i32.add
                        i32.load8_u
                        local.tee 9
                        i32.const 95
                        i32.ne
                        if  ;; label = @11
                          local.get 7
                          local.get 11
                          i32.add
                          local.get 9
                          i32.store8
                          local.get 7
                          i32.const 1
                          i32.add
                          local.set 7
                        end
                        local.get 1
                        i32.const 1
                        i32.add
                        local.set 1
                        br 1 (;@9;)
                      end
                    end
                    local.get 7
                    local.get 11
                    i32.add
                    i32.const 0
                    i32.store8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 4
                          i32.const 64
                          i32.and
                          if  ;; label = @12
                            local.get 5
                            i32.load8_u
                            i32.const 110
                            i32.eq
                            if  ;; label = @13
                              local.get 10
                              local.get 5
                              i32.const 1
                              i32.add
                              i32.store offset=300
                              br 7 (;@6;)
                            end
                            local.get 13
                            i32.eqz
                            local.get 3
                            i32.const 10
                            i32.eq
                            i32.or
                            br_if 1 (;@11;)
                            br 7 (;@5;)
                          end
                          local.get 15
                          i32.const 128
                          i32.eq
                          br_if 5 (;@6;)
                          local.get 15
                          br_if 2 (;@9;)
                          local.get 3
                          i32.const 10
                          i32.eq
                          br_if 1 (;@10;)
                          local.get 13
                          br_if 6 (;@5;)
                          br 1 (;@10;)
                        end
                        local.get 15
                        i32.const 128
                        i32.eq
                        br_if 4 (;@6;)
                        local.get 15
                        br_if 1 (;@9;)
                      end
                      local.get 11
                      i32.const 0
                      local.get 3
                      local.get 13
                      i32.eqz
                      local.get 10
                      i32.const 8
                      i32.add
                      call $fn_513
                      local.tee 18
                      f64.const -0x1p+31 (;=-2.14748e+09;)
                      f64.ge
                      local.get 18
                      f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
                      f64.le
                      i32.and
                      i32.eqz
                      if  ;; label = @10
                        local.get 18
                        i64.reinterpret_f64
                        local.set 17
                        br 3 (;@7;)
                      end
                      local.get 18
                      i64.reinterpret_f64
                      local.tee 17
                      local.get 18
                      i32.trunc_sat_f64_s
                      local.tee 1
                      f64.convert_i32_s
                      i64.reinterpret_f64
                      i64.ne
                      br_if 2 (;@7;)
                      local.get 1
                      i64.extend_i32_u
                      local.set 17
                      br 6 (;@3;)
                    end
                    call $fn_46
                    unreachable
                  end
                  local.get 0
                  call $fn_201
                  i64.const 25769803776
                  local.set 17
                  br 6 (;@1;)
                end
                i64.const -42949672960
                local.get 17
                i64.const 9221120279990763520
                i64.sub
                local.get 18
                i64.reinterpret_f64
                i64.const 9223372036854775807
                i64.and
                i64.const 9218868437227405312
                i64.gt_u
                select
                local.set 17
                br 3 (;@3;)
              end
              local.get 12
              local.get 13
              i32.or
              br_if 0 (;@5;)
              local.get 11
              local.get 11
              i32.load8_u
              local.tee 12
              i32.const 45
              i32.eq
              i32.add
              local.set 6
              loop  ;; label = @6
                local.get 6
                local.tee 1
                i32.const 1
                i32.add
                local.set 6
                local.get 1
                i32.load8_u
                i32.const 48
                i32.eq
                br_if 0 (;@6;)
              end
              local.get 1
              call $fn_65
              local.tee 5
              i32.const 1048577
              i32.lt_u
              br_if 1 (;@4;)
              local.get 0
              i32.const 14396
              i32.const 0
              call $fn_50
              i64.const 25769803776
              local.set 17
              br 2 (;@3;)
            end
            i64.const -42949672960
            local.set 17
            br 1 (;@3;)
          end
          i64.const 25769803776
          local.set 17
          local.get 0
          local.get 5
          i32.const 27
          i32.mul
          i32.const 7
          i32.add
          i32.const 3
          i32.shr_u
          local.get 5
          i32.const 32
          local.get 3
          i32.const 1
          i32.sub
          i32.clz
          local.tee 13
          i32.sub
          local.tee 14
          i32.mul
          local.get 3
          i32.const 10
          i32.eq
          local.tee 7
          select
          i32.const 5
          i32.shr_u
          i32.const 1
          i32.add
          local.tee 8
          call $fn_89
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 7
            if  ;; label = @5
              local.get 4
              i32.const 0
              i32.store offset=8
              local.get 4
              i32.const 8
              i32.add
              local.set 5
              loop  ;; label = @6
                i32.const 1
                local.set 9
                loop  ;; label = @7
                  local.get 1
                  i32.const 9
                  i32.add
                  local.set 3
                  i32.const 0
                  local.set 6
                  i32.const 0
                  local.set 7
                  block  ;; label = @8
                    block  ;; label = @9
                      loop  ;; label = @10
                        local.get 6
                        i32.const 9
                        i32.eq
                        if  ;; label = @11
                          i32.const 9
                          local.set 6
                          local.get 3
                          local.set 1
                          br 2 (;@9;)
                        end
                        local.get 1
                        i32.load8_s
                        call $fn_115
                        local.tee 8
                        i32.const 9
                        i32.le_u
                        if  ;; label = @11
                          local.get 6
                          i32.const 1
                          i32.add
                          local.set 6
                          local.get 1
                          i32.const 1
                          i32.add
                          local.set 1
                          local.get 8
                          local.get 7
                          i32.const 10
                          i32.mul
                          i32.add
                          local.set 7
                          br 1 (;@10;)
                        end
                      end
                      local.get 6
                      i32.eqz
                      br_if 1 (;@8;)
                    end
                    block  ;; label = @9
                      local.get 9
                      local.tee 3
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      i32.const 1
                      local.set 3
                      local.get 5
                      i32.load
                      br_if 0 (;@9;)
                      local.get 5
                      local.get 7
                      i32.store
                      br 3 (;@6;)
                    end
                    local.get 5
                    local.get 5
                    local.get 3
                    local.get 6
                    i32.const 2
                    i32.shl
                    i32.load offset=29040
                    local.get 7
                    call $fn_408
                    local.tee 3
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 5
                    local.get 9
                    i32.const 2
                    i32.shl
                    i32.add
                    local.get 3
                    i32.store
                    local.get 9
                    i32.const 1
                    i32.add
                    local.set 9
                    br 1 (;@7;)
                  end
                end
              end
              local.get 4
              local.get 5
              local.get 9
              i32.const 2
              i32.shl
              i32.add
              local.tee 1
              i32.const 4
              i32.sub
              i32.load
              i32.const 0
              i32.lt_s
              if (result i32)  ;; label = @6
                local.get 1
                i32.const 0
                i32.store
                local.get 9
                i32.const 1
                i32.add
              else
                local.get 9
              end
              i32.store offset=4
              br 1 (;@4;)
            end
            local.get 4
            local.get 8
            i32.store offset=4
            local.get 4
            i32.const 8
            i32.add
            local.set 9
            i32.const 0
            local.set 6
            local.get 8
            i32.const 2
            i32.shl
            local.tee 8
            if  ;; label = @5
              local.get 9
              i32.const 0
              local.get 8
              memory.fill
            end
            local.get 1
            local.get 5
            i32.add
            local.set 15
            loop  ;; label = @5
              local.get 5
              local.get 6
              i32.eq
              br_if 1 (;@4;)
              local.get 3
              local.get 15
              local.get 6
              i32.const -1
              i32.xor
              i32.add
              i32.load8_s
              call $fn_115
              local.tee 8
              i32.gt_u
              if  ;; label = @6
                local.get 9
                local.get 6
                local.get 14
                i32.mul
                local.tee 7
                i32.const 3
                i32.shr_u
                i32.const 536870908
                i32.and
                i32.add
                local.tee 1
                local.get 1
                i32.load
                local.get 8
                local.get 7
                i32.shl
                i32.or
                i32.store
                local.get 13
                local.get 7
                i32.const 31
                i32.and
                local.tee 7
                i32.lt_u
                if  ;; label = @7
                  local.get 1
                  local.get 1
                  i32.load offset=4
                  local.get 8
                  i32.const 32
                  local.get 7
                  i32.sub
                  i32.shr_u
                  i32.or
                  i32.store offset=4
                end
                local.get 6
                i32.const 1
                i32.add
                local.set 6
                br 1 (;@5;)
              end
            end
            i32.const 4160
            i32.const 18527
            i32.const 12106
            i32.const 13242
            call $host_b
            unreachable
          end
          local.get 0
          local.get 4
          call $fn_251
          local.set 1
          block  ;; label = @4
            local.get 12
            i32.const 45
            i32.ne
            if  ;; label = @5
              local.get 1
              local.set 6
              br 1 (;@4;)
            end
            local.get 0
            local.get 1
            call $fn_539
            local.set 6
            local.get 0
            i32.load offset=16
            local.tee 3
            i32.const 16
            i32.add
            local.get 1
            local.get 3
            i32.load offset=4
            call_indirect (type 0)
            local.get 6
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 0
          local.get 6
          call $fn_194
          local.set 17
        end
        local.get 16
        i32.const 65
        i32.lt_u
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=16
        local.tee 0
        i32.const 16
        i32.add
        local.get 11
        local.get 0
        i32.load offset=4
        call_indirect (type 0)
        br 1 (;@1;)
      end
      i64.const -42949672960
      local.set 17
    end
    local.get 2
    if  ;; label = @1
      local.get 2
      local.get 10
      i32.load offset=300
      i32.store
    end
    local.get 10
    i32.const 304
    i32.add
    global.set 0
    local.get 17)
  ;; Function 328
  (func $fn_328 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 9
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                loop  ;; label = @7
                  local.get 1
                  i32.load offset=20
                  local.tee 3
                  i32.const 48
                  i32.add
                  local.set 6
                  local.get 3
                  local.get 3
                  i32.load offset=24
                  local.get 2
                  i32.and
                  i32.const -1
                  i32.xor
                  local.tee 7
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.set 5
                  i32.const 0
                  local.set 3
                  loop  ;; label = @8
                    local.get 5
                    if  ;; label = @9
                      local.get 2
                      local.get 6
                      local.get 5
                      i32.const 1
                      i32.sub
                      local.tee 8
                      i32.const 3
                      i32.shl
                      i32.add
                      local.tee 4
                      i32.load offset=4
                      i32.eq
                      if  ;; label = @10
                        local.get 9
                        local.get 4
                        i32.store offset=12
                        local.get 4
                        i32.load8_u offset=3
                        i32.const 4
                        i32.and
                        i32.eqz
                        if  ;; label = @11
                          i32.const 0
                          local.set 5
                          br 10 (;@1;)
                        end
                        i32.const -1
                        local.set 5
                        local.get 0
                        local.get 1
                        local.get 9
                        i32.const 12
                        i32.add
                        call $fn_216
                        br_if 9 (;@1;)
                        local.get 1
                        i32.load offset=20
                        local.set 4
                        block  ;; label = @11
                          local.get 3
                          if  ;; label = @12
                            local.get 4
                            local.get 3
                            local.get 6
                            i32.sub
                            i32.add
                            local.tee 2
                            local.get 2
                            i32.load offset=48
                            i32.const -67108864
                            i32.and
                            local.get 9
                            i32.load offset=12
                            local.tee 2
                            i32.load
                            i32.const 67108863
                            i32.and
                            i32.or
                            i32.store offset=48
                            br 1 (;@11;)
                          end
                          local.get 4
                          local.get 7
                          i32.const 2
                          i32.shl
                          i32.add
                          local.get 9
                          i32.load offset=12
                          local.tee 2
                          i32.load
                          i32.const 67108863
                          i32.and
                          i32.store
                        end
                        local.get 4
                        local.get 4
                        i32.load offset=36
                        i32.const 1
                        i32.add
                        i32.store offset=36
                        local.get 1
                        i32.load offset=24
                        local.get 8
                        i32.const 3
                        i32.shl
                        i32.add
                        local.set 6
                        local.get 1
                        i32.load16_u offset=6
                        i32.const 49
                        i32.ne
                        local.get 2
                        i32.load
                        local.tee 3
                        i32.const -1073741825
                        i32.gt_s
                        i32.or
                        i32.eqz
                        if  ;; label = @11
                          local.get 0
                          local.get 1
                          local.get 2
                          local.get 6
                          call $fn_723
                          br_if 10 (;@1;)
                          local.get 2
                          i32.load
                          local.set 3
                        end
                        local.get 0
                        i32.load offset=16
                        local.get 6
                        local.get 3
                        i32.const 26
                        i32.shr_u
                        call $fn_432
                        local.get 0
                        local.get 2
                        i32.load offset=4
                        call $fn_25
                        local.get 2
                        i32.const 0
                        i32.store offset=4
                        local.get 2
                        local.get 2
                        i32.load
                        i32.const 67108863
                        i32.and
                        i32.store
                        local.get 6
                        i64.const 12884901888
                        i64.store
                        i32.const 1
                        local.set 5
                        local.get 4
                        i32.load offset=36
                        local.tee 2
                        i32.const 8
                        i32.lt_s
                        br_if 9 (;@1;)
                        local.get 2
                        local.get 4
                        i32.load offset=32
                        i32.const 1
                        i32.shr_u
                        i32.lt_u
                        br_if 9 (;@1;)
                        local.get 1
                        i32.load offset=20
                        local.tee 7
                        i32.load8_u offset=16
                        br_if 5 (;@5;)
                        i32.const 2
                        local.get 7
                        i32.load offset=32
                        local.get 7
                        i32.load offset=36
                        i32.sub
                        local.tee 2
                        local.get 2
                        i32.const 2
                        i32.le_s
                        select
                        local.tee 11
                        local.get 7
                        i32.load offset=28
                        i32.gt_u
                        br_if 6 (;@4;)
                        local.get 7
                        i32.load offset=24
                        i32.const 1
                        i32.add
                        local.set 5
                        loop  ;; label = @11
                          local.get 5
                          local.tee 2
                          i32.const 1
                          i32.shr_u
                          local.tee 5
                          local.get 11
                          i32.ge_u
                          br_if 0 (;@11;)
                        end
                        local.get 0
                        local.get 11
                        i32.const 3
                        i32.shl
                        local.tee 13
                        local.get 2
                        i32.const 2
                        i32.shl
                        local.tee 4
                        i32.add
                        i32.const 48
                        i32.add
                        call $fn_39
                        local.tee 5
                        i32.eqz
                        br_if 8 (;@2;)
                        local.get 7
                        i32.load offset=8
                        local.tee 3
                        local.get 7
                        i32.load offset=12
                        local.tee 6
                        i32.store offset=4
                        local.get 6
                        local.get 3
                        i32.store
                        local.get 7
                        i64.const 0
                        i64.store offset=8 align=4
                        local.get 4
                        local.get 5
                        i32.add
                        local.tee 6
                        local.get 7
                        i32.const 48
                        memory.copy
                        local.get 0
                        i32.load offset=16
                        local.tee 3
                        i32.load offset=80
                        local.tee 8
                        local.get 6
                        i32.const 8
                        i32.add
                        local.tee 10
                        i32.store offset=4
                        local.get 6
                        local.get 3
                        i32.const 80
                        i32.add
                        i32.store offset=12
                        local.get 6
                        local.get 8
                        i32.store offset=8
                        local.get 3
                        local.get 10
                        i32.store offset=80
                        i32.const 0
                        local.set 3
                        local.get 4
                        if  ;; label = @11
                          local.get 5
                          i32.const 0
                          local.get 4
                          memory.fill
                        end
                        local.get 2
                        i32.const 1
                        i32.sub
                        local.set 10
                        local.get 7
                        i32.const 48
                        i32.add
                        local.set 5
                        local.get 6
                        i32.const 48
                        i32.add
                        local.set 2
                        local.get 1
                        i32.load offset=24
                        local.set 12
                        i32.const 0
                        local.set 8
                        loop  ;; label = @11
                          local.get 8
                          local.get 6
                          i32.load offset=32
                          local.tee 4
                          i32.ge_u
                          i32.eqz
                          if  ;; label = @12
                            local.get 5
                            i32.load offset=4
                            local.tee 4
                            if  ;; label = @13
                              local.get 2
                              local.get 4
                              i32.store offset=4
                              local.get 2
                              local.get 5
                              i32.load
                              i32.const -67108864
                              i32.and
                              local.tee 4
                              local.get 2
                              i32.load
                              i32.const 67108863
                              i32.and
                              i32.or
                              i32.store
                              local.get 2
                              local.get 4
                              local.get 6
                              local.get 5
                              i32.load offset=4
                              local.get 10
                              i32.and
                              i32.const -1
                              i32.xor
                              i32.const 2
                              i32.shl
                              i32.add
                              local.tee 4
                              i32.load
                              i32.const 67108863
                              i32.and
                              i32.or
                              i32.store
                              local.get 4
                              local.get 3
                              i32.const 1
                              i32.add
                              local.tee 4
                              i32.store
                              local.get 12
                              local.get 3
                              i32.const 3
                              i32.shl
                              i32.add
                              local.get 12
                              local.get 8
                              i32.const 3
                              i32.shl
                              i32.add
                              i64.load
                              i64.store
                              local.get 4
                              local.set 3
                              local.get 2
                              i32.const 8
                              i32.add
                              local.set 2
                            end
                            local.get 8
                            i32.const 1
                            i32.add
                            local.set 8
                            local.get 5
                            i32.const 8
                            i32.add
                            local.set 5
                            br 1 (;@11;)
                          end
                        end
                        local.get 3
                        local.get 4
                        local.get 6
                        i32.load offset=36
                        i32.sub
                        i32.ne
                        br_if 7 (;@3;)
                        local.get 6
                        i32.const 0
                        i32.store offset=36
                        local.get 6
                        local.get 11
                        i32.store offset=28
                        local.get 6
                        local.get 10
                        i32.store offset=24
                        local.get 6
                        local.get 3
                        i32.store offset=32
                        local.get 1
                        local.get 6
                        i32.store offset=20
                        local.get 0
                        i32.load offset=16
                        local.tee 2
                        i32.const 16
                        i32.add
                        local.get 7
                        local.get 7
                        i32.load offset=24
                        i32.const -1
                        i32.xor
                        i32.const 2
                        i32.shl
                        i32.add
                        local.get 2
                        i32.load offset=4
                        call_indirect (type 0)
                        i32.const 1
                        local.set 5
                        local.get 0
                        local.get 1
                        i32.load offset=24
                        local.get 13
                        call $fn_180
                        local.tee 0
                        i32.eqz
                        br_if 9 (;@1;)
                        local.get 1
                        local.get 0
                        i32.store offset=24
                        br 9 (;@1;)
                      else
                        local.get 4
                        i32.load
                        i32.const 67108863
                        i32.and
                        local.set 5
                        local.get 4
                        local.set 3
                        br 2 (;@8;)
                      end
                      unreachable
                    end
                  end
                  i32.const 1
                  local.set 5
                  local.get 1
                  i32.load16_u offset=4
                  local.tee 3
                  i32.const 1024
                  i32.and
                  i32.eqz
                  br_if 6 (;@1;)
                  local.get 3
                  i32.const 2048
                  i32.and
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 0
                  local.get 9
                  i32.const 8
                  i32.add
                  local.get 2
                  call $fn_177
                  i32.eqz
                  br_if 6 (;@1;)
                  local.get 9
                  i32.load offset=8
                  local.tee 3
                  local.get 1
                  i32.load offset=40
                  local.tee 6
                  i32.ge_u
                  br_if 6 (;@1;)
                  i32.const 0
                  local.set 5
                  local.get 1
                  i32.load16_u offset=6
                  local.tee 4
                  i32.const 9
                  i32.gt_u
                  i32.const 1
                  local.get 4
                  i32.shl
                  i32.const 772
                  i32.and
                  i32.eqz
                  i32.or
                  br_if 6 (;@1;)
                  local.get 6
                  i32.const 1
                  i32.sub
                  local.get 3
                  i32.eq
                  if  ;; label = @8
                    block  ;; label = @9
                      local.get 4
                      i32.const 9
                      i32.eq
                      if  ;; label = @10
                        local.get 0
                        i32.load offset=16
                        local.get 1
                        i32.load offset=36
                        local.get 3
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load
                        call $fn_141
                        br 1 (;@9;)
                      end
                      local.get 0
                      local.get 1
                      i32.load offset=36
                      local.get 3
                      i32.const 3
                      i32.shl
                      i32.add
                      i64.load
                      call $fn_19
                    end
                    local.get 1
                    local.get 3
                    i32.store offset=40
                    br 6 (;@2;)
                  end
                  local.get 0
                  local.get 1
                  call $fn_413
                  i32.eqz
                  br_if 0 (;@7;)
                end
                i32.const -1
                local.set 5
                br 5 (;@1;)
              end
              local.get 0
              i32.load offset=16
              i32.load offset=68
              local.get 1
              i32.load16_u offset=6
              i32.const 24
              i32.mul
              i32.add
              i32.load offset=20
              local.tee 3
              i32.eqz
              br_if 4 (;@1;)
              local.get 3
              i32.load offset=8
              local.tee 3
              i32.eqz
              br_if 4 (;@1;)
              local.get 0
              local.get 1
              i64.extend_i32_u
              i64.const -4294967296
              i64.or
              local.get 2
              local.get 3
              call_indirect (type 20)
              local.set 5
              br 4 (;@1;)
            end
            i32.const 18330
            i32.const 18527
            i32.const 4998
            i32.const 8243
            call $host_b
            unreachable
          end
          i32.const 13942
          i32.const 18527
          i32.const 5002
          i32.const 8243
          call $host_b
          unreachable
        end
        i32.const 22651
        i32.const 18527
        i32.const 5039
        i32.const 8243
        call $host_b
        unreachable
      end
      i32.const 1
      local.set 5
    end
    local.get 9
    i32.const 16
    i32.add
    global.set 0
    local.get 5)
  ;; Function 329
  (func $fn_329 (type 7) (param i32 i64) (result i64)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    local.get 2
    i32.const 8
    i32.add
    local.get 1
    call $fn_225
    local.set 3
    local.get 0
    local.get 1
    call $fn_19
    block  ;; label = @1
      local.get 3
      i32.eqz
      if  ;; label = @2
        i64.const 25769803776
        local.set 1
        br 1 (;@1;)
      end
      local.get 2
      local.get 3
      local.get 3
      call $fn_276
      local.tee 4
      i32.add
      local.tee 5
      i32.store offset=12
      i64.const 30064771072
      local.set 1
      block  ;; label = @2
        local.get 4
        local.get 2
        i32.load offset=8
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        local.get 5
        local.get 2
        i32.const 12
        i32.add
        i32.const 0
        i32.const 133
        call $fn_327
        local.set 1
        local.get 2
        i32.load offset=12
        local.tee 4
        call $fn_276
        local.set 5
        local.get 1
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=8
        local.get 4
        local.get 5
        i32.add
        local.get 3
        i32.sub
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        call $fn_19
        i64.const -42949672960
        local.set 1
      end
      local.get 0
      local.get 3
      call $fn_81
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 330
  (func $fn_330 (type 64) (param f64) (result i32)
    (local i64 i64 i64 i32)
    block (result i32)  ;; label = @1
      i32.const 31745
      local.get 0
      i64.reinterpret_f64
      local.tee 2
      i64.const 9223372036854775807
      i64.and
      local.tee 1
      i64.const 9218868437227405312
      i64.gt_u
      br_if 0 (;@1;)
      drop
      local.get 1
      i64.const 4544132024016830463
      i64.le_u
      if  ;; label = @2
        i32.const 0
        local.get 1
        i64.const 4494592428115755009
        i64.lt_u
        br_if 1 (;@1;)
        drop
        local.get 2
        i64.const 4503599627370495
        i64.and
        i64.const 4503599627370496
        i64.or
        local.tee 3
        i64.const -1
        i64.const 1050
        local.get 1
        i64.const 52
        i64.shr_u
        local.tee 1
        i64.sub
        i64.shl
        i64.const -1
        i64.xor
        i64.add
        local.get 3
        i64.const 1051
        local.get 1
        i64.sub
        local.tee 1
        i64.shr_u
        i64.const 1
        i64.and
        i64.add
        local.get 1
        i64.shr_u
        i32.wrap_i64
        br 1 (;@1;)
      end
      local.get 2
      i64.const 42
      i64.shr_u
      i64.const 1
      i64.and
      local.get 1
      i64.add
      local.tee 1
      i64.const 4679242211861200897
      i64.lt_u
      if  ;; label = @2
        local.get 1
        i64.const 72059793061183487
        i64.add
        i64.const 42
        i64.shr_u
        i32.wrap_i64
        br 1 (;@1;)
      end
      i32.const 31744
    end
    local.get 2
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    i32.const 32768
    i32.and
    i32.or
    i32.const 65535
    i32.and)
  ;; Function 331
  (func $fn_331 (type 24) (param i32 i32 i64 i32) (result i32)
    (local i32 f64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i64.const 12884901887
            i64.le_u
            if  ;; label = @5
              local.get 2
              i32.wrap_i64
              local.tee 3
              i32.const 0
              i32.ge_s
              br_if 3 (;@2;)
              br 1 (;@4;)
            end
            local.get 2
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            i32.const 8
            i32.sub
            i32.const -18
            i32.le_u
            if  ;; label = @5
              local.get 2
              i64.const 9221120279990763520
              i64.add
              f64.reinterpret_i64
              local.tee 5
              f64.const 0x0p+0 (;=0;)
              f64.ge
              i32.eqz
              local.get 5
              f64.const 0x1.fffffffep+31 (;=4.29497e+09;)
              f64.le
              i32.eqz
              i32.or
              local.get 5
              local.get 5
              f64.trunc
              f64.ne
              i32.or
              br_if 1 (;@4;)
              local.get 5
              i32.trunc_sat_f64_u
              local.set 3
              br 3 (;@2;)
            end
            local.get 3
            if  ;; label = @5
              i32.const -1
              local.set 3
              local.get 0
              local.get 2
              call $fn_134
              local.tee 2
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.eq
              br_if 4 (;@1;)
              local.get 0
              local.get 4
              i32.const 12
              i32.add
              local.get 2
              i32.const 1
              call $fn_331
              br_if 4 (;@1;)
              local.get 4
              i32.load offset=12
              local.set 3
              br 3 (;@2;)
            end
            local.get 0
            local.get 4
            i32.const 12
            i32.add
            local.get 2
            call $fn_128
            if  ;; label = @5
              local.get 0
              local.get 2
              call $fn_19
              br 2 (;@3;)
            end
            i32.const -1
            local.set 3
            local.get 0
            local.get 2
            call $fn_134
            local.tee 2
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 3 (;@1;)
            local.get 0
            local.get 4
            i32.const 8
            i32.add
            local.get 2
            i32.const 0
            call $fn_331
            br_if 3 (;@1;)
            local.get 4
            i32.load offset=8
            local.tee 3
            local.get 4
            i32.load offset=12
            i32.eq
            br_if 2 (;@2;)
          end
          local.get 0
          i32.const 12831
          i32.const 0
          call $fn_50
        end
        i32.const -1
        local.set 3
        br 1 (;@1;)
      end
      local.get 1
      local.get 3
      i32.store
      i32.const 0
      local.set 3
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 3)
  ;; Function 332
  (func $fn_332 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=16
            i32.load offset=56
            local.get 1
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.load offset=8
            local.tee 0
            i32.const 30
            i32.shr_u
            i32.const 1
            i32.sub
            br_table 3 (;@1;) 2 (;@2;) 0 (;@4;) 1 (;@3;)
          end
          i32.const 2
          i32.const 1
          local.get 0
          i32.const 1073741823
          i32.and
          i32.const 1073741823
          i32.eq
          select
          return
        end
        call $fn_46
        unreachable
      end
      i32.const 1
      local.set 2
    end
    local.get 2)
  ;; Function 333
  (func $fn_333 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 5
    global.set 0
    local.get 1
    i32.const 8
    i32.sub
    local.tee 14
    i64.load
    local.set 15
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block (result i64)  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 1
                              i32.const 16
                              i32.sub
                              local.tee 10
                              i64.load
                              local.tee 16
                              i64.const -4294967296
                              i64.and
                              i64.const 30064771072
                              i64.ne
                              br_if 0 (;@13;)
                              local.get 15
                              i64.const 32
                              i64.shr_u
                              local.tee 17
                              i32.wrap_i64
                              i32.const 9
                              i32.add
                              i32.const 16
                              i32.gt_u
                              local.get 17
                              i64.const 7
                              i64.ne
                              i32.or
                              br_if 0 (;@13;)
                              local.get 15
                              i32.wrap_i64
                              local.set 1
                              local.get 16
                              i32.wrap_i64
                              local.set 3
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            local.get 2
                                            i32.const 171
                                            i32.sub
                                            br_table 6 (;@14;) 2 (;@18;) 1 (;@19;) 0 (;@20;)
                                          end
                                          local.get 2
                                          i32.const 158
                                          i32.sub
                                          br_table 3 (;@16;) 2 (;@17;) 12 (;@7;)
                                        end
                                        local.get 1
                                        local.get 3
                                        i32.or
                                        local.set 1
                                        br 14 (;@4;)
                                      end
                                      local.get 1
                                      local.get 3
                                      i32.xor
                                      local.set 1
                                      br 13 (;@4;)
                                    end
                                    local.get 1
                                    i32.const 31
                                    i32.gt_s
                                    br_if 4 (;@12;)
                                    local.get 1
                                    i32.const 0
                                    i32.ge_s
                                    br_if 1 (;@15;)
                                    local.get 1
                                    i32.const -31
                                    i32.lt_u
                                    br_if 4 (;@12;)
                                    i64.const 0
                                    local.get 15
                                    i64.sub
                                    local.set 15
                                    br 11 (;@5;)
                                  end
                                  local.get 1
                                  i32.const 31
                                  i32.gt_s
                                  br_if 3 (;@12;)
                                  local.get 1
                                  i32.const 0
                                  i32.ge_s
                                  br_if 10 (;@5;)
                                  local.get 1
                                  i32.const -31
                                  i32.lt_u
                                  br_if 3 (;@12;)
                                  i32.const 0
                                  local.get 1
                                  i32.sub
                                  local.set 1
                                end
                                local.get 3
                                local.get 1
                                i32.shr_s
                                local.set 1
                                br 10 (;@4;)
                              end
                              local.get 1
                              local.get 3
                              i32.and
                              local.set 1
                              br 9 (;@4;)
                            end
                            local.get 0
                            local.get 16
                            call $fn_110
                            local.tee 16
                            i64.const -4294967296
                            i64.and
                            i64.const 25769803776
                            i64.eq
                            br_if 6 (;@6;)
                            local.get 0
                            local.get 15
                            call $fn_110
                            local.tee 15
                            i64.const -4294967296
                            i64.and
                            i64.const 25769803776
                            i64.eq
                            if  ;; label = @13
                              local.get 16
                              local.set 15
                              br 7 (;@6;)
                            end
                            local.get 16
                            i64.const 32
                            i64.shr_u
                            local.tee 17
                            i64.const 7
                            i64.ne
                            local.get 17
                            i32.wrap_i64
                            i32.const -9
                            i32.ne
                            i32.and
                            br_if 1 (;@11;)
                            local.get 15
                            i64.const 32
                            i64.shr_u
                            local.tee 17
                            i64.const 7
                            i64.eq
                            br_if 0 (;@12;)
                            local.get 17
                            i32.wrap_i64
                            i32.const -9
                            i32.ne
                            br_if 1 (;@11;)
                          end
                          local.get 16
                          i32.wrap_i64
                          local.set 4
                          local.get 16
                          i64.const -4294967296
                          i64.and
                          i64.const 30064771072
                          i64.eq
                          if  ;; label = @12
                            local.get 5
                            local.get 4
                            i32.store offset=32
                            local.get 5
                            i64.const 4294967296
                            i64.store offset=24 align=4
                            local.get 5
                            i32.const 24
                            i32.add
                            local.set 4
                          end
                          local.get 15
                          i32.wrap_i64
                          local.set 3
                          local.get 15
                          i64.const -4294967296
                          i64.and
                          i64.const 30064771072
                          i64.eq
                          if  ;; label = @12
                            local.get 5
                            local.get 3
                            i32.store offset=16
                            local.get 5
                            i64.const 4294967296
                            i64.store offset=8 align=4
                            local.get 5
                            i32.const 8
                            i32.add
                            local.set 3
                          end
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 2
                              i32.const 171
                              i32.sub
                              i32.const 3
                              i32.ge_u
                              if  ;; label = @14
                                local.get 2
                                i32.const 158
                                i32.sub
                                i32.const 2
                                i32.lt_u
                                br_if 1 (;@13;)
                                br 7 (;@7;)
                              end
                              local.get 4
                              i32.const 4
                              i32.add
                              local.get 3
                              i32.const 4
                              i32.add
                              local.get 4
                              i32.load offset=4
                              local.tee 6
                              local.get 3
                              i32.load offset=4
                              local.tee 7
                              i32.lt_u
                              local.tee 8
                              select
                              local.get 6
                              local.get 7
                              local.get 8
                              select
                              local.tee 1
                              i32.const 2
                              i32.shl
                              i32.add
                              i32.load
                              local.get 0
                              local.get 6
                              local.get 7
                              local.get 6
                              local.get 7
                              i32.gt_u
                              select
                              call $fn_89
                              local.tee 13
                              i32.eqz
                              br_if 3 (;@10;)
                              i32.const 31
                              i32.shr_s
                              local.set 9
                              local.get 4
                              i32.const 8
                              i32.add
                              local.tee 4
                              local.get 3
                              i32.const 8
                              i32.add
                              local.tee 3
                              local.get 8
                              select
                              local.set 11
                              local.get 3
                              local.get 4
                              local.get 8
                              select
                              local.set 4
                              i32.const 0
                              local.set 3
                              local.get 1
                              i32.const 0
                              local.get 1
                              i32.const 0
                              i32.gt_s
                              select
                              local.set 12
                              local.get 13
                              i32.const 8
                              i32.add
                              local.set 8
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    local.get 2
                                    i32.const 172
                                    i32.sub
                                    br_table 2 (;@14;) 0 (;@16;) 1 (;@15;)
                                  end
                                  loop  ;; label = @16
                                    local.get 3
                                    local.get 12
                                    i32.eq
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 8
                                      local.get 3
                                      i32.const 2
                                      i32.shl
                                      local.tee 2
                                      i32.add
                                      local.get 2
                                      local.get 11
                                      i32.add
                                      i32.load
                                      local.get 2
                                      local.get 4
                                      i32.add
                                      i32.load
                                      i32.or
                                      i32.store
                                      local.get 3
                                      i32.const 1
                                      i32.add
                                      local.set 3
                                      br 1 (;@16;)
                                    end
                                  end
                                  local.get 6
                                  local.get 7
                                  local.get 6
                                  local.get 7
                                  i32.gt_s
                                  select
                                  local.set 2
                                  loop  ;; label = @16
                                    local.get 1
                                    local.get 2
                                    i32.eq
                                    br_if 4 (;@12;)
                                    local.get 8
                                    local.get 1
                                    i32.const 2
                                    i32.shl
                                    local.tee 3
                                    i32.add
                                    local.get 3
                                    local.get 4
                                    i32.add
                                    i32.load
                                    local.get 9
                                    i32.or
                                    i32.store
                                    local.get 1
                                    i32.const 1
                                    i32.add
                                    local.set 1
                                    br 0 (;@16;)
                                  end
                                  unreachable
                                end
                                loop  ;; label = @15
                                  local.get 3
                                  local.get 12
                                  i32.eq
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 8
                                    local.get 3
                                    i32.const 2
                                    i32.shl
                                    local.tee 2
                                    i32.add
                                    local.get 2
                                    local.get 11
                                    i32.add
                                    i32.load
                                    local.get 2
                                    local.get 4
                                    i32.add
                                    i32.load
                                    i32.and
                                    i32.store
                                    local.get 3
                                    i32.const 1
                                    i32.add
                                    local.set 3
                                    br 1 (;@15;)
                                  end
                                end
                                local.get 6
                                local.get 7
                                local.get 6
                                local.get 7
                                i32.gt_s
                                select
                                local.set 2
                                loop  ;; label = @15
                                  local.get 1
                                  local.get 2
                                  i32.eq
                                  br_if 3 (;@12;)
                                  local.get 8
                                  local.get 1
                                  i32.const 2
                                  i32.shl
                                  local.tee 3
                                  i32.add
                                  local.get 3
                                  local.get 4
                                  i32.add
                                  i32.load
                                  local.get 9
                                  i32.and
                                  i32.store
                                  local.get 1
                                  i32.const 1
                                  i32.add
                                  local.set 1
                                  br 0 (;@15;)
                                end
                                unreachable
                              end
                              loop  ;; label = @14
                                local.get 3
                                local.get 12
                                i32.eq
                                i32.eqz
                                if  ;; label = @15
                                  local.get 8
                                  local.get 3
                                  i32.const 2
                                  i32.shl
                                  local.tee 2
                                  i32.add
                                  local.get 2
                                  local.get 11
                                  i32.add
                                  i32.load
                                  local.get 2
                                  local.get 4
                                  i32.add
                                  i32.load
                                  i32.xor
                                  i32.store
                                  local.get 3
                                  i32.const 1
                                  i32.add
                                  local.set 3
                                  br 1 (;@14;)
                                end
                              end
                              local.get 6
                              local.get 7
                              local.get 6
                              local.get 7
                              i32.gt_s
                              select
                              local.set 2
                              loop  ;; label = @14
                                local.get 1
                                local.get 2
                                i32.eq
                                br_if 2 (;@12;)
                                local.get 8
                                local.get 1
                                i32.const 2
                                i32.shl
                                local.tee 3
                                i32.add
                                local.get 3
                                local.get 4
                                i32.add
                                i32.load
                                local.get 9
                                i32.xor
                                i32.store
                                local.get 1
                                i32.const 1
                                i32.add
                                local.set 1
                                br 0 (;@14;)
                              end
                              unreachable
                            end
                            i32.const 0
                            i32.const -2147483647
                            block (result i32)  ;; label = @13
                              local.get 3
                              i32.load offset=4
                              local.tee 1
                              i32.const 1
                              i32.eq
                              if  ;; label = @14
                                local.get 3
                                i32.load offset=8
                                br 1 (;@13;)
                              end
                              local.get 3
                              i32.const 4
                              i32.add
                              local.get 1
                              i32.const 2
                              i32.shl
                              i32.add
                              i32.load
                              i32.const 31
                              i32.shr_s
                              i32.const 2147483647
                              i32.xor
                            end
                            local.tee 1
                            local.get 1
                            i32.const -2147483647
                            i32.le_s
                            select
                            local.tee 1
                            i32.sub
                            local.get 1
                            local.get 2
                            i32.const 159
                            i32.eq
                            select
                            local.tee 1
                            i32.const 0
                            i32.ge_s
                            if  ;; label = @13
                              local.get 0
                              local.get 4
                              local.get 1
                              call $fn_716
                              local.set 1
                              br 4 (;@9;)
                            end
                            local.get 4
                            i32.const 4
                            i32.add
                            local.get 4
                            i32.load offset=4
                            local.tee 3
                            i32.const 2
                            i32.shl
                            i32.add
                            i32.load
                            i32.const 31
                            i32.shr_s
                            local.set 7
                            i32.const 0
                            local.get 1
                            i32.sub
                            local.tee 8
                            i32.const 5
                            i32.shr_u
                            local.tee 2
                            local.get 3
                            i32.ge_u
                            if  ;; label = @13
                              local.get 0
                              local.get 7
                              call $fn_215
                              local.set 1
                              br 4 (;@9;)
                            end
                            local.get 0
                            local.get 3
                            local.get 2
                            i32.sub
                            local.tee 6
                            call $fn_89
                            local.tee 1
                            i32.eqz
                            br_if 2 (;@10;)
                            local.get 8
                            i32.const 31
                            i32.and
                            local.tee 3
                            i32.eqz
                            if  ;; label = @13
                              i32.const 0
                              local.set 3
                              local.get 6
                              i32.const 0
                              local.get 6
                              i32.const 0
                              i32.gt_s
                              select
                              local.set 6
                              local.get 1
                              i32.const 8
                              i32.add
                              local.set 7
                              local.get 4
                              local.get 2
                              i32.const 2
                              i32.shl
                              i32.add
                              i32.const 8
                              i32.add
                              local.set 2
                              loop  ;; label = @14
                                local.get 3
                                local.get 6
                                i32.eq
                                br_if 5 (;@9;)
                                local.get 7
                                local.get 3
                                i32.const 2
                                i32.shl
                                local.tee 4
                                i32.add
                                local.get 2
                                local.get 4
                                i32.add
                                i32.load
                                i32.store
                                local.get 3
                                i32.const 1
                                i32.add
                                local.set 3
                                br 0 (;@14;)
                              end
                              unreachable
                            end
                            local.get 1
                            i32.const 8
                            i32.add
                            local.get 4
                            local.get 2
                            i32.const 2
                            i32.shl
                            i32.add
                            i32.const 8
                            i32.add
                            local.get 6
                            local.get 3
                            local.get 7
                            call $fn_715
                            local.get 0
                            local.get 1
                            call $fn_251
                            local.set 1
                            br 3 (;@9;)
                          end
                          local.get 0
                          local.get 13
                          call $fn_251
                          local.set 1
                          br 2 (;@9;)
                        end
                        local.get 0
                        local.get 5
                        i32.const 44
                        i32.add
                        local.get 16
                        call $fn_158
                        br_if 4 (;@6;)
                        local.get 0
                        local.get 5
                        i32.const 40
                        i32.add
                        local.get 15
                        call $fn_158
                        br_if 7 (;@3;)
                        block (result i32)  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    local.get 2
                                    i32.const 171
                                    i32.sub
                                    br_table 1 (;@15;) 3 (;@13;) 2 (;@14;) 0 (;@16;)
                                  end
                                  block  ;; label = @16
                                    local.get 2
                                    i32.const 158
                                    i32.sub
                                    br_table 4 (;@12;) 0 (;@16;) 9 (;@7;)
                                  end
                                  local.get 5
                                  i32.load offset=44
                                  local.get 5
                                  i32.load offset=40
                                  i32.shr_s
                                  br 4 (;@11;)
                                end
                                local.get 5
                                i32.load offset=40
                                local.get 5
                                i32.load offset=44
                                i32.and
                                br 3 (;@11;)
                              end
                              local.get 5
                              i32.load offset=40
                              local.get 5
                              i32.load offset=44
                              i32.or
                              br 2 (;@11;)
                            end
                            local.get 5
                            i32.load offset=40
                            local.get 5
                            i32.load offset=44
                            i32.xor
                            br 1 (;@11;)
                          end
                          local.get 5
                          i32.load offset=44
                          local.get 5
                          i32.load offset=40
                          i32.shl
                        end
                        i64.extend_i32_u
                        br 2 (;@8;)
                      end
                      i32.const 0
                      local.set 1
                    end
                    local.get 0
                    local.get 16
                    call $fn_19
                    local.get 0
                    local.get 15
                    call $fn_19
                    local.get 1
                    i32.eqz
                    br_if 5 (;@3;)
                    local.get 0
                    local.get 1
                    call $fn_194
                  end
                  local.set 15
                  local.get 10
                  local.get 15
                  i64.store
                  br 5 (;@2;)
                end
                call $fn_46
                unreachable
              end
              local.get 0
              local.get 15
              call $fn_19
              br 2 (;@3;)
            end
            local.get 16
            i64.extend32_s
            local.get 15
            i64.shl
            local.tee 15
            i64.const 2147483648
            i64.add
            i64.const 4294967295
            i64.le_u
            if  ;; label = @5
              local.get 15
              i32.wrap_i64
              local.set 1
              br 1 (;@4;)
            end
            local.get 0
            local.get 15
            call $fn_518
            local.tee 0
            i32.eqz
            br_if 1 (;@3;)
            local.get 10
            local.get 0
            i64.extend_i32_u
            i64.const -38654705664
            i64.or
            i64.store
            br 2 (;@2;)
          end
          local.get 10
          local.get 1
          i64.extend_i32_u
          i64.const 30064771072
          i64.or
          i64.store
          br 1 (;@2;)
        end
        local.get 10
        i64.const 12884901888
        i64.store
        local.get 14
        i64.const 12884901888
        i64.store
        i32.const -1
        br 1 (;@1;)
      end
      i32.const 0
    end
    local.get 5
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 334
  (func $fn_334 (type 7) (param i32 i64) (result i64)
    (local i64)
    local.get 0
    local.get 1
    call $fn_220
    local.get 0
    local.get 1
    call $fn_19)
  ;; Function 335
  (func $fn_335 (type 19) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i64)
    local.get 0
    i32.load offset=16
    local.set 5
    local.get 0
    local.get 2
    i32.const 3
    i32.shl
    i32.const 24
    i32.add
    call $fn_39
    local.tee 4
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.const 1
      i32.add
      i32.store
      local.get 4
      local.get 2
      i32.store offset=16
      local.get 4
      local.get 1
      i32.store offset=12
      local.get 4
      local.get 0
      i32.store offset=8
      local.get 4
      i32.const 24
      i32.add
      local.set 1
      i32.const 0
      local.set 0
      loop  ;; label = @2
        local.get 0
        local.get 2
        i32.ne
        if  ;; label = @3
          local.get 3
          local.get 0
          i32.const 3
          i32.shl
          local.tee 6
          i32.add
          i64.load
          local.tee 8
          i64.const -38654705664
          i64.ge_u
          if  ;; label = @4
            local.get 8
            i32.wrap_i64
            local.tee 7
            local.get 7
            i32.load
            i32.const 1
            i32.add
            i32.store
          end
          local.get 1
          local.get 6
          i32.add
          local.get 8
          i64.store
          local.get 0
          i32.const 1
          i32.add
          local.set 0
          br 1 (;@2;)
        end
      end
      local.get 5
      i32.load offset=168
      local.tee 0
      local.get 4
      i32.store offset=4
      local.get 4
      local.get 5
      i32.const 168
      i32.add
      i32.store offset=4
      local.get 4
      local.get 0
      i32.store
      local.get 5
      local.get 4
      i32.store offset=168
    end)
  ;; Function 336
  ;; Initial table slot: 363
  (func $fn_336 (type 12) (param f64) (result f64)
    (local i64 i64 f64 f64 f64 i32 i32)
    block  ;; label = @1
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 0
          i64.reinterpret_f64
          local.tee 1
          i64.const 4503599627370495
          i64.le_s
          if  ;; label = @4
            local.get 0
            f64.const 0x0p+0 (;=0;)
            f64.eq
            if  ;; label = @5
              f64.const -inf (;=-inf;)
              return
            end
            local.get 1
            i64.const 0
            i64.ge_s
            br_if 1 (;@3;)
            local.get 0
            local.get 0
            f64.sub
            f64.const 0x0p+0 (;=0;)
            f64.div
            return
          end
          local.get 1
          i64.const 9218868437227405311
          i64.gt_u
          br_if 2 (;@1;)
          i32.const -1023
          local.set 6
          local.get 1
          i64.const 32
          i64.shr_u
          local.tee 2
          i64.const 1072693248
          i64.ne
          if  ;; label = @4
            local.get 2
            i32.wrap_i64
            br 2 (;@2;)
          end
          i32.const 1072693248
          local.get 1
          i32.wrap_i64
          br_if 1 (;@2;)
          drop
          f64.const 0x0p+0 (;=0;)
          return
        end
        i32.const -1077
        local.set 6
        local.get 0
        f64.const 0x1p+54 (;=1.80144e+16;)
        f64.mul
        i64.reinterpret_f64
        local.tee 1
        i64.const 32
        i64.shr_u
        i32.wrap_i64
      end
      i32.const 614242
      i32.add
      local.tee 7
      i32.const 20
      i32.shr_u
      local.get 6
      i32.add
      f64.convert_i32_s
      local.tee 4
      f64.const 0x1.62e42feep-1 (;=0.693147;)
      f64.mul
      local.get 1
      i64.const 4294967295
      i64.and
      local.get 7
      i32.const 1048575
      i32.and
      i32.const 1072079006
      i32.add
      i64.extend_i32_u
      i64.const 32
      i64.shl
      i64.or
      f64.reinterpret_i64
      f64.const -0x1p+0 (;=-1;)
      f64.add
      local.tee 0
      local.get 0
      local.get 0
      f64.const 0x1p+1 (;=2;)
      f64.add
      f64.div
      local.tee 3
      local.get 0
      local.get 0
      f64.const 0x1p-1 (;=0.5;)
      f64.mul
      f64.mul
      local.tee 5
      local.get 3
      local.get 3
      f64.mul
      local.tee 3
      local.get 3
      f64.mul
      local.tee 0
      local.get 0
      local.get 0
      f64.const 0x1.39a09d078c69fp-3 (;=0.153138;)
      f64.mul
      f64.const 0x1.c71c51d8e78afp-3 (;=0.222222;)
      f64.add
      f64.mul
      f64.const 0x1.999999997fa04p-2 (;=0.4;)
      f64.add
      f64.mul
      local.get 3
      local.get 0
      local.get 0
      local.get 0
      f64.const 0x1.2f112df3e5244p-3 (;=0.147982;)
      f64.mul
      f64.const 0x1.7466496cb03dep-3 (;=0.181836;)
      f64.add
      f64.mul
      f64.const 0x1.2492494229359p-2 (;=0.285714;)
      f64.add
      f64.mul
      f64.const 0x1.5555555555593p-1 (;=0.666667;)
      f64.add
      f64.mul
      f64.add
      f64.add
      f64.mul
      local.get 4
      f64.const 0x1.a39ef35793c76p-33 (;=1.90821e-10;)
      f64.mul
      f64.add
      local.get 5
      f64.sub
      f64.add
      f64.add
      local.set 0
    end
    local.get 0)
  ;; Function 337
  (func $fn_337 (type 6) (param i32 i32 i32)
    local.get 0
    local.get 1
    local.get 2
    i32.const 2
    call $fn_351)
  ;; Function 338
  (func $fn_338 (type 27) (param i32 i64 i64 i32 i32) (result i64)
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    i32.const 2
    call $fn_536)
  ;; Function 339
  (func $fn_339 (type 22) (param i32 i32 i32) (result i64)
    (local i64 i64 i32 i32 i32 i32)
    i64.const 25769803776
    local.set 3
    local.get 0
    call $fn_66
    local.tee 4
    i64.const 25769803776
    i64.ne
    if (result i64)  ;; label = @1
      local.get 1
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 0
        local.get 4
        i32.wrap_i64
        local.tee 6
        local.get 1
        call $fn_281
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 0
          local.get 4
          call $fn_19
          i64.const 25769803776
          return
        end
        local.get 6
        local.get 1
        i32.store offset=40
        loop  ;; label = @3
          local.get 1
          local.get 5
          i32.ne
          if  ;; label = @4
            local.get 2
            local.get 5
            i32.const 3
            i32.shl
            local.tee 7
            i32.add
            i64.load
            local.tee 3
            i64.const -38654705664
            i64.ge_u
            if  ;; label = @5
              local.get 3
              i32.wrap_i64
              local.tee 8
              local.get 8
              i32.load
              i32.const 1
              i32.add
              i32.store
            end
            local.get 6
            i32.load offset=36
            local.get 7
            i32.add
            local.get 3
            i64.store
            local.get 5
            i32.const 1
            i32.add
            local.set 5
            br 1 (;@3;)
          end
        end
        local.get 0
        local.get 6
        i32.load offset=24
        local.get 1
        i64.extend_i32_u
        call $fn_33
      end
      local.get 4
    else
      i64.const 25769803776
    end)
  ;; Function 340
  (func $fn_340 (type 0) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 0
    i32.load offset=16
    local.get 2
    i32.const 16
    i32.add
    local.get 1
    call $fn_133
    i32.store
    local.get 0
    i32.const 18188
    local.get 2
    call $fn_337
    local.get 2
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 341
  (func $fn_341 (type 13) (param i32 i32) (result i64)
    (local i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block (result i64)  ;; label = @1
      local.get 1
      i32.const 255
      i32.le_u
      if  ;; label = @2
        local.get 2
        local.get 1
        i32.store8 offset=15
        local.get 0
        local.get 2
        i32.const 15
        i32.add
        i32.const 1
        call $fn_117
        br 1 (;@1;)
      end
      local.get 2
      local.get 1
      i32.store16 offset=12
      local.get 0
      local.get 2
      i32.const 12
      i32.add
      i32.const 1
      call $fn_396
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 342
  (func $fn_342 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    local.get 1
    i32.load offset=4
    local.tee 4
    local.get 2
    i32.load offset=4
    local.tee 6
    local.get 4
    local.get 6
    i32.gt_s
    select
    local.tee 10
    call $fn_89
    local.tee 11
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 2
    i32.const 4
    i32.add
    local.set 7
    local.get 1
    i32.const 4
    i32.add
    local.set 8
    local.get 4
    local.get 6
    local.get 4
    local.get 6
    i32.lt_s
    select
    local.tee 4
    i32.const 0
    local.get 4
    i32.const 0
    i32.gt_s
    select
    local.set 13
    local.get 11
    i32.const 8
    i32.add
    local.set 6
    i32.const 0
    local.get 3
    i32.sub
    local.set 9
    local.get 2
    i32.const 8
    i32.add
    local.set 2
    local.get 1
    i32.const 8
    i32.add
    local.set 12
    loop  ;; label = @1
      local.get 5
      local.get 13
      i32.eq
      i32.eqz
      if  ;; label = @2
        local.get 6
        local.get 5
        i32.const 2
        i32.shl
        local.tee 1
        i32.add
        local.get 3
        local.get 1
        local.get 2
        i32.add
        i32.load
        local.get 9
        i32.xor
        local.tee 3
        local.get 1
        local.get 12
        i32.add
        i32.load
        i32.add
        local.tee 1
        i32.add
        local.tee 14
        i32.store
        local.get 1
        local.get 3
        i32.lt_u
        local.get 1
        local.get 14
        i32.gt_u
        i32.or
        local.set 3
        local.get 5
        i32.const 1
        i32.add
        local.set 5
        br 1 (;@1;)
      end
    end
    local.get 8
    local.get 8
    i32.load
    local.tee 5
    i32.const 2
    i32.shl
    i32.add
    i32.load
    i32.const 31
    i32.shr_s
    local.set 1
    local.get 7
    local.get 7
    i32.load
    local.tee 8
    i32.const 2
    i32.shl
    i32.add
    i32.load
    i32.const 31
    i32.shr_s
    local.get 9
    i32.xor
    local.set 7
    block  ;; label = @1
      local.get 5
      local.get 8
      i32.gt_u
      if  ;; label = @2
        loop  ;; label = @3
          local.get 4
          local.get 10
          i32.eq
          br_if 2 (;@1;)
          local.get 6
          local.get 4
          i32.const 2
          i32.shl
          local.tee 2
          i32.add
          local.get 3
          local.get 2
          local.get 12
          i32.add
          i32.load
          local.tee 3
          local.get 7
          i32.add
          local.tee 2
          i32.add
          local.tee 5
          i32.store
          local.get 2
          local.get 3
          i32.lt_u
          local.get 2
          local.get 5
          i32.gt_u
          i32.or
          local.set 3
          local.get 4
          i32.const 1
          i32.add
          local.set 4
          br 0 (;@3;)
        end
        unreachable
      end
      local.get 5
      local.get 8
      i32.ge_u
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 4
        local.get 10
        i32.eq
        br_if 1 (;@1;)
        local.get 6
        local.get 4
        i32.const 2
        i32.shl
        local.tee 5
        i32.add
        local.get 3
        local.get 1
        local.get 2
        local.get 5
        i32.add
        i32.load
        local.get 9
        i32.xor
        i32.add
        local.tee 3
        i32.add
        local.tee 5
        i32.store
        local.get 1
        local.get 3
        i32.gt_u
        local.get 3
        local.get 5
        i32.gt_u
        i32.or
        local.set 3
        local.get 4
        i32.const 1
        i32.add
        local.set 4
        br 0 (;@2;)
      end
      unreachable
    end
    local.get 0
    local.get 11
    local.get 1
    local.get 7
    i32.add
    local.get 3
    i32.add
    call $fn_756)
  ;; Function 343
  ;; Direct call path from QTS_Dump
  ;; Direct callers in the API: QTS_Dump
  (func $via_QTS_Dump_343 (type 66) (param i32 i64 i64 i32)
    (local i64)
    block  ;; label = @1
      local.get 0
      local.get 1
      local.get 0
      local.get 3
      call $fn_139
      local.tee 3
      local.get 1
      i32.const 0
      call $fn_24
      local.tee 4
      i64.const -4294967296
      i64.and
      i64.const 12884901888
      i64.eq
      if  ;; label = @2
        local.get 0
        local.get 2
        local.get 3
        local.get 2
        i32.const 0
        call $fn_24
        local.tee 2
        i64.const -4294967296
        i64.and
        local.tee 4
        i64.const 12884901888
        i64.eq
        local.get 4
        i64.const 25769803776
        i64.eq
        i32.or
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        local.get 3
        local.get 2
        call $fn_752
        br 1 (;@1;)
      end
      local.get 0
      local.get 4
      call $fn_19
    end
    local.get 0
    local.get 3
    call $fn_25)
  ;; Function 344
  (func $fn_344 (type 6) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        i32.const 0
        local.get 1
        i32.sub
        local.tee 2
        i32.const 5
        i32.shr_u
        local.set 1
        local.get 2
        i32.const 31
        i32.and
        local.tee 3
        if  ;; label = @3
          local.get 0
          i32.const 4
          i32.add
          local.tee 2
          local.get 2
          local.get 0
          i32.load
          local.get 3
          call $fn_816
          local.set 3
          local.get 2
          local.get 0
          i32.load
          i32.const 2
          i32.shl
          i32.add
          local.get 3
          i32.store
          local.get 0
          local.get 0
          i32.load
          i32.const 1
          i32.add
          i32.store
          local.get 0
          call $fn_359
        end
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load
        local.set 2
        loop  ;; label = @3
          local.get 2
          i32.const 0
          i32.le_s
          if  ;; label = @4
            local.get 0
            i32.const 4
            i32.add
            local.set 3
            i32.const 0
            local.set 2
            loop  ;; label = @5
              local.get 1
              local.get 2
              i32.eq
              i32.eqz
              if  ;; label = @6
                local.get 3
                local.get 2
                i32.const 2
                i32.shl
                i32.add
                i32.const 0
                i32.store
                local.get 2
                i32.const 1
                i32.add
                local.set 2
                br 1 (;@5;)
              end
            end
            local.get 0
            local.get 0
            i32.load
            local.get 1
            i32.add
            i32.store
            return
          else
            local.get 0
            local.get 2
            i32.const 2
            i32.shl
            i32.add
            local.tee 3
            local.get 1
            i32.const 2
            i32.shl
            i32.add
            local.get 3
            i32.load
            i32.store
            local.get 2
            i32.const 1
            i32.sub
            local.set 2
            br 1 (;@3;)
          end
          unreachable
        end
        unreachable
      end
      block  ;; label = @2
        local.get 2
        i32.const 1
        i32.gt_u
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.const 1
        i32.sub
        local.tee 5
        call $fn_815
        i32.eqz
        br_if 0 (;@2;)
        i32.const 1
        local.set 4
        local.get 2
        i32.const 1
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        i32.const 1
        i32.eq
        if  ;; label = @3
          i32.const 0
          local.set 4
          local.get 0
          i32.load
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=4
          i32.const 1
          i32.shr_u
          i32.const 1
          i32.and
          local.set 4
          br 1 (;@2;)
        end
        i32.const 0
        local.set 2
        local.get 5
        i32.const 5
        i32.shr_u
        local.tee 4
        local.get 0
        i32.load
        local.tee 6
        local.get 4
        local.get 6
        i32.lt_s
        select
        local.tee 3
        i32.const 0
        local.get 3
        i32.const 0
        i32.gt_s
        select
        local.set 8
        local.get 0
        i32.const 4
        i32.add
        local.set 7
        i32.const 0
        local.set 3
        loop  ;; label = @3
          local.get 2
          local.get 8
          i32.eq
          i32.eqz
          if  ;; label = @4
            local.get 7
            local.get 2
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.get 3
            i32.or
            local.set 3
            local.get 2
            i32.const 1
            i32.add
            local.set 2
            br 1 (;@3;)
          end
        end
        local.get 4
        local.get 6
        i32.lt_s
        if  ;; label = @3
          local.get 7
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.const -1
          local.get 5
          i32.shl
          i32.const -1
          i32.xor
          i32.and
          local.get 3
          i32.or
          local.set 3
        end
        i32.const 1
        local.set 4
        local.get 3
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        call $fn_815
        local.set 4
      end
      local.get 0
      i32.load
      local.tee 2
      local.get 1
      i32.const 5
      i32.shr_u
      local.tee 5
      i32.le_s
      if  ;; label = @2
        local.get 0
        local.get 4
        i32.store offset=4
        local.get 0
        i32.const 1
        i32.store
        return
      end
      local.get 1
      i32.const 31
      i32.and
      block  ;; label = @2
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        local.get 5
        i32.sub
        local.tee 2
        i32.store
        local.get 0
        i32.const 4
        i32.add
        local.set 7
        i32.const 0
        local.set 3
        loop  ;; label = @3
          local.get 2
          local.get 3
          i32.eq
          br_if 1 (;@2;)
          local.get 7
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          local.tee 8
          local.get 8
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.store
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          br 0 (;@3;)
        end
        unreachable
      end
      if  ;; label = @2
        i32.const 0
        local.set 3
        loop  ;; label = @3
          local.get 2
          i32.const 0
          i32.le_s
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 2
            i32.const 2
            i32.shl
            i32.add
            local.tee 5
            local.get 3
            i32.const 1
            i32.shl
            local.get 1
            i32.const -1
            i32.xor
            i32.shl
            local.get 5
            i32.load
            local.tee 3
            local.get 1
            i32.shr_u
            i32.or
            i32.store
            local.get 2
            i32.const 1
            i32.sub
            local.set 2
            br 1 (;@3;)
          end
        end
        local.get 0
        call $fn_359
      end
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 4
      i32.add
      local.set 4
      local.get 0
      i32.load
      local.set 1
      i32.const 0
      local.set 3
      i32.const 0
      local.set 2
      loop  ;; label = @2
        local.get 3
        i32.const 1
        i32.and
        local.get 1
        local.get 2
        i32.le_u
        i32.or
        i32.eqz
        if  ;; label = @3
          local.get 4
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          local.tee 3
          local.get 3
          i32.load
          i32.const 1
          i32.add
          local.tee 3
          i32.store
          local.get 2
          i32.const 1
          i32.add
          local.set 2
          local.get 3
          i32.const 0
          i32.ne
          local.set 3
          br 1 (;@2;)
        end
      end
      local.get 3
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.const 1
      i32.add
      i32.store
      local.get 4
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      i32.const 1
      i32.store
    end)
  ;; Function 345
  (func $fn_345 (type 17) (param i32 i64 i32) (result i64)
    (local i32)
    local.get 1
    i64.const -38654705664
    i64.ge_u
    if  ;; label = @1
      local.get 1
      i32.wrap_i64
      local.tee 3
      local.get 3
      i32.load
      i32.const 1
      i32.add
      i32.store
    end
    local.get 0
    local.get 1
    local.get 2
    call $fn_181)
  ;; Function 346
  (func $fn_346 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 1
    local.set 3
    block  ;; label = @1
      loop  ;; label = @2
        local.get 2
        local.get 3
        i32.le_u
        local.get 4
        i32.const 4
        i32.gt_u
        i32.or
        br_if 1 (;@1;)
        local.get 3
        i32.load8_s
        local.tee 6
        i32.const 127
        i32.and
        local.get 4
        i32.const 7
        i32.mul
        i32.shl
        local.get 5
        i32.or
        local.set 5
        local.get 4
        i32.const 1
        i32.add
        local.set 4
        local.get 3
        i32.const 1
        i32.add
        local.set 3
        local.get 6
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
      end
      local.get 0
      local.get 5
      i32.store
      local.get 3
      local.get 1
      i32.sub
      return
    end
    local.get 0
    i32.const 0
    i32.store
    i32.const -1)
  ;; Function 347
  (func $fn_347 (type 0) (param i32 i32)
    local.get 1
    if  ;; label = @1
      local.get 0
      local.get 1
      call $fn_284
    end)
  ;; Function 348
  (func $fn_348 (type 84) (param i32 i64 i32 i32 i32 i32)
    (local i32 i32 i64)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 1
      i64.const -4294967296
      i64.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      local.set 7
      local.get 6
      i64.const 0
      i64.store offset=96
      local.get 6
      i64.const 0
      i64.store offset=88
      local.get 6
      local.get 7
      i32.store offset=108
      local.get 6
      i32.const 52
      i32.store offset=104
      local.get 2
      if (result i32)  ;; label = @2
        local.get 6
        local.get 2
        i32.store offset=80
        local.get 6
        i32.const 88
        i32.add
        local.tee 7
        i32.const 8536
        local.get 6
        i32.const 80
        i32.add
        call $fn_253
        local.get 3
        i32.const -1
        i32.ne
        if  ;; label = @3
          local.get 6
          local.get 4
          i32.store offset=68
          local.get 6
          local.get 3
          i32.store offset=64
          local.get 7
          i32.const 18463
          local.get 6
          i32.const -64
          i32.sub
          call $fn_253
        end
        local.get 6
        i32.const 88
        i32.add
        i32.const 10
        call $fn_21
        local.get 0
        local.get 2
        call $fn_297
        local.tee 8
        i64.const 25769803776
        i64.eq
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        i32.const 51
        local.get 8
        i32.const 3
        call $fn_30
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        i32.const 52
        local.get 3
        i64.extend_i32_u
        i32.const 3
        call $fn_30
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        i32.const 53
        local.get 4
        i64.extend_i32_u
        i32.const 3
        call $fn_30
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=16
      else
        local.get 7
      end
      i32.const 148
      i32.add
      local.set 2
      local.get 5
      i32.eqz
      local.set 3
      loop  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.load8_u offset=36
          i32.const 8
          i32.and
          br_if 0 (;@3;)
          local.get 3
          i32.const 1
          i32.and
          i32.const 1
          local.set 3
          i32.eqz
          br_if 1 (;@2;)
          block  ;; label = @4
            local.get 0
            local.get 2
            i64.load offset=8
            call $fn_769
            local.tee 3
            i32.eqz
            if  ;; label = @5
              local.get 6
              i32.const 21353
              i32.store offset=32
              local.get 6
              i32.const 88
              i32.add
              i32.const 8536
              local.get 6
              i32.const 32
              i32.add
              call $fn_253
              br 1 (;@4;)
            end
            local.get 6
            local.get 3
            i32.const 21353
            local.get 3
            i32.load8_u
            select
            i32.store offset=48
            local.get 6
            i32.const 88
            i32.add
            i32.const 8536
            local.get 6
            i32.const 48
            i32.add
            call $fn_253
            local.get 0
            local.get 3
            call $fn_81
          end
          block  ;; label = @4
            local.get 2
            i32.load offset=8
            local.tee 3
            i32.load16_u offset=6
            call $fn_255
            if  ;; label = @5
              local.get 3
              i32.load offset=32
              local.tee 3
              i32.load8_u offset=18
              i32.const 4
              i32.and
              i32.eqz
              br_if 1 (;@4;)
              local.get 3
              local.get 2
              i32.load offset=28
              local.get 3
              i32.load offset=20
              i32.const -1
              i32.xor
              i32.add
              local.get 6
              i32.const 84
              i32.add
              call $fn_768
              local.set 4
              local.get 6
              local.get 0
              local.get 3
              i32.load offset=68
              call $fn_550
              local.tee 3
              i32.const 21372
              local.get 3
              select
              i32.store offset=16
              local.get 6
              i32.const 88
              i32.add
              local.tee 5
              i32.const 8517
              local.get 6
              i32.const 16
              i32.add
              call $fn_253
              local.get 0
              local.get 3
              call $fn_81
              local.get 4
              if  ;; label = @6
                local.get 6
                local.get 4
                i32.store
                local.get 6
                local.get 6
                i32.load offset=84
                i32.store offset=4
                local.get 5
                i32.const 18463
                local.get 6
                call $fn_253
              end
              local.get 6
              i32.const 88
              i32.add
              i32.const 41
              call $fn_21
              br 1 (;@4;)
            end
            local.get 6
            i32.const 88
            i32.add
            i32.const 22771
            i32.const 0
            call $fn_253
          end
          local.get 6
          i32.const 88
          i32.add
          i32.const 10
          call $fn_21
          i32.const 1
          local.set 3
          br 1 (;@2;)
        end
      end
      local.get 6
      i32.const 88
      i32.add
      i32.const 0
      call $fn_21
      i64.const 8589934592
      local.set 8
      local.get 6
      i32.load offset=88
      local.set 2
      local.get 6
      i32.load offset=100
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 2
        call $fn_297
        local.set 8
      end
      local.get 2
      if  ;; label = @2
        local.get 6
        i32.load offset=108
        local.get 2
        i32.const 0
        local.get 6
        i32.load offset=104
        call_indirect (type 1)
        drop
      end
      local.get 0
      local.get 1
      i32.const 57
      local.get 8
      i32.const 3
      call $fn_30
      drop
    end
    local.get 6
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 349
  (func $fn_349 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 160
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 0
    local.get 4
    i32.const 158
    i32.add
    local.get 1
    select
    local.tee 0
    i32.store offset=148
    local.get 4
    local.get 1
    local.get 1
    i32.const 0
    i32.ne
    i32.sub
    i32.store offset=152
    local.get 4
    i32.const 0
    i32.const 144
    memory.fill
    local.get 4
    i32.const -1
    i32.store offset=76
    local.get 4
    i32.const 53
    i32.store offset=36
    local.get 4
    i32.const -1
    i32.store offset=80
    local.get 4
    local.get 4
    i32.const 159
    i32.add
    i32.store offset=44
    local.get 4
    local.get 4
    i32.const 148
    i32.add
    i32.store offset=84
    local.get 0
    i32.const 0
    i32.store8
    local.get 4
    local.get 2
    local.get 3
    i32.const 96
    i32.const 97
    call $fn_559
    local.get 4
    i32.const 160
    i32.add
    global.set 0)
  ;; Function 350
  (func $fn_350 (type 67) (param f64 i32) (result f64)
    block  ;; label = @1
      local.get 1
      i32.const 1024
      i32.ge_s
      if  ;; label = @2
        local.get 0
        f64.const 0x1p+1023 (;=8.98847e+307;)
        f64.mul
        local.set 0
        local.get 1
        i32.const 2047
        i32.lt_u
        if  ;; label = @3
          local.get 1
          i32.const 1023
          i32.sub
          local.set 1
          br 2 (;@1;)
        end
        local.get 0
        f64.const 0x1p+1023 (;=8.98847e+307;)
        f64.mul
        local.set 0
        i32.const 3069
        local.get 1
        local.get 1
        i32.const 3069
        i32.ge_u
        select
        i32.const 2046
        i32.sub
        local.set 1
        br 1 (;@1;)
      end
      local.get 1
      i32.const -1023
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      f64.const 0x1p-969 (;=2.00417e-292;)
      f64.mul
      local.set 0
      local.get 1
      i32.const -1992
      i32.gt_u
      if  ;; label = @2
        local.get 1
        i32.const 969
        i32.add
        local.set 1
        br 1 (;@1;)
      end
      local.get 0
      f64.const 0x1p-969 (;=2.00417e-292;)
      f64.mul
      local.set 0
      i32.const -2960
      local.get 1
      local.get 1
      i32.const -2960
      i32.le_u
      select
      i32.const 1938
      i32.add
      local.set 1
    end
    local.get 0
    local.get 1
    i32.const 1023
    i32.add
    i64.extend_i32_u
    i64.const 52
    i64.shl
    f64.reinterpret_i64
    f64.mul)
  ;; Function 351
  (func $fn_351 (type 19) (param i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 2
    i32.store offset=12
    local.get 0
    local.get 3
    local.get 1
    local.get 2
    call $fn_551
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 352
  (func $fn_352 (type 68) (param f64 f64 i32) (result f64)
    (local f64 f64 f64)
    local.get 0
    local.get 0
    f64.mul
    local.tee 3
    local.get 3
    local.get 3
    f64.mul
    f64.mul
    local.get 3
    f64.const 0x1.5d93a5acfd57cp-33 (;=1.58969e-10;)
    f64.mul
    f64.const -0x1.ae5e68a2b9cebp-26 (;=-2.50508e-08;)
    f64.add
    f64.mul
    local.get 3
    local.get 3
    f64.const 0x1.71de357b1fe7dp-19 (;=2.75573e-06;)
    f64.mul
    f64.const -0x1.a01a019c161d5p-13 (;=-0.000198413;)
    f64.add
    f64.mul
    f64.const 0x1.111111110f8a6p-7 (;=0.00833333;)
    f64.add
    f64.add
    local.set 5
    local.get 0
    local.get 3
    f64.mul
    local.set 4
    local.get 2
    i32.eqz
    if  ;; label = @1
      local.get 4
      local.get 3
      local.get 5
      f64.mul
      f64.const -0x1.5555555555549p-3 (;=-0.166667;)
      f64.add
      f64.mul
      local.get 0
      f64.add
      return
    end
    local.get 0
    local.get 3
    local.get 1
    f64.const 0x1p-1 (;=0.5;)
    f64.mul
    local.get 4
    local.get 5
    f64.mul
    f64.sub
    f64.mul
    local.get 1
    f64.sub
    local.get 4
    f64.const 0x1.5555555555549p-3 (;=0.166667;)
    f64.mul
    f64.add
    f64.sub)
  ;; Function 353
  (func $fn_353 (type 29) (param f64 f64) (result f64)
    (local f64 f64 f64)
    f64.const 0x1p+0 (;=1;)
    local.get 0
    local.get 0
    f64.mul
    local.tee 2
    f64.const 0x1p-1 (;=0.5;)
    f64.mul
    local.tee 3
    f64.sub
    local.tee 4
    f64.const 0x1p+0 (;=1;)
    local.get 4
    f64.sub
    local.get 3
    f64.sub
    local.get 2
    local.get 2
    local.get 2
    local.get 2
    f64.const 0x1.a01a019cb159p-16 (;=2.48016e-05;)
    f64.mul
    f64.const -0x1.6c16c16c15177p-10 (;=-0.00138889;)
    f64.add
    f64.mul
    f64.const 0x1.555555555554cp-5 (;=0.0416667;)
    f64.add
    f64.mul
    local.get 2
    local.get 2
    f64.mul
    local.tee 3
    local.get 3
    f64.mul
    local.get 2
    local.get 2
    f64.const -0x1.8fae9be8838d4p-37 (;=-1.13596e-11;)
    f64.mul
    f64.const 0x1.1ee9ebdb4b1c4p-29 (;=2.08757e-09;)
    f64.add
    f64.mul
    f64.const -0x1.27e4f809c52adp-22 (;=-2.75573e-07;)
    f64.add
    f64.mul
    f64.add
    f64.mul
    local.get 0
    local.get 1
    f64.mul
    f64.sub
    f64.add
    f64.add)
  ;; Function 354
  (func $fn_354 (type 12) (param f64) (result f64)
    local.get 0
    local.get 0
    local.get 0
    local.get 0
    local.get 0
    local.get 0
    f64.const 0x1.23de10dfdf709p-15 (;=3.47933e-05;)
    f64.mul
    f64.const 0x1.9efe07501b288p-11 (;=0.000791535;)
    f64.add
    f64.mul
    f64.const -0x1.48228b5688f3bp-5 (;=-0.0400555;)
    f64.add
    f64.mul
    f64.const 0x1.9c1550e884455p-3 (;=0.201213;)
    f64.add
    f64.mul
    f64.const -0x1.4d61203eb6f7dp-2 (;=-0.325566;)
    f64.add
    f64.mul
    f64.const 0x1.5555555555555p-3 (;=0.166667;)
    f64.add
    f64.mul
    local.get 0
    local.get 0
    local.get 0
    local.get 0
    f64.const 0x1.3b8c5b12e9282p-4 (;=0.0770382;)
    f64.mul
    f64.const -0x1.6066c1b8d0159p-1 (;=-0.688284;)
    f64.add
    f64.mul
    f64.const 0x1.02ae59c598ac8p+1 (;=2.02095;)
    f64.add
    f64.mul
    f64.const -0x1.33a271c8a2d4bp+1 (;=-2.40339;)
    f64.add
    f64.mul
    f64.const 0x1p+0 (;=1;)
    f64.add
    f64.div)
  ;; Function 355
  (func $fn_355 (type 4) (param i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    i32.const 4
    i32.add
    local.get 0
    i32.const 1
    call $fn_832
    drop
    local.get 1
    i32.load offset=4
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 356
  (func $fn_356 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 2
        i32.const 3
        i32.eq
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.and
          local.tee 5
          i32.eqz
          local.get 1
          i32.const 6
          i32.and
          local.tee 2
          i32.eqz
          i32.or
          local.set 8
          local.get 2
          i32.const 0
          i32.ne
          local.get 1
          i32.and
          local.set 9
          loop  ;; label = @4
            local.get 4
            i32.const 378
            i32.eq
            br_if 3 (;@1;)
            block  ;; label = @5
              block  ;; label = @6
                local.get 3
                local.get 4
                i32.const 2
                i32.shl
                i32.load offset=40144
                local.tee 2
                i32.const 4
                i32.shr_u
                i32.const 15
                i32.and
                local.tee 6
                i32.shr_u
                i32.const 1
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                i32.const 15
                i32.shr_u
                local.set 1
                local.get 2
                i32.const 8
                i32.shr_u
                i32.const 127
                i32.and
                local.set 7
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 6
                      i32.const 4
                      i32.sub
                      br_table 0 (;@9;) 1 (;@8;) 2 (;@7;)
                    end
                    local.get 9
                    br_if 1 (;@7;)
                    local.get 1
                    local.get 5
                    i32.add
                    local.set 6
                    i32.const 0
                    local.set 2
                    loop  ;; label = @9
                      local.get 2
                      local.get 7
                      i32.ge_u
                      br_if 3 (;@6;)
                      local.get 2
                      local.get 6
                      i32.add
                      local.set 1
                      local.get 2
                      i32.const 2
                      i32.add
                      local.set 2
                      local.get 0
                      local.get 1
                      local.get 1
                      i32.const 1
                      i32.add
                      call $fn_112
                      i32.eqz
                      br_if 0 (;@9;)
                    end
                    br 3 (;@5;)
                  end
                  local.get 8
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const 1
                  i32.add
                  local.set 2
                  local.get 5
                  i32.eqz
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    local.get 2
                    call $fn_112
                    br_if 3 (;@5;)
                  end
                  local.get 0
                  local.get 2
                  local.get 1
                  i32.const 2
                  i32.add
                  local.tee 2
                  call $fn_112
                  i32.eqz
                  if  ;; label = @8
                    local.get 5
                    i32.eqz
                    br_if 2 (;@6;)
                    local.get 0
                    local.get 2
                    local.get 1
                    i32.const 3
                    i32.add
                    call $fn_112
                    i32.eqz
                    br_if 2 (;@6;)
                  end
                  i32.const -1
                  return
                end
                local.get 0
                local.get 1
                local.get 1
                local.get 7
                i32.add
                call $fn_112
                br_if 1 (;@5;)
              end
              local.get 4
              i32.const 1
              i32.add
              local.set 4
              br 1 (;@4;)
            end
          end
          i32.const -1
          return
        else
          local.get 1
          local.get 2
          i32.shr_u
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 2
            i32.const 2
            i32.shl
            i32.load offset=54324
            local.get 3
            i32.or
            local.set 3
          end
          local.get 2
          i32.const 1
          i32.add
          local.set 2
          br 1 (;@2;)
        end
        unreachable
      end
      unreachable
    end
    i32.const 0)
  ;; Function 357
  (func $fn_357 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 720
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 2
    i32.load
    local.tee 7
    i32.store offset=540
    block  ;; label = @1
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
                                                      local.get 7
                                                      i32.load8_u
                                                      local.tee 5
                                                      i32.const 33
                                                      i32.sub
                                                      local.tee 8
                                                      i32.const 31
                                                      i32.le_u
                                                      if  ;; label = @26
                                                        i32.const 1
                                                        local.get 8
                                                        i32.shl
                                                        local.tee 8
                                                        i32.const -33542595
                                                        i32.and
                                                        br_if 1 (;@25;)
                                                        local.get 8
                                                        i32.const 20864
                                                        i32.and
                                                        br_if 21 (;@5;)
                                                      end
                                                      block  ;; label = @26
                                                        block  ;; label = @27
                                                          local.get 5
                                                          i32.const 91
                                                          i32.sub
                                                          br_table 22 (;@5;) 1 (;@26;) 22 (;@5;) 2 (;@25;) 10 (;@17;) 2 (;@25;) 0 (;@27;)
                                                        end
                                                        block  ;; label = @27
                                                          local.get 5
                                                          i32.const 123
                                                          i32.sub
                                                          br_table 22 (;@5;) 22 (;@5;) 22 (;@5;) 2 (;@25;) 0 (;@27;)
                                                        end
                                                        local.get 5
                                                        br_if 9 (;@17;)
                                                        i32.const 0
                                                        local.set 5
                                                        local.get 7
                                                        local.get 0
                                                        i32.load offset=28
                                                        i32.lt_u
                                                        br_if 23 (;@3;)
                                                        br 20 (;@6;)
                                                      end
                                                      local.get 7
                                                      i32.const 1
                                                      i32.add
                                                      local.tee 10
                                                      local.get 0
                                                      i32.load offset=28
                                                      i32.ge_u
                                                      br_if 19 (;@6;)
                                                      local.get 4
                                                      local.get 7
                                                      i32.const 2
                                                      i32.add
                                                      local.tee 6
                                                      i32.store offset=540
                                                      local.get 7
                                                      i32.load8_u offset=1
                                                      local.tee 8
                                                      i32.const 40
                                                      i32.sub
                                                      local.tee 5
                                                      i32.const 28
                                                      i32.gt_u
                                                      br_if 1 (;@24;)
                                                      i32.const 1
                                                      local.get 5
                                                      i32.shl
                                                      i32.const 8388815
                                                      i32.and
                                                      if  ;; label = @26
                                                        local.get 8
                                                        local.set 5
                                                        br 24 (;@2;)
                                                      end
                                                      local.get 5
                                                      i32.const 5
                                                      i32.ne
                                                      if  ;; label = @26
                                                        local.get 5
                                                        i32.const 28
                                                        i32.ne
                                                        br_if 2 (;@24;)
                                                        i32.const 1
                                                        local.set 11
                                                        br 3 (;@23;)
                                                      end
                                                      i32.const 45
                                                      local.set 5
                                                      local.get 3
                                                      br_if 23 (;@2;)
                                                      local.get 0
                                                      i32.load offset=40
                                                      i32.eqz
                                                      br_if 23 (;@2;)
                                                      br 17 (;@8;)
                                                    end
                                                    local.get 0
                                                    i32.load offset=44
                                                    i32.eqz
                                                    br_if 21 (;@3;)
                                                    local.get 7
                                                    i32.load8_u offset=1
                                                    local.get 5
                                                    i32.ne
                                                    br_if 21 (;@3;)
                                                    local.get 0
                                                    i32.const 11249
                                                    i32.const 0
                                                    call $fn_52
                                                    br 20 (;@4;)
                                                  end
                                                  block  ;; label = @24
                                                    block  ;; label = @25
                                                      block  ;; label = @26
                                                        block  ;; label = @27
                                                          local.get 8
                                                          local.tee 5
                                                          i32.const 80
                                                          i32.sub
                                                          br_table 6 (;@21;) 9 (;@18;) 9 (;@18;) 1 (;@26;) 9 (;@18;) 9 (;@18;) 9 (;@18;) 3 (;@24;) 9 (;@18;) 9 (;@18;) 9 (;@18;) 25 (;@2;) 25 (;@2;) 25 (;@2;) 25 (;@2;) 9 (;@18;) 9 (;@18;) 9 (;@18;) 9 (;@18;) 5 (;@22;) 4 (;@23;) 0 (;@27;)
                                                        end
                                                        block  ;; label = @27
                                                          local.get 8
                                                          i32.const 112
                                                          i32.sub
                                                          br_table 6 (;@21;) 7 (;@20;) 9 (;@18;) 0 (;@27;) 9 (;@18;) 9 (;@18;) 9 (;@18;) 2 (;@25;) 9 (;@18;) 9 (;@18;) 9 (;@18;) 25 (;@2;) 25 (;@2;) 25 (;@2;) 8 (;@19;)
                                                        end
                                                        i32.const 2
                                                        local.set 11
                                                        br 3 (;@23;)
                                                      end
                                                      i32.const 3
                                                      local.set 11
                                                      br 2 (;@23;)
                                                    end
                                                    i32.const 4
                                                    local.set 11
                                                    br 1 (;@23;)
                                                  end
                                                  i32.const 5
                                                  local.set 11
                                                end
                                                local.get 1
                                                i32.eqz
                                                if  ;; label = @23
                                                  local.get 11
                                                  local.set 8
                                                  br 5 (;@18;)
                                                end
                                                local.get 11
                                                i32.const 1
                                                i32.shl
                                                i32.const 12
                                                i32.and
                                                i32.load offset=40036
                                                local.tee 8
                                                i32.load16_u
                                                local.get 0
                                                i32.load offset=76
                                                local.set 0
                                                local.get 1
                                                i64.const 0
                                                i64.store offset=20 align=4
                                                local.get 1
                                                i32.const 42
                                                i32.store offset=16
                                                local.get 1
                                                local.get 0
                                                i32.store offset=12
                                                i32.const 0
                                                local.set 5
                                                local.get 1
                                                i32.const 0
                                                i32.store offset=8
                                                local.get 1
                                                i64.const 0
                                                i64.store align=4
                                                local.get 1
                                                i64.const 0
                                                i64.store offset=28 align=4
                                                local.get 11
                                                i32.const 1
                                                i32.and
                                                local.set 10
                                                local.get 8
                                                i32.const 2
                                                i32.add
                                                local.set 6
                                                i32.const 1
                                                i32.shl
                                                local.set 3
                                                i32.const 0
                                                local.set 8
                                                loop  ;; label = @23
                                                  local.get 3
                                                  local.get 5
                                                  i32.ne
                                                  if  ;; label = @24
                                                    local.get 6
                                                    local.get 5
                                                    i32.const 1
                                                    i32.shl
                                                    i32.add
                                                    i32.load16_u
                                                    local.set 0
                                                    local.get 1
                                                    i32.load
                                                    local.tee 7
                                                    local.get 1
                                                    i32.load offset=4
                                                    i32.ge_s
                                                    if  ;; label = @25
                                                      local.get 1
                                                      local.get 7
                                                      i32.const 1
                                                      i32.add
                                                      call $fn_291
                                                      br_if 18 (;@7;)
                                                      local.get 1
                                                      i32.load
                                                      local.set 7
                                                      local.get 1
                                                      i32.load offset=8
                                                      local.set 8
                                                    end
                                                    local.get 1
                                                    local.get 7
                                                    i32.const 1
                                                    i32.add
                                                    i32.store
                                                    local.get 8
                                                    local.get 7
                                                    i32.const 2
                                                    i32.shl
                                                    i32.add
                                                    local.get 0
                                                    i32.store
                                                    local.get 5
                                                    i32.const 1
                                                    i32.add
                                                    local.set 5
                                                    br 1 (;@23;)
                                                  end
                                                end
                                                local.get 10
                                                if  ;; label = @23
                                                  local.get 1
                                                  call $fn_259
                                                  br_if 16 (;@7;)
                                                end
                                                local.get 11
                                                i32.const 1073741824
                                                i32.or
                                                local.set 5
                                                br 20 (;@2;)
                                              end
                                              block  ;; label = @22
                                                local.get 6
                                                i32.load8_u
                                                local.tee 8
                                                i32.const 223
                                                i32.and
                                                i32.const 65
                                                i32.sub
                                                i32.const 255
                                                i32.and
                                                i32.const 26
                                                i32.ge_u
                                                if  ;; label = @23
                                                  local.get 0
                                                  i32.load offset=40
                                                  local.set 1
                                                  local.get 3
                                                  i32.eqz
                                                  local.get 8
                                                  i32.const 95
                                                  i32.eq
                                                  local.get 8
                                                  i32.const 48
                                                  i32.sub
                                                  i32.const 255
                                                  i32.and
                                                  i32.const 10
                                                  i32.lt_u
                                                  i32.or
                                                  i32.eqz
                                                  i32.or
                                                  br_if 1 (;@22;)
                                                  local.get 1
                                                  br_if 15 (;@8;)
                                                end
                                                local.get 4
                                                local.get 7
                                                i32.const 3
                                                i32.add
                                                i32.store offset=540
                                                local.get 8
                                                i32.const 31
                                                i32.and
                                                local.set 5
                                                br 20 (;@2;)
                                              end
                                              local.get 1
                                              br_if 13 (;@8;)
                                              local.get 4
                                              local.get 10
                                              i32.store offset=540
                                              i32.const 92
                                              local.set 5
                                              br 19 (;@2;)
                                            end
                                            local.get 1
                                            i32.eqz
                                            br_if 2 (;@18;)
                                            local.get 0
                                            i32.load offset=40
                                            i32.eqz
                                            br_if 2 (;@18;)
                                            local.get 6
                                            i32.load8_u
                                            i32.const 123
                                            i32.ne
                                            br_if 4 (;@16;)
                                            local.get 0
                                            i32.load offset=44
                                            local.set 10
                                            local.get 4
                                            i32.const 608
                                            i32.add
                                            local.set 5
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                loop  ;; label = @23
                                                  block  ;; label = @24
                                                    local.get 6
                                                    i32.const 1
                                                    i32.add
                                                    local.set 11
                                                    local.get 6
                                                    i32.load8_u offset=1
                                                    local.tee 7
                                                    call $fn_801
                                                    i32.eqz
                                                    br_if 0 (;@24;)
                                                    local.get 5
                                                    local.get 4
                                                    i32.const 608
                                                    i32.add
                                                    i32.sub
                                                    i32.const 62
                                                    i32.gt_u
                                                    br_if 2 (;@22;)
                                                    local.get 5
                                                    local.get 7
                                                    i32.store8
                                                    local.get 5
                                                    i32.const 1
                                                    i32.add
                                                    local.set 5
                                                    local.get 11
                                                    local.set 6
                                                    br 1 (;@23;)
                                                  end
                                                end
                                                local.get 5
                                                i32.const 0
                                                i32.store8
                                                local.get 4
                                                i32.const 544
                                                i32.add
                                                local.set 5
                                                block  ;; label = @23
                                                  local.get 7
                                                  i32.const 61
                                                  i32.ne
                                                  br_if 0 (;@23;)
                                                  local.get 6
                                                  i32.const 2
                                                  i32.add
                                                  local.set 11
                                                  loop  ;; label = @24
                                                    local.get 11
                                                    i32.load8_u
                                                    local.tee 7
                                                    call $fn_801
                                                    i32.eqz
                                                    br_if 1 (;@23;)
                                                    local.get 5
                                                    local.get 4
                                                    i32.const 544
                                                    i32.add
                                                    i32.sub
                                                    i32.const 63
                                                    i32.ge_u
                                                    if  ;; label = @25
                                                      local.get 0
                                                      i32.const 14209
                                                      i32.const 0
                                                      call $fn_52
                                                      br 21 (;@4;)
                                                    else
                                                      local.get 5
                                                      local.get 7
                                                      i32.store8
                                                      local.get 5
                                                      i32.const 1
                                                      i32.add
                                                      local.set 5
                                                      local.get 11
                                                      i32.const 1
                                                      i32.add
                                                      local.set 11
                                                      br 1 (;@24;)
                                                    end
                                                    unreachable
                                                  end
                                                  unreachable
                                                end
                                                local.get 5
                                                i32.const 0
                                                i32.store8
                                                local.get 7
                                                i32.const 125
                                                i32.ne
                                                if  ;; label = @23
                                                  local.get 0
                                                  i32.const 23284
                                                  i32.const 0
                                                  call $fn_52
                                                  br 19 (;@4;)
                                                end
                                                i32.const 1
                                                local.set 5
                                                block  ;; label = @23
                                                  block  ;; label = @24
                                                    local.get 4
                                                    i32.const 608
                                                    i32.add
                                                    local.tee 3
                                                    i32.const 5284
                                                    i32.const 7
                                                    call $fn_125
                                                    i32.eqz
                                                    br_if 0 (;@24;)
                                                    local.get 3
                                                    i32.const 18496
                                                    i32.const 3
                                                    call $fn_125
                                                    i32.eqz
                                                    br_if 0 (;@24;)
                                                    i32.const 0
                                                    local.set 5
                                                    local.get 3
                                                    i32.const 7788
                                                    i32.const 18
                                                    call $fn_125
                                                    i32.eqz
                                                    br_if 0 (;@24;)
                                                    local.get 4
                                                    i32.load offset=608
                                                    i32.const 7889779
                                                    i32.ne
                                                    br_if 1 (;@23;)
                                                  end
                                                  local.get 0
                                                  i32.load offset=76
                                                  local.set 6
                                                  local.get 1
                                                  i64.const 0
                                                  i64.store offset=20 align=4
                                                  local.get 1
                                                  i32.const 42
                                                  i32.store offset=16
                                                  local.get 1
                                                  local.get 6
                                                  i32.store offset=12
                                                  local.get 1
                                                  i32.const 0
                                                  i32.store offset=8
                                                  local.get 1
                                                  i64.const 0
                                                  i64.store align=4
                                                  local.get 1
                                                  i64.const 0
                                                  i64.store offset=28 align=4
                                                  i32.const 44832
                                                  local.get 4
                                                  i32.const 544
                                                  i32.add
                                                  call $fn_441
                                                  local.tee 13
                                                  i32.const 0
                                                  i32.lt_s
                                                  if  ;; label = @24
                                                    local.get 1
                                                    call $fn_121
                                                    local.get 0
                                                    i32.const 5261
                                                    i32.const 0
                                                    call $fn_52
                                                    br 20 (;@4;)
                                                  end
                                                  block (result i32)  ;; label = @24
                                                    local.get 5
                                                    if  ;; label = @25
                                                      local.get 1
                                                      i32.const 16
                                                      i32.add
                                                      local.set 7
                                                      local.get 1
                                                      i32.const 8
                                                      i32.add
                                                      local.set 16
                                                      local.get 1
                                                      local.set 15
                                                      local.get 1
                                                      i32.const 12
                                                      i32.add
                                                      br 1 (;@24;)
                                                    end
                                                    local.get 4
                                                    i32.const 716
                                                    i32.add
                                                    local.set 7
                                                    local.get 4
                                                    i32.const 708
                                                    i32.add
                                                    local.set 16
                                                    local.get 4
                                                    i32.const 42
                                                    i32.store offset=716
                                                    local.get 4
                                                    local.get 6
                                                    i32.store offset=712
                                                    local.get 4
                                                    i32.const 0
                                                    i32.store offset=708
                                                    local.get 4
                                                    i64.const 0
                                                    i64.store offset=700 align=4
                                                    local.get 4
                                                    i32.const 42
                                                    i32.store offset=696
                                                    local.get 4
                                                    local.get 6
                                                    i32.store offset=692
                                                    local.get 4
                                                    i32.const 0
                                                    i32.store offset=688
                                                    local.get 4
                                                    i64.const 0
                                                    i64.store offset=680 align=4
                                                    local.get 4
                                                    i32.const 700
                                                    i32.add
                                                    local.set 15
                                                    local.get 4
                                                    i32.const 712
                                                    i32.add
                                                  end
                                                  local.set 3
                                                  i32.const 0
                                                  local.set 6
                                                  block  ;; label = @24
                                                    loop  ;; label = @25
                                                      local.get 6
                                                      i32.const 2817
                                                      i32.le_s
                                                      if  ;; label = @26
                                                        local.get 9
                                                        local.set 12
                                                        local.get 6
                                                        i32.const 1
                                                        i32.add
                                                        local.set 10
                                                        local.get 6
                                                        i32.load8_u offset=47408
                                                        local.tee 9
                                                        i32.extend8_s
                                                        block (result i32)  ;; label = @27
                                                          local.get 10
                                                          local.get 9
                                                          i32.const 127
                                                          i32.and
                                                          local.tee 9
                                                          i32.const 96
                                                          i32.lt_u
                                                          br_if 0 (;@27;)
                                                          drop
                                                          local.get 10
                                                          i32.load8_u offset=47408
                                                          local.set 10
                                                          local.get 9
                                                          i32.const 111
                                                          i32.le_u
                                                          if  ;; label = @28
                                                            local.get 9
                                                            i32.const 8
                                                            i32.shl
                                                            local.get 10
                                                            i32.or
                                                            i32.const 24480
                                                            i32.sub
                                                            local.set 9
                                                            local.get 6
                                                            i32.const 2
                                                            i32.add
                                                            br 1 (;@27;)
                                                          end
                                                          local.get 6
                                                          i32.const 47410
                                                          i32.add
                                                          i32.load8_u
                                                          local.get 9
                                                          i32.const 16
                                                          i32.shl
                                                          i32.or
                                                          local.get 10
                                                          i32.const 8
                                                          i32.shl
                                                          i32.or
                                                          i32.const 7335840
                                                          i32.sub
                                                          local.set 9
                                                          local.get 6
                                                          i32.const 3
                                                          i32.add
                                                        end
                                                        local.set 6
                                                        local.get 9
                                                        local.get 12
                                                        i32.add
                                                        i32.const 1
                                                        i32.add
                                                        local.set 9
                                                        i32.const 0
                                                        i32.ge_s
                                                        br_if 1 (;@25;)
                                                        local.get 6
                                                        i32.const 1
                                                        i32.add
                                                        local.set 10
                                                        local.get 13
                                                        if  ;; label = @27
                                                          local.get 6
                                                          i32.load8_u offset=47408
                                                          local.set 14
                                                          local.get 10
                                                          local.set 6
                                                          local.get 13
                                                          local.get 14
                                                          i32.ne
                                                          br_if 2 (;@25;)
                                                        end
                                                        local.get 10
                                                        local.set 6
                                                        local.get 15
                                                        local.get 12
                                                        local.get 9
                                                        call $fn_112
                                                        i32.eqz
                                                        br_if 1 (;@25;)
                                                        br 2 (;@24;)
                                                      end
                                                    end
                                                    local.get 13
                                                    i32.eqz
                                                    if  ;; label = @25
                                                      local.get 15
                                                      call $fn_259
                                                      br_if 1 (;@24;)
                                                    end
                                                    local.get 5
                                                    br_if 12 (;@12;)
                                                    i32.const 0
                                                    local.set 12
                                                    local.get 13
                                                    i32.const 59
                                                    i32.eq
                                                    local.set 19
                                                    local.get 13
                                                    i32.const 26
                                                    i32.ne
                                                    local.set 20
                                                    i32.const 0
                                                    local.set 6
                                                    loop  ;; label = @25
                                                      local.get 6
                                                      i32.const 1277
                                                      i32.le_s
                                                      if  ;; label = @26
                                                        local.get 12
                                                        local.set 10
                                                        local.get 6
                                                        i32.load8_s offset=50240
                                                        local.tee 14
                                                        i32.const 255
                                                        i32.and
                                                        local.set 9
                                                        block (result i32)  ;; label = @27
                                                          local.get 6
                                                          i32.const 1
                                                          i32.add
                                                          local.tee 17
                                                          local.get 14
                                                          i32.const 0
                                                          i32.ge_s
                                                          br_if 0 (;@27;)
                                                          drop
                                                          local.get 17
                                                          i32.load8_u offset=50240
                                                          local.set 12
                                                          local.get 14
                                                          i32.const -65
                                                          i32.le_u
                                                          if  ;; label = @28
                                                            local.get 9
                                                            i32.const 8
                                                            i32.shl
                                                            local.get 12
                                                            i32.or
                                                            i32.const 32640
                                                            i32.sub
                                                            local.set 9
                                                            local.get 6
                                                            i32.const 2
                                                            i32.add
                                                            br 1 (;@27;)
                                                          end
                                                          local.get 6
                                                          i32.const 50242
                                                          i32.add
                                                          i32.load8_u
                                                          local.get 9
                                                          i32.const 16
                                                          i32.shl
                                                          i32.or
                                                          local.get 12
                                                          i32.const 8
                                                          i32.shl
                                                          i32.or
                                                          i32.const 12566400
                                                          i32.sub
                                                          local.set 9
                                                          local.get 6
                                                          i32.const 3
                                                          i32.add
                                                        end
                                                        local.set 17
                                                        local.get 9
                                                        local.get 10
                                                        i32.add
                                                        i32.const 1
                                                        i32.add
                                                        local.set 12
                                                        local.get 17
                                                        i32.load8_u offset=50240
                                                        local.set 18
                                                        block  ;; label = @27
                                                          local.get 19
                                                          local.get 20
                                                          i32.eqz
                                                          i32.or
                                                          i32.eqz
                                                          if  ;; label = @28
                                                            local.get 17
                                                            i32.const 50241
                                                            i32.add
                                                            local.set 14
                                                            i32.const 0
                                                            local.set 6
                                                            loop  ;; label = @29
                                                              local.get 6
                                                              local.get 18
                                                              i32.eq
                                                              br_if 2 (;@27;)
                                                              local.get 6
                                                              local.get 14
                                                              i32.add
                                                              local.set 9
                                                              local.get 6
                                                              i32.const 1
                                                              i32.add
                                                              local.set 6
                                                              local.get 13
                                                              local.get 9
                                                              i32.load8_u
                                                              i32.ne
                                                              br_if 0 (;@29;)
                                                            end
                                                            local.get 4
                                                            i32.const 680
                                                            i32.add
                                                            local.get 10
                                                            local.get 12
                                                            call $fn_112
                                                            i32.eqz
                                                            br_if 1 (;@27;)
                                                            br 4 (;@24;)
                                                          end
                                                          local.get 18
                                                          i32.eqz
                                                          br_if 0 (;@27;)
                                                          local.get 4
                                                          i32.const 680
                                                          i32.add
                                                          local.get 10
                                                          local.get 12
                                                          call $fn_112
                                                          br_if 3 (;@24;)
                                                        end
                                                        local.get 17
                                                        i32.const 1
                                                        i32.add
                                                        local.get 18
                                                        i32.add
                                                        local.set 6
                                                        br 1 (;@25;)
                                                      end
                                                    end
                                                    local.get 13
                                                    i32.const 59
                                                    i32.ne
                                                    local.get 13
                                                    i32.const 26
                                                    i32.ne
                                                    i32.and
                                                    i32.eqz
                                                    if  ;; label = @25
                                                      local.get 4
                                                      i32.const 680
                                                      i32.add
                                                      call $fn_259
                                                      br_if 1 (;@24;)
                                                      local.get 1
                                                      local.get 15
                                                      i32.load offset=8
                                                      local.get 15
                                                      i32.load
                                                      local.get 4
                                                      i32.load offset=688
                                                      local.tee 6
                                                      local.get 4
                                                      i32.load offset=680
                                                      i32.const 1
                                                      call $fn_258
                                                      br_if 1 (;@24;)
                                                      br 12 (;@13;)
                                                    end
                                                    local.get 1
                                                    local.get 15
                                                    i32.load offset=8
                                                    local.get 15
                                                    i32.load
                                                    local.get 4
                                                    i32.load offset=688
                                                    local.tee 6
                                                    local.get 4
                                                    i32.load offset=680
                                                    i32.const 0
                                                    call $fn_258
                                                    i32.eqz
                                                    br_if 11 (;@13;)
                                                  end
                                                  local.get 4
                                                  i32.load offset=688
                                                  local.set 2
                                                  local.get 4
                                                  i32.load offset=692
                                                  local.set 1
                                                  local.get 4
                                                  i32.load offset=696
                                                  local.set 0
                                                  loop  ;; label = @24
                                                    local.get 5
                                                    br_if 0 (;@24;)
                                                    local.get 3
                                                    i32.load
                                                    local.get 16
                                                    i32.load
                                                    i32.const 0
                                                    local.get 7
                                                    i32.load
                                                    call_indirect (type 1)
                                                    drop
                                                    local.get 1
                                                    local.get 2
                                                    i32.const 0
                                                    local.get 0
                                                    call_indirect (type 1)
                                                    drop
                                                    br 0 (;@24;)
                                                  end
                                                  unreachable
                                                end
                                                block  ;; label = @23
                                                  local.get 4
                                                  i32.const 608
                                                  i32.add
                                                  local.tee 3
                                                  i32.const 3744
                                                  i32.const 17
                                                  call $fn_125
                                                  if  ;; label = @24
                                                    local.get 3
                                                    i32.const 18519
                                                    i32.const 3
                                                    call $fn_125
                                                    br_if 1 (;@23;)
                                                  end
                                                  local.get 0
                                                  i32.load offset=76
                                                  local.set 3
                                                  local.get 1
                                                  i64.const 0
                                                  i64.store offset=20 align=4
                                                  local.get 1
                                                  i32.const 42
                                                  i32.store offset=16
                                                  local.get 1
                                                  local.get 3
                                                  i32.store offset=12
                                                  local.get 1
                                                  i32.const 0
                                                  i32.store offset=8
                                                  local.get 1
                                                  i64.const 0
                                                  i64.store align=4
                                                  local.get 1
                                                  i64.const 0
                                                  i64.store offset=28 align=4
                                                  local.get 1
                                                  local.get 4
                                                  i32.const 544
                                                  i32.add
                                                  call $fn_800
                                                  local.tee 3
                                                  i32.eqz
                                                  br_if 11 (;@12;)
                                                  local.get 1
                                                  call $fn_121
                                                  local.get 3
                                                  i32.const -2
                                                  i32.ne
                                                  br_if 13 (;@10;)
                                                  local.get 0
                                                  i32.const 3711
                                                  i32.const 0
                                                  call $fn_52
                                                  br 19 (;@4;)
                                                end
                                                local.get 4
                                                i32.load8_u offset=544
                                                br_if 0 (;@22;)
                                                local.get 0
                                                i32.load offset=76
                                                local.set 3
                                                local.get 1
                                                i64.const 0
                                                i64.store offset=20 align=4
                                                local.get 1
                                                i32.const 42
                                                i32.store offset=16
                                                local.get 1
                                                local.get 3
                                                i32.store offset=12
                                                local.get 1
                                                i32.const 0
                                                i32.store offset=8
                                                local.get 1
                                                i64.const 0
                                                i64.store align=4
                                                local.get 1
                                                i64.const 0
                                                i64.store offset=28 align=4
                                                local.get 1
                                                local.get 4
                                                i32.const 608
                                                i32.add
                                                local.tee 5
                                                call $fn_800
                                                local.tee 3
                                                i32.const -1
                                                i32.eq
                                                br_if 11 (;@11;)
                                                local.get 3
                                                i32.const 0
                                                i32.ge_s
                                                br_if 10 (;@12;)
                                                block  ;; label = @23
                                                  i32.const 52224
                                                  local.get 5
                                                  call $fn_441
                                                  local.tee 3
                                                  i32.const 0
                                                  i32.lt_s
                                                  br_if 0 (;@23;)
                                                  block (result i32)  ;; label = @24
                                                    block  ;; label = @25
                                                      block  ;; label = @26
                                                        block  ;; label = @27
                                                          block  ;; label = @28
                                                            block  ;; label = @29
                                                              block  ;; label = @30
                                                                block  ;; label = @31
                                                                  block  ;; label = @32
                                                                    block  ;; label = @33
                                                                      block  ;; label = @34
                                                                        block  ;; label = @35
                                                                          block  ;; label = @36
                                                                            block  ;; label = @37
                                                                              block  ;; label = @38
                                                                                block  ;; label = @39
                                                                                  block  ;; label = @40
                                                                                    block  ;; label = @41
                                                                                      block  ;; label = @42
                                                                                        block  ;; label = @43
                                                                                          local.get 3
                                                                                          i32.const 36
                                                                                          i32.sub
                                                                                          br_table 22 (;@21;) 6 (;@37;) 0 (;@43;) 1 (;@42;) 5 (;@38;) 15 (;@28;) 13 (;@30;) 12 (;@31;) 16 (;@27;) 14 (;@29;) 11 (;@32;) 7 (;@36;) 8 (;@35;) 17 (;@26;) 18 (;@25;) 18 (;@25;) 18 (;@25;) 3 (;@40;) 2 (;@41;) 4 (;@39;) 10 (;@33;) 9 (;@34;) 18 (;@25;)
                                                                                        end
                                                                                        local.get 1
                                                                                        i32.const 0
                                                                                        i32.const 1114112
                                                                                        call $fn_112
                                                                                        i32.eqz
                                                                                        br_if 30 (;@12;)
                                                                                        br 31 (;@11;)
                                                                                      end
                                                                                      local.get 4
                                                                                      i64.const 30064771078
                                                                                      i64.store offset=8
                                                                                      local.get 4
                                                                                      i64.const 4294967296
                                                                                      i64.store
                                                                                      local.get 1
                                                                                      local.get 4
                                                                                      call $fn_129
                                                                                      br 17 (;@24;)
                                                                                    end
                                                                                    local.get 4
                                                                                    i64.const 30064771075
                                                                                    i64.store offset=32
                                                                                    local.get 4
                                                                                    i64.const 4294967297
                                                                                    i64.store offset=24
                                                                                    local.get 4
                                                                                    i64.const 17592186044416
                                                                                    i64.store offset=16
                                                                                    local.get 1
                                                                                    local.get 4
                                                                                    i32.const 16
                                                                                    i32.add
                                                                                    call $fn_129
                                                                                    br 16 (;@24;)
                                                                                  end
                                                                                  local.get 4
                                                                                  i32.const -64
                                                                                  i32.sub
                                                                                  i64.const 30064771075
                                                                                  i64.store
                                                                                  local.get 4
                                                                                  i64.const 12884901889
                                                                                  i64.store offset=56
                                                                                  local.get 4
                                                                                  i64.const 17179869184
                                                                                  i64.store offset=48
                                                                                  local.get 1
                                                                                  local.get 4
                                                                                  i32.const 48
                                                                                  i32.add
                                                                                  call $fn_129
                                                                                  br 15 (;@24;)
                                                                                end
                                                                                local.get 4
                                                                                i64.const 30064771075
                                                                                i64.store offset=96
                                                                                local.get 4
                                                                                i64.const 17179869185
                                                                                i64.store offset=88
                                                                                local.get 4
                                                                                i64.const 8589934592
                                                                                i64.store offset=80
                                                                                local.get 1
                                                                                local.get 4
                                                                                i32.const 80
                                                                                i32.add
                                                                                call $fn_129
                                                                                br 14 (;@24;)
                                                                              end
                                                                              local.get 4
                                                                              i32.const 7
                                                                              i32.store offset=144
                                                                              local.get 4
                                                                              i64.const 12884901891
                                                                              i64.store offset=136
                                                                              local.get 4
                                                                              i64.const 4294967299
                                                                              i64.store offset=128
                                                                              local.get 4
                                                                              i64.const 17179869185
                                                                              i64.store offset=120
                                                                              local.get 4
                                                                              i64.const 60129542144
                                                                              i64.store offset=112
                                                                              local.get 1
                                                                              local.get 4
                                                                              i32.const 112
                                                                              i32.add
                                                                              call $fn_129
                                                                              br 13 (;@24;)
                                                                            end
                                                                            local.get 4
                                                                            i64.const 30064771075
                                                                            i64.store offset=200
                                                                            local.get 4
                                                                            i64.const 8589934593
                                                                            i64.store offset=192
                                                                            local.get 4
                                                                            i64.const 12884901891
                                                                            i64.store offset=184
                                                                            local.get 4
                                                                            i64.const 4294967299
                                                                            i64.store offset=176
                                                                            local.get 4
                                                                            i64.const 17179869185
                                                                            i64.store offset=168
                                                                            local.get 4
                                                                            i64.const 4664334483456
                                                                            i64.store offset=160
                                                                            local.get 1
                                                                            local.get 4
                                                                            i32.const 160
                                                                            i32.add
                                                                            call $fn_129
                                                                            br 12 (;@24;)
                                                                          end
                                                                          local.get 4
                                                                          i32.const 7
                                                                          i32.store offset=232
                                                                          local.get 4
                                                                          i64.const 25769803779
                                                                          i64.store offset=224
                                                                          local.get 4
                                                                          i64.const 21474836481
                                                                          i64.store offset=216
                                                                          local.get 4
                                                                          i64.const 4539629803073961984
                                                                          i64.store offset=208
                                                                          local.get 1
                                                                          local.get 4
                                                                          i32.const 208
                                                                          i32.add
                                                                          call $fn_129
                                                                          br 11 (;@24;)
                                                                        end
                                                                        local.get 4
                                                                        i64.const 30064771075
                                                                        i64.store offset=256
                                                                        local.get 4
                                                                        i64.const 21474836481
                                                                        i64.store offset=248
                                                                        local.get 4
                                                                        i64.const 1374389534720
                                                                        i64.store offset=240
                                                                        local.get 1
                                                                        local.get 4
                                                                        i32.const 240
                                                                        i32.add
                                                                        call $fn_129
                                                                        br 10 (;@24;)
                                                                      end
                                                                      local.get 4
                                                                      i64.const 30064771076
                                                                      i64.store offset=328
                                                                      local.get 4
                                                                      i64.const 25769803779
                                                                      i64.store offset=320
                                                                      local.get 4
                                                                      i64.const 47244640257
                                                                      i64.store offset=312
                                                                      local.get 4
                                                                      i64.const 12884901925
                                                                      i64.store offset=304
                                                                      local.get 4
                                                                      i64.const 4294967332
                                                                      i64.store offset=296
                                                                      local.get 4
                                                                      i64.const 4294967299
                                                                      i64.store offset=288
                                                                      local.get 4
                                                                      i64.const 30064771073
                                                                      i64.store offset=280
                                                                      local.get 4
                                                                      i64.const 4664334483456
                                                                      i64.store offset=272
                                                                      local.get 1
                                                                      local.get 4
                                                                      i32.const 272
                                                                      i32.add
                                                                      call $fn_129
                                                                      br 9 (;@24;)
                                                                    end
                                                                    local.get 4
                                                                    i32.const 7
                                                                    i32.store offset=408
                                                                    local.get 4
                                                                    i64.const 17179869190
                                                                    i64.store offset=400
                                                                    local.get 4
                                                                    i64.const 12884901900
                                                                    i64.store offset=392
                                                                    local.get 4
                                                                    i64.const 4294967299
                                                                    i64.store offset=384
                                                                    local.get 4
                                                                    i64.const 158913789953
                                                                    i64.store offset=376
                                                                    local.get 4
                                                                    i64.const 154618822657
                                                                    i64.store offset=368
                                                                    local.get 4
                                                                    i64.const 12884901896
                                                                    i64.store offset=360
                                                                    local.get 4
                                                                    i64.const 4294967299
                                                                    i64.store offset=352
                                                                    local.get 4
                                                                    i64.const 30064771073
                                                                    i64.store offset=344
                                                                    local.get 4
                                                                    i64.const 289162968170496
                                                                    i64.store offset=336
                                                                    local.get 1
                                                                    local.get 4
                                                                    i32.const 336
                                                                    i32.add
                                                                    call $fn_129
                                                                    br 8 (;@24;)
                                                                  end
                                                                  local.get 1
                                                                  i32.const 1
                                                                  call $fn_356
                                                                  br 7 (;@24;)
                                                                end
                                                                local.get 1
                                                                i32.const 2
                                                                call $fn_356
                                                                br 6 (;@24;)
                                                              end
                                                              local.get 1
                                                              i32.const 7
                                                              call $fn_356
                                                              br 5 (;@24;)
                                                            end
                                                            local.get 4
                                                            i64.const 30064771077
                                                            i64.store offset=432
                                                            local.get 4
                                                            i64.const 55834574849
                                                            i64.store offset=424
                                                            local.get 4
                                                            i64.const 4294967298
                                                            i64.store offset=416
                                                            local.get 1
                                                            local.get 4
                                                            i32.const 416
                                                            i32.add
                                                            call $fn_129
                                                            br 4 (;@24;)
                                                          end
                                                          local.get 4
                                                          i64.const 30064771077
                                                          i64.store offset=464
                                                          local.get 4
                                                          i64.const 60129542145
                                                          i64.store offset=456
                                                          local.get 4
                                                          i64.const 17179869186
                                                          i64.store offset=448
                                                          local.get 1
                                                          local.get 4
                                                          i32.const 448
                                                          i32.add
                                                          call $fn_129
                                                          br 3 (;@24;)
                                                        end
                                                        local.get 4
                                                        i64.const 30064771077
                                                        i64.store offset=496
                                                        local.get 4
                                                        i64.const 64424509441
                                                        i64.store offset=488
                                                        local.get 4
                                                        i64.const 17179869186
                                                        i64.store offset=480
                                                        local.get 1
                                                        local.get 4
                                                        i32.const 480
                                                        i32.add
                                                        call $fn_129
                                                        br 2 (;@24;)
                                                      end
                                                      local.get 4
                                                      i64.const 30064771077
                                                      i64.store offset=528
                                                      local.get 4
                                                      i64.const 42949672961
                                                      i64.store offset=520
                                                      local.get 4
                                                      i64.const 236223201281
                                                      i64.store offset=512
                                                      local.get 1
                                                      local.get 4
                                                      i32.const 512
                                                      i32.add
                                                      call $fn_129
                                                      br 1 (;@24;)
                                                    end
                                                    local.get 3
                                                    i32.const 35
                                                    i32.gt_u
                                                    br_if 1 (;@23;)
                                                    local.get 1
                                                    local.get 3
                                                    i32.const 21
                                                    i32.add
                                                    call $fn_257
                                                  end
                                                  i32.const -1
                                                  i32.ne
                                                  br_if 11 (;@12;)
                                                  br 12 (;@11;)
                                                end
                                                local.get 10
                                                i32.eqz
                                                local.get 8
                                                i32.const 80
                                                i32.eq
                                                i32.or
                                                br_if 0 (;@22;)
                                                local.get 0
                                                i32.load offset=76
                                                local.set 5
                                                i32.const 42
                                                local.set 7
                                                local.get 4
                                                i32.const 42
                                                i32.store offset=716
                                                local.get 4
                                                local.get 5
                                                i32.store offset=712
                                                local.get 4
                                                i32.const 0
                                                i32.store offset=708
                                                local.get 4
                                                i64.const 0
                                                i64.store offset=700 align=4
                                                block (result i32)  ;; label = @23
                                                  i32.const 53680
                                                  local.get 4
                                                  i32.const 608
                                                  i32.add
                                                  call $fn_441
                                                  local.tee 3
                                                  i32.const 0
                                                  i32.lt_s
                                                  if  ;; label = @24
                                                    i32.const -2
                                                    local.set 3
                                                    i32.const 0
                                                    br 1 (;@23;)
                                                  end
                                                  local.get 3
                                                  local.get 1
                                                  local.get 4
                                                  i32.const 700
                                                  i32.add
                                                  call $fn_799
                                                  local.set 3
                                                  local.get 4
                                                  i32.load offset=712
                                                  local.set 5
                                                  local.get 4
                                                  i32.load offset=716
                                                  local.set 7
                                                  local.get 4
                                                  i32.load offset=708
                                                end
                                                local.set 16
                                                local.get 5
                                                local.get 16
                                                i32.const 0
                                                local.get 7
                                                call_indirect (type 1)
                                                drop
                                                local.get 3
                                                i32.const -1
                                                i32.eq
                                                br_if 11 (;@11;)
                                                local.get 3
                                                i32.const 0
                                                i32.ge_s
                                                br_if 10 (;@12;)
                                              end
                                              local.get 0
                                              i32.const 14994
                                              i32.const 0
                                              call $fn_52
                                              br 17 (;@4;)
                                            end
                                            local.get 1
                                            i32.const 0
                                            i32.const 128
                                            call $fn_112
                                            br_if 9 (;@11;)
                                            br 8 (;@12;)
                                          end
                                          i32.const 113
                                          local.set 8
                                          local.get 3
                                          i32.eqz
                                          local.get 1
                                          i32.eqz
                                          i32.or
                                          br_if 1 (;@18;)
                                          local.get 0
                                          i32.load offset=44
                                          i32.eqz
                                          br_if 1 (;@18;)
                                          local.get 6
                                          i32.load8_u
                                          i32.const 123
                                          i32.ne
                                          if  ;; label = @20
                                            local.get 0
                                            i32.const 10431
                                            i32.const 0
                                            call $fn_52
                                            br 16 (;@4;)
                                          end
                                          local.get 0
                                          i32.load offset=76
                                          local.set 3
                                          local.get 4
                                          i64.const 0
                                          i64.store offset=616
                                          local.get 4
                                          i64.const 0
                                          i64.store offset=608
                                          local.get 4
                                          local.get 3
                                          i32.store offset=628
                                          local.get 4
                                          i32.const 42
                                          i32.store offset=624
                                          local.get 1
                                          i64.const 0
                                          i64.store offset=20 align=4
                                          local.get 1
                                          i32.const 42
                                          i32.store offset=16
                                          local.get 1
                                          local.get 3
                                          i32.store offset=12
                                          local.get 1
                                          i32.const 0
                                          i32.store offset=8
                                          local.get 1
                                          i64.const 0
                                          i64.store align=4
                                          local.get 1
                                          i64.const 0
                                          i64.store offset=28 align=4
                                          loop  ;; label = @20
                                            local.get 4
                                            i32.const 0
                                            i32.store offset=612
                                            local.get 4
                                            local.get 6
                                            i32.const 1
                                            i32.add
                                            i32.store offset=544
                                            loop  ;; label = @21
                                              local.get 4
                                              i32.load offset=544
                                              local.tee 6
                                              i32.load8_u
                                              i32.const 254
                                              i32.and
                                              i32.const 124
                                              i32.ne
                                              if  ;; label = @22
                                                local.get 0
                                                i32.const 0
                                                local.get 4
                                                i32.const 544
                                                i32.add
                                                i32.const 0
                                                call $fn_357
                                                local.tee 3
                                                i32.const 0
                                                i32.lt_s
                                                br_if 8 (;@14;)
                                                local.get 4
                                                i32.const 608
                                                i32.add
                                                local.get 3
                                                call $fn_190
                                                i32.eqz
                                                br_if 1 (;@21;)
                                                br 7 (;@15;)
                                              end
                                            end
                                            local.get 1
                                            local.get 4
                                            i32.load offset=612
                                            i32.const 2
                                            i32.shr_u
                                            local.get 4
                                            i32.load offset=608
                                            local.tee 3
                                            call $fn_204
                                            br_if 5 (;@15;)
                                            local.get 6
                                            i32.load8_u
                                            i32.const 125
                                            i32.ne
                                            br_if 0 (;@20;)
                                          end
                                          local.get 0
                                          i32.load offset=48
                                          if  ;; label = @20
                                            local.get 0
                                            local.get 1
                                            i32.const 1
                                            call $fn_568
                                            br_if 6 (;@14;)
                                          end
                                          local.get 3
                                          if  ;; label = @20
                                            local.get 4
                                            i32.load offset=628
                                            local.get 3
                                            i32.const 0
                                            local.get 4
                                            i32.load offset=624
                                            call_indirect (type 1)
                                            drop
                                          end
                                          local.get 4
                                          local.get 6
                                          i32.const 1
                                          i32.add
                                          i32.store offset=540
                                          i32.const 1073741824
                                          local.set 5
                                          br 17 (;@2;)
                                        end
                                        local.get 8
                                        i32.const 36
                                        i32.eq
                                        br_if 16 (;@2;)
                                      end
                                      local.get 4
                                      local.get 10
                                      i32.store offset=540
                                      local.get 4
                                      i32.const 540
                                      i32.add
                                      local.get 0
                                      i32.load offset=40
                                      local.tee 1
                                      i32.const 1
                                      i32.shl
                                      call $via_QTS_Eval_232
                                      local.tee 5
                                      i32.const 0
                                      i32.ge_s
                                      br_if 15 (;@2;)
                                      local.get 1
                                      br_if 9 (;@8;)
                                      local.get 4
                                      i32.load offset=540
                                      local.set 7
                                      local.get 8
                                      local.set 5
                                    end
                                    local.get 5
                                    i32.const 128
                                    i32.lt_u
                                    br_if 13 (;@3;)
                                    local.get 7
                                    i32.const 6
                                    local.get 4
                                    i32.const 540
                                    i32.add
                                    call $fn_77
                                    local.tee 5
                                    i32.const 65536
                                    i32.lt_u
                                    br_if 14 (;@2;)
                                    local.get 0
                                    i32.load offset=40
                                    br_if 14 (;@2;)
                                    local.get 0
                                    i32.const 10332
                                    i32.const 0
                                    call $fn_52
                                    br 12 (;@4;)
                                  end
                                  local.get 0
                                  i32.const 10612
                                  i32.const 0
                                  call $fn_52
                                  br 11 (;@4;)
                                end
                                local.get 0
                                call $fn_233
                              end
                              local.get 4
                              i32.load offset=608
                              local.tee 0
                              i32.eqz
                              br_if 6 (;@7;)
                              local.get 4
                              i32.load offset=628
                              local.get 0
                              i32.const 0
                              local.get 4
                              i32.load offset=624
                              call_indirect (type 1)
                              drop
                              br 6 (;@7;)
                            end
                            local.get 3
                            i32.load
                            local.get 16
                            i32.load
                            i32.const 0
                            local.get 7
                            i32.load
                            call_indirect (type 1)
                            drop
                            local.get 4
                            i32.load offset=692
                            local.get 6
                            i32.const 0
                            local.get 4
                            i32.load offset=696
                            call_indirect (type 1)
                            drop
                          end
                          block  ;; label = @12
                            local.get 0
                            i32.load offset=48
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 0
                            i32.load offset=44
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 0
                            local.get 1
                            local.get 0
                            i32.load offset=40
                            call $fn_568
                            br_if 1 (;@11;)
                          end
                          local.get 8
                          i32.const 80
                          i32.eq
                          if  ;; label = @12
                            local.get 1
                            call $fn_259
                            br_if 1 (;@11;)
                          end
                          local.get 0
                          i32.load offset=48
                          i32.eqz
                          br_if 2 (;@9;)
                          local.get 0
                          i32.load offset=44
                          br_if 2 (;@9;)
                          local.get 0
                          local.get 1
                          local.get 0
                          i32.load offset=40
                          call $fn_568
                          i32.eqz
                          br_if 2 (;@9;)
                        end
                        local.get 1
                        call $fn_121
                      end
                      local.get 0
                      call $fn_233
                      br 5 (;@4;)
                    end
                    local.get 4
                    local.get 11
                    i32.const 1
                    i32.add
                    i32.store offset=540
                    i32.const 1073741824
                    local.set 5
                    br 6 (;@2;)
                  end
                  local.get 0
                  i32.const 11434
                  i32.const 0
                  call $fn_52
                  br 3 (;@4;)
                end
                local.get 1
                call $fn_121
                br 2 (;@4;)
              end
              local.get 0
              i32.const 17105
              i32.const 0
              call $fn_52
              br 1 (;@4;)
            end
            local.get 0
            i32.load offset=44
            i32.eqz
            br_if 1 (;@3;)
            local.get 0
            i32.const 11200
            i32.const 0
            call $fn_52
          end
          i32.const -1
          local.set 5
          br 2 (;@1;)
        end
        local.get 4
        local.get 7
        i32.const 1
        i32.add
        i32.store offset=540
      end
      local.get 2
      local.get 4
      i32.load offset=540
      i32.store
    end
    local.get 4
    i32.const 720
    i32.add
    global.set 0
    local.get 5)
  ;; Function 358
  (func $fn_358 (type 3) (param i32 i32) (result i32)
    (local i64 i32 i32)
    local.get 0
    i32.load
    local.set 3
    loop  ;; label = @1
      local.get 3
      i32.load8_u
      local.tee 4
      i32.const 58
      i32.sub
      i32.const 255
      i32.and
      i32.const 246
      i32.ge_u
      if  ;; label = @2
        local.get 2
        i64.const 10
        i64.mul
        local.get 4
        i64.extend_i32_u
        i64.const 255
        i64.and
        i64.add
        i64.const 48
        i64.sub
        local.tee 2
        i64.const 2147483647
        i64.lt_u
        local.tee 4
        local.get 1
        i32.or
        if  ;; label = @3
          local.get 2
          i64.const 2147483647
          local.get 4
          select
          local.set 2
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          br 2 (;@1;)
        else
          i32.const -1
          return
        end
        unreachable
      end
    end
    local.get 0
    local.get 3
    i32.store
    local.get 2
    i32.wrap_i64)
  ;; Function 359
  (func $fn_359 (type 9) (param i32)
    (local i32)
    local.get 0
    i32.load
    local.set 1
    loop  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const 2
        i32.lt_s
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        i32.load
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.const 1
        i32.sub
        local.tee 1
        i32.store
        br 1 (;@1;)
      end
    end)
  ;; Function 360
  (func $fn_360 (type 7) (param i32 i64) (result i64)
    (local i64 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i64.const 32
        i64.shr_u
        local.tee 2
        i64.eqz
        i32.eqz
        local.get 2
        i32.wrap_i64
        i32.const 9
        i32.add
        i32.const 17
        i32.lt_u
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 1
          i64.const -38654705664
          i64.lt_u
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        block  ;; label = @3
          local.get 1
          i64.const -4294967296
          i64.lt_u
          br_if 0 (;@3;)
          local.get 1
          i32.wrap_i64
          local.tee 3
          i32.load16_u offset=6
          i32.const 4
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          i64.load offset=32
          local.tee 1
          i64.const 32
          i64.shr_u
          local.tee 2
          i64.eqz
          i32.eqz
          local.get 2
          i32.wrap_i64
          i32.const 9
          i32.add
          i32.const 17
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 1
          i64.const -38654705664
          i64.lt_u
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 0
        i32.const 10131
        i32.const 0
        call $fn_22
        i64.const 25769803776
        local.set 1
      end
      local.get 1
      return
    end
    local.get 1
    i32.wrap_i64
    local.tee 0
    local.get 0
    i32.load
    i32.const 1
    i32.add
    i32.store
    local.get 1)
  ;; Function 361
  (func $fn_361 (type 22) (param i32 i32 i32) (result i64)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    block (result i64)  ;; label = @1
      block  ;; label = @2
        local.get 1
        local.get 2
        call $fn_696
        local.tee 4
        i32.const 1073741824
        i32.ge_u
        if  ;; label = @3
          local.get 0
          i32.const 13201
          i32.const 0
          call $fn_54
          br 1 (;@2;)
        end
        local.get 2
        local.get 4
        i32.eq
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 2
          call $fn_117
          br 2 (;@1;)
        end
        local.get 0
        local.get 3
        i32.const 4
        i32.add
        local.tee 5
        local.get 2
        call $fn_67
        i32.eqz
        if  ;; label = @3
          local.get 1
          local.get 2
          i32.add
          local.set 0
          local.get 1
          local.get 4
          i32.add
          local.set 2
          local.get 5
          local.get 1
          local.get 4
          call $fn_277
          drop
          loop  ;; label = @4
            local.get 0
            local.get 2
            i32.gt_u
            if  ;; label = @5
              local.get 2
              i32.load8_s
              local.tee 1
              i32.const 0
              i32.ge_s
              if  ;; label = @6
                local.get 3
                i32.const 4
                i32.add
                local.get 1
                call $fn_53
                drop
                local.get 2
                i32.const 1
                i32.add
                local.set 2
                br 2 (;@4;)
              else
                block  ;; label = @7
                  local.get 2
                  local.get 0
                  local.get 2
                  i32.sub
                  local.get 3
                  i32.const 28
                  i32.add
                  call $fn_77
                  local.tee 1
                  i32.const 65535
                  i32.le_u
                  if  ;; label = @8
                    local.get 3
                    i32.load offset=28
                    local.set 2
                    br 1 (;@7;)
                  end
                  local.get 1
                  i32.const 1114111
                  i32.le_u
                  if  ;; label = @8
                    local.get 3
                    i32.load offset=28
                    local.set 2
                    local.get 3
                    i32.const 4
                    i32.add
                    local.get 1
                    i32.const 10
                    i32.shr_u
                    i32.const 55232
                    i32.add
                    call $fn_132
                    drop
                    local.get 1
                    i32.const 1023
                    i32.and
                    i32.const 56320
                    i32.or
                    local.set 1
                    br 1 (;@7;)
                  end
                  loop  ;; label = @8
                    i32.const 65533
                    local.set 1
                    local.get 0
                    local.get 2
                    i32.le_u
                    br_if 1 (;@7;)
                    local.get 2
                    i32.load8_s
                    i32.const -64
                    i32.lt_s
                    if  ;; label = @9
                      local.get 2
                      i32.const 1
                      i32.add
                      local.set 2
                      br 1 (;@8;)
                    end
                  end
                  loop  ;; label = @8
                    local.get 0
                    local.get 2
                    i32.const 1
                    i32.add
                    local.tee 2
                    i32.le_u
                    if  ;; label = @9
                      local.get 0
                      local.set 2
                      br 2 (;@7;)
                    end
                    local.get 2
                    i32.load8_s
                    i32.const -64
                    i32.lt_s
                    br_if 0 (;@8;)
                  end
                end
                local.get 3
                i32.const 4
                i32.add
                local.get 1
                call $fn_132
                drop
                br 2 (;@4;)
              end
              unreachable
            end
          end
          local.get 3
          i32.const 4
          i32.add
          call $fn_60
          br 2 (;@1;)
        end
        local.get 3
        i32.load offset=4
        i32.load offset=16
        local.tee 0
        i32.const 16
        i32.add
        local.get 3
        i32.load offset=8
        local.get 0
        i32.load offset=4
        call_indirect (type 0)
      end
      i64.const 25769803776
    end
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 362
  (func $fn_362 (type 14) (param i32 i32 i64) (result i32)
    (local i32 i64)
    block  ;; label = @1
      local.get 2
      i64.const -4294967296
      i64.lt_u
      br_if 0 (;@1;)
      local.get 2
      i32.wrap_i64
      local.tee 3
      i32.load16_u offset=6
      i32.const 10
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      i64.load offset=32
      local.tee 2
      i64.const 32
      i64.shr_u
      local.tee 4
      i64.eqz
      i32.eqz
      local.get 4
      i32.wrap_i64
      i32.const 9
      i32.add
      i32.const 17
      i32.lt_u
      i32.and
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      local.get 2
      call $fn_72
      return
    end
    local.get 0
    i32.const 6788
    i32.const 0
    call $fn_22
    i32.const -1)
  ;; Function 363
  ;; Direct call path from QTS_Eval
  (func $via_QTS_Eval_363 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block (result i32)  ;; label = @1
      block  ;; label = @2
        loop  ;; label = @3
          local.get 1
          i32.load8_u
          local.tee 3
          i32.eqz
          br_if 1 (;@2;)
          local.get 1
          i32.const 1
          i32.add
          local.set 1
          local.get 0
          i32.load8_u
          local.set 4
          local.get 0
          i32.const 1
          i32.add
          local.set 0
          local.get 3
          local.get 4
          i32.eq
          br_if 0 (;@3;)
        end
        i32.const 0
        br 1 (;@1;)
      end
      local.get 0
      i32.load8_s
      local.tee 1
      i32.const 0
      i32.lt_s
      if (result i32)  ;; label = @2
        local.get 0
        i32.const 6
        local.get 2
        i32.const 12
        i32.add
        call $fn_77
      else
        local.get 1
      end
      call $via_QTS_Eval_378
      i32.eqz
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 364
  (func $fn_364 (type 4) (param i32) (result i32)
    (local i32)
    i32.const -1
    local.set 1
    block  ;; label = @1
      local.get 0
      i32.const 123
      call $fn_43
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      i32.const 125
      i32.ne
      if  ;; label = @2
        local.get 0
        call $fn_113
        drop
        loop  ;; label = @3
          local.get 0
          i32.const 7
          call $fn_229
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=8
          i32.const 125
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 0
        call $fn_227
      end
      i32.const -1
      i32.const 0
      local.get 0
      call $fn_23
      select
      local.set 1
    end
    local.get 1)
  ;; Function 365
  (func $fn_365 (type 8) (param i32 i32 i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 2
    call $fn_83
    local.tee 0
    i32.const 0
    i32.ge_s
    if  ;; label = @1
      local.get 1
      i32.load offset=112
      local.get 0
      i32.const 20
      i32.mul
      i32.add
      local.tee 2
      local.get 2
      i32.load8_u offset=12
      i32.const 15
      i32.and
      local.get 3
      i32.const 4
      i32.shl
      i32.or
      i32.store8 offset=12
      local.get 2
      local.get 1
      i32.load offset=188
      local.tee 3
      i32.store offset=4
      local.get 2
      local.get 1
      i32.load offset=192
      i32.store offset=8
      local.get 1
      i32.load offset=204
      local.get 3
      i32.const 3
      i32.shl
      i32.add
      local.get 0
      i32.store offset=4
      local.get 1
      local.get 0
      i32.store offset=192
    end
    local.get 0)
  ;; Function 366
  (func $fn_366 (type 1) (param i32 i32 i32) (result i32)
    (local i32)
    local.get 0
    local.get 1
    i32.const 252
    i32.add
    i32.const 16
    local.get 1
    i32.const 248
    i32.add
    local.get 1
    i32.load offset=244
    i32.const 1
    i32.add
    call $fn_84
    i32.eqz
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load offset=244
      local.tee 3
      i32.const 1
      i32.add
      i32.store offset=244
      local.get 1
      i32.load offset=252
      local.get 3
      i32.const 4
      i32.shl
      i32.add
      local.tee 3
      i32.const -1
      i32.store
      local.get 3
      local.get 3
      i32.load8_u offset=4
      i32.const 248
      i32.and
      i32.store8 offset=4
      local.get 3
      local.get 1
      i32.load offset=188
      i32.store offset=8
      local.get 3
      local.get 0
      local.get 2
      call $fn_32
      i32.store offset=12
    end
    local.get 3)
  ;; Function 367
  (func $fn_367 (type 11) (param i32 i64) (result i32)
    (local i32)
    local.get 0
    i32.load
    local.get 0
    i32.load offset=52
    local.tee 2
    i32.const 308
    i32.add
    i32.const 8
    local.get 2
    i32.const 316
    i32.add
    local.get 2
    i32.load offset=312
    i32.const 1
    i32.add
    call $fn_84
    if  ;; label = @1
      local.get 0
      i32.load
      local.get 1
      call $fn_19
      i32.const -1
      return
    end
    local.get 2
    local.get 2
    i32.load offset=312
    local.tee 0
    i32.const 1
    i32.add
    i32.store offset=312
    local.get 2
    i32.load offset=308
    local.get 0
    i32.const 3
    i32.shl
    i32.add
    local.get 1
    i64.store
    local.get 0)
  ;; Function 368
  (func $fn_368 (type 9) (param i32)
    (local i32)
    local.get 0
    i32.load offset=52
    i32.const 182
    call $fn_20
    local.get 0
    i32.const 122
    call $fn_29
    local.get 0
    i32.load offset=52
    local.tee 1
    i32.const 256
    i32.add
    local.get 1
    i32.load16_u offset=188
    call $via_QTS_bjson_encode_26
    local.get 0
    i32.load offset=52
    i32.const 17
    call $fn_20
    local.get 0
    i32.const 104
    i32.const -1
    call $fn_35
    local.set 1
    local.get 0
    i32.load offset=52
    i32.const 182
    call $fn_20
    local.get 0
    i32.const 8
    call $fn_29
    local.get 0
    i32.load offset=52
    i32.const 256
    i32.add
    i32.const 0
    call $via_QTS_bjson_encode_26
    local.get 0
    i32.load offset=52
    i32.const 27
    call $fn_20
    local.get 0
    i32.load offset=52
    i32.const 36
    call $fn_20
    local.get 0
    i32.load offset=52
    i32.const 256
    i32.add
    i32.const 0
    call $via_QTS_bjson_encode_26
    local.get 0
    local.get 1
    call $fn_36
    local.get 0
    i32.load offset=52
    i32.const 14
    call $fn_20)
  ;; Function 369
  (func $fn_369 (type 16) (param i32 i32 i32 i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    call $fn_365
    local.tee 0
    i32.const 0
    i32.ge_s
    if  ;; label = @1
      local.get 1
      i32.load offset=112
      local.get 0
      i32.const 20
      i32.mul
      i32.add
      local.tee 1
      local.get 1
      i32.load8_u offset=12
      i32.const 244
      i32.and
      local.get 4
      i32.const 3
      i32.shl
      i32.or
      i32.const 3
      i32.or
      i32.store8 offset=12
    end
    local.get 0)
  ;; Function 370
  (func $fn_370 (type 4) (param i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      call $fn_152
      local.tee 0
      i32.const 35
      i32.sub
      local.tee 2
      i32.const 14
      i32.le_u
      i32.const 0
      i32.const 1
      local.get 2
      i32.shl
      i32.const 28773
      i32.and
      select
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.const 106
          i32.sub
          br_table 2 (;@1;) 1 (;@2;) 1 (;@2;) 2 (;@1;) 0 (;@3;)
        end
        local.get 0
        i32.const 234
        i32.sub
        i32.const 2
        i32.lt_u
        br_if 1 (;@1;)
      end
      i32.const 1
      local.set 1
    end
    local.get 1)
  ;; Function 371
  (func $fn_371 (type 8) (param i32 i32 i32 i32) (result i32)
    local.get 0
    i32.const 12
    call $fn_39
    local.tee 0
    if  ;; label = @1
      local.get 0
      local.get 3
      i32.store offset=8
      local.get 0
      local.get 2
      i32.store offset=4
      local.get 0
      local.get 1
      i32.load offset=16
      i32.store
      local.get 1
      local.get 0
      i32.store offset=16
    end
    local.get 0)
  ;; Function 372
  (func $fn_372 (type 60) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 1
    i32.load offset=320
    local.tee 9
    i32.const 65534
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.const 8216
      i32.const 0
      call $fn_54
      i32.const -1
      return
    end
    i32.const -1
    local.set 8
    local.get 0
    local.get 1
    i32.const 328
    i32.add
    i32.const 8
    local.get 1
    i32.const 324
    i32.add
    local.get 9
    i32.const 1
    i32.add
    call $fn_84
    if (result i32)  ;; label = @1
      i32.const -1
    else
      local.get 1
      local.get 1
      i32.load offset=320
      local.tee 8
      i32.const 1
      i32.add
      i32.store offset=320
      local.get 1
      i32.load offset=328
      local.get 8
      i32.const 3
      i32.shl
      i32.add
      local.tee 8
      local.get 3
      i32.store16 offset=2
      local.get 8
      local.get 8
      i32.load16_u
      i32.const 61664
      i32.and
      local.get 2
      i32.or
      local.get 5
      i32.const 4
      i32.shl
      i32.or
      local.get 6
      i32.const 3
      i32.shl
      i32.or
      local.get 7
      i32.const 8
      i32.shl
      i32.or
      i32.store16
      local.get 8
      local.get 0
      local.get 4
      call $fn_32
      i32.store offset=4
      local.get 1
      i32.load offset=320
      i32.const 1
      i32.sub
    end)
  ;; Function 373
  (func $fn_373 (type 1) (param i32 i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 1
      i32.load offset=160
      local.tee 3
      i32.const 0
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      local.get 2
      call $fn_83
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 3
      i32.store offset=160
      local.get 3
      i32.const 20
      i32.mul
      local.tee 0
      local.get 1
      i32.load offset=112
      i32.add
      local.tee 2
      local.get 2
      i32.load8_u offset=12
      i32.const 15
      i32.and
      i32.const 64
      i32.or
      i32.store8 offset=12
      local.get 1
      i32.load8_u offset=106
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=112
      local.get 0
      i32.add
      local.tee 0
      local.get 0
      i32.load8_u offset=12
      i32.const 1
      i32.or
      i32.store8 offset=12
    end
    local.get 3)
  ;; Function 374
  (func $fn_374 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 1
      i32.load offset=152
      local.tee 2
      i32.const 0
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.const 81
      call $fn_83
      local.tee 2
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.store offset=152
    end
    local.get 2)
  ;; Function 375
  (func $fn_375 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.const 126
    call $fn_73
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.const 17744
      i32.const 0
      call $via_QTS_Dump_27
      i32.const -1
      return
    end
    i32.const -1
    local.set 4
    block  ;; label = @1
      local.get 0
      call $fn_23
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      i32.const -127
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.const 17728
        i32.const 0
        call $via_QTS_Dump_27
        i32.const -1
        return
      end
      local.get 0
      i32.load
      local.get 0
      i64.load offset=16
      call $fn_49
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      call $fn_23
      local.get 0
      i32.load
      local.set 2
      if  ;; label = @2
        local.get 2
        local.get 3
        call $fn_25
        i32.const -1
        return
      end
      local.get 2
      local.get 1
      local.get 3
      call $fn_611
      local.set 2
      local.get 0
      i32.load
      local.get 3
      call $fn_25
      local.get 2
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      i32.const -57
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.load offset=28
        local.get 2
        i32.const 4
        i32.shl
        i32.add
        call $fn_610
        br_if 1 (;@1;)
      end
      local.get 2
      local.set 4
    end
    local.get 4)
  ;; Function 376
  (func $fn_376 (type 4) (param i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        local.tee 1
        i32.const 0
        i32.ge_s
        br_if 0 (;@2;)
        local.get 1
        i32.const 2147483647
        i32.and
        local.set 2
        local.get 0
        i32.const 16
        i32.add
        local.set 3
        i32.const 0
        local.set 0
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.ge_s
          br_if 1 (;@2;)
          block  ;; label = @4
            local.get 3
            local.get 0
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            local.tee 1
            i32.const 63488
            i32.and
            i32.const 55296
            i32.ne
            if  ;; label = @5
              local.get 0
              local.set 1
              br 1 (;@4;)
            end
            local.get 1
            i32.const 56320
            i32.and
            i32.const 55296
            i32.ne
            br_if 3 (;@1;)
            local.get 0
            i32.const 1
            i32.add
            local.tee 1
            local.get 2
            i32.ge_s
            br_if 3 (;@1;)
            local.get 3
            local.get 1
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            i32.const 64512
            i32.and
            i32.const 56320
            i32.ne
            br_if 3 (;@1;)
          end
          local.get 1
          i32.const 1
          i32.add
          local.set 0
          br 0 (;@3;)
        end
        unreachable
      end
      i32.const -1
      local.set 0
    end
    local.get 0)
  ;; Function 377
  (func $fn_377 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 4
    global.set 0
    local.get 0
    i32.load offset=52
    local.set 6
    local.get 0
    i32.load
    local.set 9
    local.get 4
    i32.const 0
    i32.store offset=44
    local.get 0
    i32.load offset=12
    local.set 17
    local.get 6
    local.get 6
    i32.load8_u offset=106
    local.tee 20
    i32.const 1
    i32.or
    i32.store8 offset=106
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          call $fn_23
          br_if 0 (;@3;)
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=8
              i32.const -125
              i32.eq
              if  ;; label = @6
                local.get 0
                i32.load offset=24
                i32.eqz
                br_if 1 (;@5;)
                local.get 0
                call $fn_230
                br 3 (;@3;)
              end
              local.get 1
              local.get 2
              i32.const 2
              i32.eq
              i32.or
              br_if 1 (;@4;)
              local.get 0
              i32.const 15331
              i32.const 0
              call $via_QTS_Dump_27
              br 2 (;@3;)
            end
            local.get 9
            local.get 0
            i32.load offset=16
            call $fn_32
            local.set 11
            local.get 0
            call $fn_23
            br_if 2 (;@2;)
          end
          local.get 1
          i32.eqz
          if  ;; label = @4
            local.get 9
            local.get 11
            i32.const 128
            local.get 11
            select
            call $fn_32
            local.set 12
          end
          local.get 0
          call $fn_113
          drop
          block (result i32)  ;; label = @4
            local.get 0
            i32.load offset=8
            local.tee 18
            i32.const -52
            i32.eq
            if  ;; label = @5
              local.get 0
              call $fn_23
              br_if 3 (;@2;)
              local.get 0
              call $fn_305
              br_if 3 (;@2;)
              i32.const 1
              br 1 (;@4;)
            end
            local.get 0
            i32.load offset=52
            i32.const 6
            call $fn_20
            i32.const 0
          end
          local.set 1
          local.get 11
          if  ;; label = @4
            local.get 0
            local.get 6
            local.get 11
            i32.const 2
            call $fn_168
            i32.const 0
            i32.lt_s
            br_if 2 (;@2;)
          end
          local.get 0
          i32.const 123
          call $fn_43
          br_if 1 (;@2;)
          local.get 4
          i32.const 20
          i32.add
          local.set 19
          local.get 0
          call $fn_113
          drop
          local.get 0
          i32.load offset=52
          i32.const 2
          call $fn_20
          local.get 6
          i32.load offset=260
          local.set 21
          local.get 0
          i32.load offset=52
          i32.const 256
          i32.add
          i32.const 0
          call $via_QTS_bjson_encode_31
          local.get 0
          i32.load offset=52
          i32.const 83
          call $fn_20
          local.get 0
          local.get 11
          i32.const 22
          i32.const 47
          local.get 12
          select
          local.get 11
          select
          call $fn_29
          local.get 0
          i32.load offset=52
          i32.const 256
          i32.add
          local.get 1
          call $fn_21
          local.get 6
          i32.load offset=280
          local.set 22
          i32.const 0
          local.set 1
          loop  ;; label = @4
            local.get 1
            i32.const 2
            i32.eq
            if  ;; label = @5
              i32.const 9
              i32.const 8
              local.get 18
              i32.const -52
              i32.eq
              select
              local.set 23
              block  ;; label = @6
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 4
                    local.set 1
                    block (result i32)  ;; label = @9
                      block  ;; label = @10
                        local.get 0
                        i32.load offset=8
                        local.tee 3
                        i32.const -42
                        i32.ne
                        if  ;; label = @11
                          local.get 3
                          i32.const 59
                          i32.ne
                          if  ;; label = @12
                            i32.const 0
                            local.set 10
                            local.get 3
                            i32.const 125
                            i32.ne
                            br_if 2 (;@10;)
                            local.get 7
                            i32.eqz
                            br_if 4 (;@8;)
                            local.get 7
                            i32.load offset=8
                            local.set 1
                            br 6 (;@6;)
                          end
                          local.get 0
                          call $fn_23
                          i32.eqz
                          br_if 4 (;@7;)
                          br 9 (;@2;)
                        end
                        i32.const 0
                        local.set 10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 0
                            i32.load offset=44
                            i32.const 1
                            call $fn_99
                            local.tee 3
                            i32.const 59
                            i32.sub
                            br_table 2 (;@10;) 1 (;@11;) 2 (;@10;) 0 (;@12;)
                          end
                          local.get 3
                          i32.const 40
                          i32.eq
                          local.get 3
                          i32.const 125
                          i32.eq
                          i32.or
                          br_if 1 (;@10;)
                        end
                        local.get 0
                        call $fn_23
                        br_if 8 (;@2;)
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 0
                            i32.load offset=8
                            local.tee 1
                            i32.const 123
                            i32.ne
                            if  ;; label = @13
                              local.get 1
                              i32.const 59
                              i32.sub
                              br_table 1 (;@12;) 2 (;@11;) 1 (;@12;) 2 (;@11;)
                            end
                            local.get 0
                            local.get 4
                            i32.load offset=20
                            local.tee 5
                            if (result i32)  ;; label = @13
                              local.get 5
                            else
                              local.get 0
                              local.get 19
                              call $fn_453
                              br_if 11 (;@2;)
                              local.get 4
                              i32.load offset=20
                            end
                            i32.store offset=52
                            local.get 0
                            i32.const 7
                            i32.const 0
                            local.get 0
                            i32.load offset=12
                            i32.const 0
                            local.get 4
                            i32.const 48
                            i32.add
                            call $fn_266
                            i32.const 0
                            i32.lt_s
                            br_if 10 (;@2;)
                            local.get 0
                            call $fn_113
                            drop
                            local.get 0
                            i32.load offset=52
                            i32.const 182
                            call $fn_20
                            local.get 0
                            i32.const 8
                            call $fn_29
                            local.get 0
                            i32.load offset=52
                            i32.const 256
                            i32.add
                            i32.const 0
                            call $via_QTS_bjson_encode_26
                            local.get 0
                            i32.load offset=52
                            i32.const 27
                            call $fn_20
                            local.get 0
                            i32.load offset=52
                            i32.const 36
                            call $fn_20
                            local.get 0
                            i32.load offset=52
                            i32.const 256
                            i32.add
                            i32.const 0
                            call $via_QTS_bjson_encode_26
                            local.get 0
                            i32.load offset=52
                            i32.const 14
                            call $fn_20
                            local.get 0
                            call $fn_227
                            local.get 0
                            local.get 0
                            i32.load offset=52
                            i32.load offset=4
                            i32.store offset=52
                            br 5 (;@7;)
                          end
                          local.get 4
                          i32.const 44
                          i32.store offset=44
                          local.get 0
                          i32.load offset=12
                          local.set 16
                          local.get 4
                          local.set 1
                          i32.const 0
                          local.set 8
                          i32.const 44
                          br 2 (;@9;)
                        end
                        local.get 0
                        i32.load offset=52
                        i32.const 27
                        call $fn_20
                        i32.const 1
                        local.set 10
                        local.get 19
                        local.set 1
                      end
                      local.get 0
                      i32.load offset=12
                      local.set 16
                      local.get 0
                      local.get 4
                      i32.const 44
                      i32.add
                      i32.const 1
                      i32.const 0
                      i32.const 1
                      call $fn_452
                      local.tee 8
                      i32.const 0
                      i32.lt_s
                      br_if 7 (;@2;)
                      local.get 4
                      i32.load offset=44
                    end
                    local.tee 5
                    i32.const 64
                    i32.ne
                    local.get 10
                    i32.or
                    i32.const 1
                    local.get 8
                    i32.const 2147483631
                    i32.and
                    local.tee 14
                    select
                    i32.eqz
                    local.get 5
                    i32.const 124
                    i32.eq
                    i32.or
                    local.get 10
                    local.get 5
                    i32.const 63
                    i32.eq
                    i32.and
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      i32.const 15271
                      i32.const 0
                      call $via_QTS_Dump_27
                      br 7 (;@2;)
                    end
                    local.get 8
                    i32.const 16
                    i32.and
                    local.set 13
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 8
                            i32.const 2147483630
                            i32.and
                            i32.const 2
                            i32.eq
                            if  ;; label = @13
                              local.get 13
                              if  ;; label = @14
                                block  ;; label = @15
                                  local.get 6
                                  local.get 5
                                  local.get 6
                                  i32.load offset=188
                                  call $fn_451
                                  local.tee 3
                                  i32.const 0
                                  i32.ge_s
                                  if  ;; label = @16
                                    local.get 6
                                    i32.load offset=112
                                    local.get 3
                                    i32.const 20
                                    i32.mul
                                    i32.add
                                    local.tee 24
                                    i32.load8_u offset=12
                                    local.tee 15
                                    i32.const 4
                                    i32.shr_u
                                    local.tee 3
                                    i32.const 9
                                    i32.le_u
                                    i32.const 0
                                    i32.const 1
                                    local.get 3
                                    i32.shl
                                    i32.const 608
                                    i32.and
                                    select
                                    local.get 14
                                    i32.const 5
                                    i32.add
                                    local.get 3
                                    i32.eq
                                    i32.or
                                    local.get 3
                                    i32.const 10
                                    local.get 14
                                    i32.sub
                                    i32.eq
                                    local.get 10
                                    local.get 15
                                    i32.const 3
                                    i32.shr_u
                                    i32.const 1
                                    i32.and
                                    i32.ne
                                    i32.and
                                    i32.or
                                    br_if 4 (;@12;)
                                    local.get 24
                                    local.get 15
                                    i32.const 15
                                    i32.and
                                    i32.const 144
                                    i32.or
                                    i32.store8 offset=12
                                    br 1 (;@15;)
                                  end
                                  local.get 0
                                  i32.load
                                  local.get 6
                                  local.get 5
                                  local.get 14
                                  i32.const 5
                                  i32.add
                                  local.get 10
                                  call $fn_369
                                  i32.const 0
                                  i32.lt_s
                                  br_if 13 (;@2;)
                                end
                                local.get 1
                                i32.const 1
                                i32.store offset=8
                              end
                              local.get 0
                              local.get 14
                              i32.const 2
                              i32.add
                              i32.const 0
                              local.get 16
                              i32.const 0
                              local.get 4
                              i32.const 48
                              i32.add
                              call $fn_266
                              br_if 11 (;@2;)
                              local.get 13
                              if  ;; label = @14
                                local.get 4
                                i32.load offset=48
                                i32.const 1
                                i32.store offset=184
                                local.get 0
                                i32.load offset=52
                                i32.const 77
                                call $fn_20
                                local.get 0
                                i32.load offset=52
                                i32.const 187
                                call $fn_20
                                block  ;; label = @15
                                  local.get 14
                                  i32.const 2
                                  i32.ne
                                  if  ;; label = @16
                                    local.get 9
                                    local.get 5
                                    call $fn_607
                                    local.tee 1
                                    i32.eqz
                                    br_if 14 (;@2;)
                                    local.get 0
                                    local.get 1
                                    call $fn_29
                                    local.get 0
                                    i32.load
                                    local.get 6
                                    local.get 1
                                    i32.const 8
                                    local.get 10
                                    call $fn_369
                                    local.get 9
                                    local.get 1
                                    call $fn_25
                                    i32.const 0
                                    i32.ge_s
                                    br_if 1 (;@15;)
                                    br 14 (;@2;)
                                  end
                                  local.get 0
                                  local.get 5
                                  call $fn_29
                                end
                                local.get 0
                                i32.load offset=52
                                local.tee 1
                                i32.const 256
                                i32.add
                                local.get 1
                                i32.load16_u offset=188
                                call $via_QTS_bjson_encode_26
                                br 5 (;@9;)
                              end
                              local.get 0
                              i32.load offset=52
                              local.set 1
                              block  ;; label = @14
                                local.get 5
                                i32.eqz
                                if  ;; label = @15
                                  local.get 1
                                  i32.const 82
                                  call $fn_20
                                  br 1 (;@14;)
                                end
                                local.get 1
                                i32.const 81
                                call $fn_20
                                local.get 0
                                local.get 5
                                call $fn_29
                              end
                              local.get 0
                              i32.load offset=52
                              i32.const 256
                              i32.add
                              local.get 8
                              i32.const 1
                              i32.sub
                              i32.const 255
                              i32.and
                              call $fn_21
                              br 4 (;@9;)
                            end
                            i32.const 6
                            local.set 3
                            i32.const 1
                            local.set 8
                            i32.const 0
                            local.set 15
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      local.get 14
                                      br_table 0 (;@17;) 2 (;@15;) 2 (;@15;) 2 (;@15;) 4 (;@13;) 3 (;@14;) 1 (;@16;) 2 (;@15;)
                                    end
                                    local.get 0
                                    i32.load offset=8
                                    i32.const 40
                                    i32.eq
                                    br_if 1 (;@15;)
                                    local.get 5
                                    i32.const 63
                                    i32.sub
                                    i32.const 1
                                    i32.le_u
                                    if  ;; label = @17
                                      local.get 0
                                      i32.const 15312
                                      i32.const 0
                                      call $via_QTS_Dump_27
                                      br 15 (;@2;)
                                    end
                                    local.get 13
                                    if  ;; label = @17
                                      local.get 6
                                      local.get 5
                                      local.get 6
                                      i32.load offset=188
                                      call $fn_451
                                      i32.const 0
                                      i32.ge_s
                                      br_if 5 (;@12;)
                                      local.get 0
                                      i32.load
                                      local.get 6
                                      local.get 5
                                      i32.const 5
                                      local.get 10
                                      call $fn_369
                                      i32.const 0
                                      i32.lt_s
                                      br_if 15 (;@2;)
                                      local.get 0
                                      i32.load offset=52
                                      i32.const 5
                                      call $fn_20
                                      local.get 0
                                      local.get 5
                                      call $fn_29
                                      local.get 0
                                      i32.load offset=52
                                      i32.const 187
                                      call $fn_20
                                      local.get 0
                                      local.get 5
                                      call $fn_29
                                      local.get 0
                                      i32.load offset=52
                                      local.tee 3
                                      i32.const 256
                                      i32.add
                                      local.get 3
                                      i32.load16_u offset=188
                                      call $via_QTS_bjson_encode_26
                                    end
                                    local.get 1
                                    i32.load
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 0
                                      local.get 1
                                      call $fn_453
                                      br_if 15 (;@2;)
                                    end
                                    block  ;; label = @17
                                      local.get 5
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 4
                                        i32.const 48
                                        i32.add
                                        local.tee 3
                                        local.get 1
                                        i32.load offset=4
                                        call $fn_223
                                        local.get 3
                                        i32.add
                                        i32.const 0
                                        i32.store8
                                        local.get 9
                                        local.get 10
                                        i32.const 120
                                        i32.or
                                        local.get 3
                                        call $fn_601
                                        local.tee 3
                                        i32.eqz
                                        br_if 16 (;@2;)
                                        local.get 0
                                        local.get 6
                                        local.get 3
                                        i32.const 2
                                        call $fn_168
                                        i32.const 0
                                        i32.lt_s
                                        if  ;; label = @19
                                          local.get 9
                                          local.get 3
                                          call $fn_25
                                          br 17 (;@2;)
                                        end
                                        local.get 0
                                        i32.load offset=52
                                        i32.const 112
                                        call $fn_20
                                        local.get 0
                                        i32.load offset=52
                                        i32.const 187
                                        call $fn_20
                                        local.get 0
                                        local.get 3
                                        call $fn_29
                                        local.get 0
                                        i32.load offset=52
                                        local.tee 8
                                        i32.const 256
                                        i32.add
                                        local.get 8
                                        i32.load16_u offset=188
                                        call $via_QTS_bjson_encode_26
                                        local.get 0
                                        local.get 1
                                        i32.load
                                        local.tee 8
                                        i32.store offset=52
                                        local.get 8
                                        i32.const 182
                                        call $fn_20
                                        local.get 0
                                        i32.const 8
                                        call $fn_29
                                        local.get 0
                                        i32.load offset=52
                                        i32.const 256
                                        i32.add
                                        i32.const 0
                                        call $via_QTS_bjson_encode_26
                                        local.get 0
                                        i32.load offset=52
                                        i32.const 182
                                        call $fn_20
                                        local.get 0
                                        local.get 3
                                        call $fn_29
                                        local.get 0
                                        i32.load offset=52
                                        local.tee 8
                                        i32.const 256
                                        i32.add
                                        local.get 8
                                        i32.load16_u offset=188
                                        call $via_QTS_bjson_encode_26
                                        local.get 1
                                        local.get 1
                                        i32.load offset=4
                                        i32.const 1
                                        i32.add
                                        i32.store offset=4
                                        local.get 9
                                        local.get 3
                                        call $fn_25
                                        br 1 (;@17;)
                                      end
                                      local.get 0
                                      local.get 1
                                      i32.load
                                      local.tee 1
                                      i32.store offset=52
                                      local.get 1
                                      i32.const 182
                                      call $fn_20
                                      local.get 0
                                      i32.const 8
                                      call $fn_29
                                      local.get 0
                                      i32.load offset=52
                                      i32.const 256
                                      i32.add
                                      i32.const 0
                                      call $via_QTS_bjson_encode_26
                                      local.get 13
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      local.get 0
                                      i32.load offset=52
                                      i32.const 182
                                      call $fn_20
                                      local.get 0
                                      local.get 5
                                      call $fn_29
                                      local.get 0
                                      i32.load offset=52
                                      local.tee 1
                                      i32.const 256
                                      i32.add
                                      local.get 1
                                      i32.load16_u offset=188
                                      call $via_QTS_bjson_encode_26
                                    end
                                    block  ;; label = @17
                                      local.get 0
                                      i32.load offset=8
                                      i32.const 61
                                      i32.eq
                                      if  ;; label = @18
                                        local.get 0
                                        call $fn_23
                                        br_if 16 (;@2;)
                                        local.get 0
                                        call $fn_82
                                        i32.eqz
                                        br_if 1 (;@17;)
                                        br 16 (;@2;)
                                      end
                                      local.get 0
                                      i32.load offset=52
                                      i32.const 6
                                      call $fn_20
                                    end
                                    block  ;; label = @17
                                      local.get 13
                                      if  ;; label = @18
                                        local.get 0
                                        i32.load offset=52
                                        call $fn_450
                                        local.get 0
                                        i32.load offset=52
                                        i32.const 66
                                        call $fn_20
                                        br 1 (;@17;)
                                      end
                                      local.get 5
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 0
                                        i32.load offset=52
                                        call $fn_450
                                        local.get 0
                                        i32.load offset=52
                                        i32.const 78
                                        call $fn_20
                                        local.get 0
                                        i32.load offset=52
                                        i32.const 14
                                        call $fn_20
                                        br 1 (;@17;)
                                      end
                                      local.get 0
                                      local.get 5
                                      call $fn_169
                                      local.get 0
                                      i32.load offset=52
                                      i32.const 73
                                      call $fn_20
                                      local.get 0
                                      local.get 5
                                      call $fn_29
                                    end
                                    local.get 0
                                    local.get 0
                                    i32.load offset=52
                                    i32.load offset=4
                                    i32.store offset=52
                                    local.get 0
                                    call $fn_188
                                    i32.eqz
                                    br_if 7 (;@9;)
                                    br 14 (;@2;)
                                  end
                                  i32.const 3
                                  local.set 8
                                  br 2 (;@13;)
                                end
                                i32.const 0
                                local.set 8
                                local.get 5
                                i32.const 64
                                i32.ne
                                local.get 10
                                i32.or
                                if  ;; label = @15
                                  br 2 (;@13;)
                                end
                                local.get 7
                                i32.eqz
                                if  ;; label = @15
                                  i32.const 1
                                  local.set 15
                                  local.get 23
                                  local.set 3
                                  br 2 (;@13;)
                                end
                                local.get 0
                                i32.const 16578
                                i32.const 0
                                call $via_QTS_Dump_27
                                br 12 (;@2;)
                              end
                              i32.const 2
                              local.set 8
                            end
                            local.get 13
                            if  ;; label = @13
                              local.get 1
                              i32.const 1
                              i32.store offset=8
                            end
                            local.get 0
                            local.get 3
                            local.get 8
                            local.get 16
                            i32.const 0
                            local.get 4
                            i32.const 40
                            i32.add
                            call $fn_266
                            br_if 10 (;@2;)
                            local.get 15
                            if  ;; label = @13
                              local.get 4
                              i32.load offset=40
                              local.set 7
                              br 4 (;@9;)
                            end
                            local.get 13
                            i32.eqz
                            br_if 2 (;@10;)
                            local.get 4
                            i32.load offset=40
                            i32.const 1
                            i32.store offset=184
                            local.get 6
                            local.get 5
                            local.get 6
                            i32.load offset=188
                            call $fn_451
                            i32.const 0
                            i32.lt_s
                            br_if 1 (;@11;)
                          end
                          local.get 0
                          i32.const 18149
                          i32.const 0
                          call $via_QTS_Dump_27
                          br 9 (;@2;)
                        end
                        local.get 0
                        i32.load
                        local.get 6
                        local.get 5
                        i32.const 6
                        local.get 10
                        call $fn_369
                        i32.const 0
                        i32.lt_s
                        br_if 8 (;@2;)
                        local.get 0
                        i32.load offset=52
                        i32.const 77
                        call $fn_20
                        local.get 0
                        i32.load offset=52
                        i32.const 74
                        call $fn_20
                        local.get 0
                        local.get 5
                        call $fn_29
                        local.get 0
                        i32.load offset=52
                        i32.const 187
                        call $fn_20
                        local.get 0
                        local.get 5
                        call $fn_29
                        local.get 0
                        i32.load offset=52
                        local.tee 1
                        i32.const 256
                        i32.add
                        local.get 1
                        i32.load16_u offset=188
                        call $via_QTS_bjson_encode_26
                        br 1 (;@9;)
                      end
                      local.get 0
                      i32.load offset=52
                      local.set 1
                      block  ;; label = @10
                        local.get 5
                        i32.eqz
                        if  ;; label = @11
                          local.get 1
                          i32.const 82
                          call $fn_20
                          br 1 (;@10;)
                        end
                        local.get 1
                        i32.const 81
                        call $fn_20
                        local.get 0
                        local.get 5
                        call $fn_29
                      end
                      local.get 0
                      i32.load offset=52
                      i32.const 256
                      i32.add
                      i32.const 0
                      call $fn_21
                    end
                    local.get 10
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=52
                      i32.const 27
                      call $fn_20
                    end
                    local.get 9
                    local.get 4
                    i32.load offset=44
                    call $fn_25
                    local.get 4
                    i32.const 0
                    i32.store offset=44
                    br 1 (;@7;)
                  end
                end
                local.get 0
                i32.load
                local.get 0
                i32.load offset=52
                i32.const 0
                i32.const 0
                local.get 0
                i32.load offset=4
                local.get 0
                i32.load offset=12
                local.get 0
                i32.const 68
                i32.add
                call $fn_386
                local.tee 7
                i32.eqz
                br_if 4 (;@2;)
                local.get 0
                local.get 7
                i32.store offset=52
                local.get 7
                i32.const 1
                i32.store offset=88
                local.get 7
                i64.const 1
                i64.store offset=48 align=4
                local.get 7
                i64.const 4294967297
                i64.store offset=76 align=4
                local.get 0
                call $fn_113
                drop
                local.get 7
                local.get 7
                i32.load offset=188
                i32.store offset=240
                block (result i32)  ;; label = @7
                  local.get 18
                  i32.const -52
                  i32.eq
                  if  ;; label = @8
                    local.get 7
                    i32.const 1
                    i32.store offset=84
                    local.get 7
                    i64.const 4294967297
                    i64.store offset=92 align=4
                    local.get 7
                    i32.const 1
                    i32.store offset=72
                    local.get 0
                    i32.load offset=52
                    i32.const 44
                    call $fn_20
                    local.get 0
                    i32.load offset=52
                    i32.const 187
                    call $fn_20
                    local.get 0
                    i32.const 8
                    call $fn_29
                    local.get 0
                    i32.load offset=52
                    i32.const 256
                    i32.add
                    i32.const 0
                    call $via_QTS_bjson_encode_26
                    i32.const 2304
                    br 1 (;@7;)
                  end
                  local.get 0
                  i32.load offset=52
                  i32.const 43
                  call $fn_20
                  i32.const 2048
                end
                local.set 1
                local.get 0
                call $fn_368
                local.get 7
                local.get 1
                i32.store16 offset=104
                local.get 0
                i32.const 0
                call $fn_268
                local.get 0
                local.get 7
                i32.load offset=4
                i32.store offset=52
                local.get 7
                local.get 0
                i64.const 8589934592
                call $fn_367
                local.tee 1
                i32.store offset=8
              end
              local.get 6
              i32.load offset=256
              local.get 21
              i32.add
              local.get 1
              i32.store align=1
              local.get 6
              i32.load8_u offset=364
              i32.const 2
              i32.and
              i32.eqz
              if  ;; label = @6
                local.get 9
                i32.load offset=16
                local.tee 1
                i32.const 16
                i32.add
                local.get 7
                i32.load offset=404
                local.get 1
                i32.load offset=4
                call_indirect (type 0)
                local.get 7
                local.get 0
                i32.load offset=44
                local.get 17
                i32.sub
                local.tee 1
                i32.store offset=408
                local.get 7
                local.get 9
                local.get 17
                local.get 1
                call $fn_397
                local.tee 1
                i32.store offset=404
                local.get 1
                i32.eqz
                br_if 4 (;@2;)
              end
              local.get 0
              call $fn_23
              br_if 3 (;@2;)
              local.get 4
              i32.load offset=8
              if  ;; label = @6
                local.get 0
                i32.load offset=52
                i32.const 17
                call $fn_20
                local.get 0
                i32.load offset=52
                i32.const 7
                call $fn_20
                local.get 0
                i32.load offset=52
                i32.const 27
                call $fn_20
                local.get 0
                i32.load offset=52
                i32.const 46
                call $fn_20
                local.get 4
                i32.load
                local.tee 1
                if (result i32)  ;; label = @7
                  local.get 1
                else
                  local.get 0
                  local.get 4
                  call $fn_453
                  br_if 5 (;@2;)
                  local.get 4
                  i32.load
                end
                i32.load offset=256
                local.get 4
                i32.load offset=12
                i32.add
                i32.const 10
                i32.store8
              end
              local.get 0
              local.get 6
              i32.const 122
              i32.const 2
              call $fn_168
              i32.const 0
              i32.lt_s
              br_if 3 (;@2;)
              block  ;; label = @6
                local.get 4
                i32.load
                local.tee 1
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  call $fn_599
                  br 1 (;@6;)
                end
                local.get 0
                i32.load offset=52
                i32.const 6
                call $fn_20
              end
              local.get 0
              i32.load offset=52
              i32.const 187
              call $fn_20
              local.get 0
              i32.const 122
              call $fn_29
              local.get 0
              i32.load offset=52
              local.tee 1
              i32.const 256
              i32.add
              local.get 1
              i32.load16_u offset=188
              call $via_QTS_bjson_encode_26
              local.get 0
              i32.load offset=52
              i32.const 14
              call $fn_20
              local.get 4
              i32.load offset=28
              if  ;; label = @6
                local.get 0
                i32.load offset=52
                i32.const 17
                call $fn_20
                local.get 0
                i32.load offset=52
                i32.const 17
                call $fn_20
                local.get 0
                i32.load offset=52
                i32.const 46
                call $fn_20
              end
              local.get 11
              if  ;; label = @6
                local.get 0
                i32.load offset=52
                i32.const 17
                call $fn_20
                local.get 0
                i32.load offset=52
                i32.const 187
                call $fn_20
                local.get 0
                local.get 11
                call $fn_29
                local.get 0
                i32.load offset=52
                i32.const 256
                i32.add
                local.get 6
                i32.load16_u offset=188
                call $via_QTS_bjson_encode_26
              end
              local.get 4
              i32.load offset=20
              local.tee 1
              if  ;; label = @6
                local.get 0
                i32.load offset=52
                i32.const 17
                call $fn_20
                local.get 0
                local.get 1
                call $fn_599
                local.get 0
                i32.load offset=52
                i32.const 36
                call $fn_20
                local.get 0
                i32.load offset=52
                i32.const 256
                i32.add
                i32.const 0
                call $via_QTS_bjson_encode_26
                local.get 0
                i32.load offset=52
                i32.const 14
                call $fn_20
              end
              local.get 0
              call $fn_227
              local.get 0
              call $fn_227
              block  ;; label = @6
                local.get 12
                if  ;; label = @7
                  local.get 0
                  local.get 6
                  local.get 12
                  i32.const 1
                  call $fn_168
                  i32.const 0
                  i32.lt_s
                  br_if 5 (;@2;)
                  local.get 0
                  i32.load offset=52
                  i32.const 187
                  call $fn_20
                  local.get 0
                  local.get 12
                  call $fn_29
                  local.get 0
                  i32.load offset=52
                  i32.const 256
                  i32.add
                  local.get 6
                  i32.load16_u offset=188
                  call $via_QTS_bjson_encode_26
                  br 1 (;@6;)
                end
                local.get 11
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=52
                i32.const 195
                call $fn_20
                local.get 0
                i32.load offset=52
                i32.const 256
                i32.add
                local.get 6
                i32.load offset=280
                local.get 22
                i32.sub
                i32.const 1
                i32.add
                call $via_QTS_bjson_encode_31
              end
              i32.const 0
              local.get 2
              i32.eqz
              br_if 4 (;@1;)
              drop
              i32.const 0
              local.get 0
              local.get 6
              i32.load offset=412
              local.get 12
              i32.const 22
              local.get 12
              local.get 2
              i32.const 1
              i32.ne
              select
              i32.const 0
              call $fn_231
              br_if 4 (;@1;)
              drop
              br 3 (;@2;)
            else
              local.get 4
              local.get 1
              i32.const 20
              i32.mul
              i32.add
              local.tee 3
              local.get 1
              i32.store offset=16
              local.get 3
              i32.const 0
              i32.store offset=8
              local.get 3
              i64.const 0
              i64.store align=4
              local.get 1
              i32.const 1
              i32.add
              local.set 1
              br 1 (;@4;)
            end
            unreachable
          end
          unreachable
        end
      end
      local.get 9
      local.get 4
      i32.load offset=44
      call $fn_25
      i32.const -1
    end
    local.get 9
    local.get 11
    call $fn_25
    local.get 9
    local.get 12
    call $fn_25
    local.get 6
    local.get 20
    i32.store8 offset=106
    local.get 4
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 378
  ;; Direct call path from QTS_Eval
  (func $via_QTS_Eval_378 (type 4) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 127
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.load8_u offset=53376
      i32.const 62
      i32.and
      return
    end
    i32.const 1
    local.set 1
    local.get 0
    i32.const -2
    i32.and
    i32.const 8204
    i32.ne
    if (result i32)  ;; label = @1
      local.get 0
      call $via_QTS_Eval_854
    else
      i32.const 1
    end)
  ;; Function 379
  (func $fn_379 (type 11) (param i32 i64) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 1
      i64.const -4294967296
      i64.lt_u
      br_if 0 (;@1;)
      local.get 1
      i32.wrap_i64
      local.tee 2
      i32.load16_u offset=6
      i32.const 18
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.const 32
      i32.add
      return
    end
    local.get 0
    i32.const 18
    call $fn_406
    i32.const 0)
  ;; Function 380
  ;; Direct call path from QTS_Dump
  (func $via_QTS_Dump_380 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    loop  ;; label = @1
      local.get 2
      local.get 3
      i32.eq
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.get 4
        local.get 1
        local.get 3
        i32.add
        i32.load8_s
        local.tee 6
        i32.const -65
        i32.gt_s
        i32.add
        local.get 6
        i32.const 255
        i32.and
        i32.const 10
        i32.eq
        local.tee 6
        select
        local.set 4
        local.get 3
        i32.const 1
        i32.add
        local.set 3
        local.get 5
        local.get 6
        i32.add
        local.set 5
        br 1 (;@1;)
      end
    end
    local.get 0
    local.get 4
    i32.store
    local.get 5)
  ;; Function 381
  (func $fn_381 (type 11) (param i32 i64) (result i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i64.const -4294967296
        i64.lt_u
        br_if 0 (;@2;)
        local.get 1
        i32.wrap_i64
        local.tee 3
        i32.load16_u offset=4
        local.tee 4
        i32.const 1024
        i32.and
        i32.eqz
        br_if 1 (;@1;)
        local.get 3
        i32.load16_u offset=6
        local.tee 5
        i32.const 21
        i32.sub
        i32.const 65535
        i32.and
        i32.const 11
        i32.le_u
        if  ;; label = @3
          local.get 3
          i32.load offset=32
          local.tee 0
          i32.load offset=24
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=12
          i32.load offset=32
          local.tee 0
          i32.load offset=4
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 0
          i32.load8_u offset=9
          i32.eqz
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 0
        i32.load offset=16
        i32.load offset=68
        local.get 5
        i32.const 24
        i32.mul
        i32.add
        i32.load offset=20
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=40
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        local.get 2
        call_indirect (type 11)
        local.set 2
      end
      local.get 2
      return
    end
    local.get 3
    local.get 4
    i32.const 65279
    i32.and
    i32.store16 offset=4
    i32.const 1)
  ;; Function 382
  (func $fn_382 (type 14) (param i32 i32 i64) (result i32)
    local.get 0
    local.get 1
    local.get 2
    call $fn_477
    local.tee 0
    if  ;; label = @1
      local.get 0
      i64.const 12884901888
      i64.store offset=32
    end
    local.get 0)
  ;; Function 383
  (func $fn_383 (type 69) (param i32 i32 i64 i32)
    (local i32)
    local.get 2
    i64.const -38654705664
    i64.ge_u
    if  ;; label = @1
      local.get 2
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
    local.get 3
    call $fn_395
    local.set 2
    local.get 0
    local.get 1
    i32.load offset=16
    local.get 2
    i32.const 0
    call $fn_644
    local.get 0
    local.get 2
    call $fn_19)
  ;; Function 384
  (func $fn_384 (type 42) (param i64) (result i64)
    (local i32 i32 i32 i64)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i64.const 32
          i64.shr_u
          local.tee 4
          i64.const 4294967288
          i64.ne
          if  ;; label = @4
            local.get 4
            i32.wrap_i64
            i32.const -1
            i32.ne
            br_if 1 (;@3;)
            local.get 0
            i32.wrap_i64
            local.tee 1
            local.get 1
            i32.load offset=16
            i32.const 1
            i32.add
            i32.store offset=16
            local.get 0
            return
          end
          local.get 0
          i32.wrap_i64
          local.tee 1
          i32.load offset=8
          local.tee 2
          i32.const 1073741823
          i32.and
          local.tee 3
          i32.const 1073741821
          i32.ge_u
          br_if 1 (;@2;)
          local.get 1
          local.get 3
          i32.const 1
          i32.add
          local.get 2
          i32.const -1073741824
          i32.and
          i32.or
          i32.store offset=8
          local.get 0
          return
        end
        local.get 0
        i64.const -4294967296
        i64.and
        i64.const 12884901888
        i64.ne
        br_if 1 (;@1;)
        local.get 0
        return
      end
      i32.const 21797
      i32.const 18527
      i32.const 50726
      i32.const 4489
      call $host_b
      unreachable
    end
    i32.const 22751
    i32.const 18527
    i32.const 50729
    i32.const 4489
    call $host_b
    unreachable)
  ;; Function 385
  (func $fn_385 (type 0) (param i32 i32)
    (local i32 i32 i32)
    local.get 1
    i32.const 16
    i32.add
    local.set 3
    local.get 1
    i32.load offset=20
    local.set 2
    loop  ;; label = @1
      local.get 2
      local.get 3
      i32.eq
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 24
        i32.sub
        local.set 4
        local.get 2
        i32.load offset=4
        local.set 2
        local.get 0
        local.get 4
        call $fn_385
        br 1 (;@1;)
      end
    end
    local.get 0
    i32.load offset=16
    local.get 1
    i32.load offset=256
    local.get 1
    i32.load offset=260
    local.get 1
    i32.load offset=288
    call $fn_766
    local.get 1
    i32.const 256
    i32.add
    call $fn_265
    local.get 0
    i32.load offset=16
    local.tee 2
    i32.const 16
    i32.add
    local.get 1
    i32.load offset=332
    local.get 2
    i32.load offset=4
    call_indirect (type 0)
    local.get 0
    i32.load offset=16
    local.tee 2
    i32.const 16
    i32.add
    local.get 1
    i32.load offset=292
    local.get 2
    i32.load offset=4
    call_indirect (type 0)
    local.get 0
    i32.load offset=16
    local.tee 2
    i32.const 16
    i32.add
    local.get 1
    i32.load offset=344
    local.get 2
    i32.load offset=4
    call_indirect (type 0)
    i32.const 0
    local.set 2
    loop  ;; label = @1
      local.get 1
      i32.load offset=308
      local.set 3
      local.get 2
      local.get 1
      i32.load offset=312
      i32.ge_s
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 3
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        i64.load
        call $fn_19
        local.get 2
        i32.const 1
        i32.add
        local.set 2
        br 1 (;@1;)
      end
    end
    local.get 0
    i32.load offset=16
    local.tee 2
    i32.const 16
    i32.add
    local.get 3
    local.get 2
    i32.load offset=4
    call_indirect (type 0)
    local.get 0
    local.get 1
    i32.load offset=108
    call $fn_25
    i32.const 0
    local.set 2
    loop  ;; label = @1
      local.get 1
      i32.load offset=112
      local.set 3
      local.get 2
      local.get 1
      i32.load offset=120
      i32.ge_s
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 3
        local.get 2
        i32.const 20
        i32.mul
        i32.add
        i32.load
        call $fn_25
        local.get 2
        i32.const 1
        i32.add
        local.set 2
        br 1 (;@1;)
      end
    end
    local.get 0
    i32.load offset=16
    local.tee 2
    i32.const 16
    i32.add
    local.get 3
    local.get 2
    i32.load offset=4
    call_indirect (type 0)
    i32.const 0
    local.set 2
    loop  ;; label = @1
      local.get 1
      i32.load offset=124
      local.set 3
      local.get 2
      local.get 1
      i32.load offset=132
      i32.ge_s
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 3
        local.get 2
        i32.const 20
        i32.mul
        i32.add
        i32.load
        call $fn_25
        local.get 2
        i32.const 1
        i32.add
        local.set 2
        br 1 (;@1;)
      end
    end
    local.get 0
    i32.load offset=16
    local.tee 2
    i32.const 16
    i32.add
    local.get 3
    local.get 2
    i32.load offset=4
    call_indirect (type 0)
    i32.const 0
    local.set 2
    loop  ;; label = @1
      local.get 1
      i32.load offset=252
      local.set 3
      local.get 2
      local.get 1
      i32.load offset=244
      i32.ge_s
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 3
        local.get 2
        i32.const 4
        i32.shl
        i32.add
        i32.load offset=12
        call $fn_25
        local.get 2
        i32.const 1
        i32.add
        local.set 2
        br 1 (;@1;)
      end
    end
    local.get 0
    i32.load offset=16
    local.tee 2
    i32.const 16
    i32.add
    local.get 3
    local.get 2
    i32.load offset=4
    call_indirect (type 0)
    i32.const 0
    local.set 2
    loop  ;; label = @1
      local.get 1
      i32.load offset=328
      local.set 3
      local.get 2
      local.get 1
      i32.load offset=320
      i32.ge_s
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 3
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        i32.load offset=4
        call $fn_25
        local.get 2
        i32.const 1
        i32.add
        local.set 2
        br 1 (;@1;)
      end
    end
    local.get 0
    i32.load offset=16
    local.tee 2
    i32.const 16
    i32.add
    local.get 3
    local.get 2
    i32.load offset=4
    call_indirect (type 0)
    local.get 1
    i32.load offset=204
    local.tee 2
    local.get 1
    i32.const 208
    i32.add
    i32.ne
    if  ;; label = @1
      local.get 0
      i32.load offset=16
      local.tee 3
      i32.const 16
      i32.add
      local.get 2
      local.get 3
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    local.get 1
    i32.load offset=368
    call $fn_25
    local.get 1
    i32.const 380
    i32.add
    call $fn_265
    local.get 0
    i32.load offset=16
    local.tee 2
    i32.const 16
    i32.add
    local.get 1
    i32.load offset=404
    local.get 2
    i32.load offset=4
    call_indirect (type 0)
    local.get 1
    i32.load offset=4
    if  ;; label = @1
      local.get 1
      i32.load offset=24
      local.tee 2
      local.get 1
      i32.load offset=28
      local.tee 3
      i32.store offset=4
      local.get 3
      local.get 2
      i32.store
      local.get 1
      i64.const 0
      i64.store offset=24 align=4
    end
    local.get 0
    i32.load offset=16
    local.tee 0
    i32.const 16
    i32.add
    local.get 1
    local.get 0
    i32.load offset=4
    call_indirect (type 0))
  ;; Function 386
  (func $fn_386 (type 41) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 420
    call $fn_63
    local.tee 7
    if  ;; label = @1
      local.get 7
      local.get 0
      i32.store
      local.get 7
      i32.const -1
      i32.store offset=8
      local.get 7
      local.get 1
      i32.store offset=4
      local.get 7
      local.get 7
      i32.const 16
      i32.add
      local.tee 8
      i32.store offset=20
      local.get 7
      local.get 8
      i32.store offset=16
      local.get 1
      if  ;; label = @2
        local.get 1
        i32.load offset=16
        local.tee 8
        local.get 7
        i32.const 24
        i32.add
        local.tee 9
        i32.store offset=4
        local.get 7
        local.get 1
        i32.const 16
        i32.add
        i32.store offset=28
        local.get 7
        local.get 8
        i32.store offset=24
        local.get 1
        local.get 9
        i32.store offset=16
        local.get 7
        local.get 1
        i32.load8_u offset=106
        i32.store8 offset=106
        local.get 7
        local.get 1
        i32.load offset=188
        i32.store offset=12
      end
      local.get 7
      local.get 7
      i32.load8_u offset=364
      i32.const -2
      i32.and
      local.get 0
      i32.load offset=16
      i32.load8_u offset=228
      i32.const 1
      i32.shr_u
      i32.const 1
      i32.and
      i32.or
      local.tee 1
      i32.store8 offset=364
      local.get 0
      i32.load offset=16
      i32.load8_u offset=228
      local.set 8
      local.get 7
      local.get 3
      i32.store offset=44
      local.get 7
      local.get 2
      i32.store offset=32
      local.get 7
      local.get 1
      i32.const 253
      i32.and
      i32.const 2
      i32.const 0
      local.get 8
      i32.const 3
      i32.and
      select
      i32.or
      i32.store8 offset=364
      local.get 0
      i32.load offset=16
      local.set 1
      local.get 7
      i64.const 0
      i64.store offset=264 align=4
      local.get 7
      i64.const 0
      i64.store offset=256 align=4
      local.get 7
      local.get 1
      i32.store offset=276
      local.get 7
      i32.const -1
      i32.store offset=280
      local.get 7
      i32.const 69
      i32.store offset=272
      local.get 7
      i32.const 0
      i32.store offset=108
      local.get 7
      i32.const 144
      i32.add
      i32.const 255
      i32.const 40
      memory.fill
      local.get 7
      i64.const 4294967300
      i64.store offset=196 align=4
      local.get 7
      local.get 7
      i32.const 208
      i32.add
      i32.store offset=204
      local.get 7
      i64.const -1
      i64.store offset=208 align=4
      local.get 7
      i32.const -1
      i32.store offset=240
      local.get 7
      i64.const -4294967296
      i64.store offset=188 align=4
      local.get 7
      local.get 0
      local.get 4
      call $fn_139
      i32.store offset=368
      local.get 6
      i32.load offset=12
      local.set 1
      local.get 7
      local.get 6
      i32.store offset=376
      local.get 7
      local.get 5
      local.get 1
      i32.sub
      i32.store offset=372
      local.get 0
      i32.load offset=16
      local.set 0
      local.get 7
      i64.const 0
      i64.store offset=388 align=4
      local.get 7
      i64.const 0
      i64.store offset=380 align=4
      local.get 7
      local.get 0
      i32.store offset=400
      local.get 7
      i32.const 52
      i32.store offset=396
      local.get 7
      local.get 5
      i32.store offset=284
    end
    local.get 7)
  ;; Function 387
  ;; Direct call path from QTS_bjson_decode
  (func $via_QTS_bjson_decode_387 (type 27) (param i32 i64 i64 i32 i32) (result i64)
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    i32.const 0
    i32.const 44
    i32.const 1
    call $fn_298)
  ;; Function 388
  ;; Direct call path from QTS_bjson_decode
  (func $via_QTS_bjson_decode_388 (type 27) (param i32 i64 i64 i32 i32) (result i64)
    (local i64 i64 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.get 1
        local.get 3
        call $fn_86
        local.tee 1
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 2
          i32.wrap_i64
          local.tee 8
          call $via_QTS_bjson_decode_93
          i32.eqz
          if  ;; label = @4
            local.get 8
            i32.load offset=32
            local.tee 9
            i32.load offset=12
            i32.load offset=32
            local.set 10
            local.get 0
            local.get 4
            i64.extend_i32_u
            local.tee 6
            local.get 3
            i32.const 25639
            i32.add
            i64.load8_u
            i64.shl
            call $via_QTS_bjson_decode_491
            local.tee 5
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 3 (;@1;)
            local.get 8
            call $via_QTS_bjson_decode_93
            i32.eqz
            br_if 1 (;@3;)
            local.get 0
            local.get 5
            call $fn_19
          end
          local.get 0
          call $via_QTS_bjson_decode_147
          br 2 (;@1;)
        end
        block (result i32)  ;; label = @3
          i32.const 0
          local.get 5
          i64.const -4294967296
          i64.lt_u
          br_if 0 (;@3;)
          drop
          i32.const 0
          local.get 5
          i32.wrap_i64
          local.tee 7
          i32.load16_u offset=6
          i32.const 19
          i32.ne
          br_if 0 (;@3;)
          drop
          local.get 7
          i32.load offset=32
        end
        local.set 7
        local.get 0
        local.get 1
        local.get 5
        i64.const 0
        local.get 6
        i32.const 0
        call $via_QTS_bjson_decode_490
        br_if 1 (;@1;)
        local.get 8
        i32.load16_u offset=6
        local.get 3
        i32.ne
        if  ;; label = @3
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 3
            local.get 4
            i32.eq
            br_if 2 (;@2;)
            local.get 0
            local.get 2
            local.get 3
            call $fn_163
            local.tee 5
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 3 (;@1;)
            local.get 0
            local.get 1
            local.get 3
            local.get 5
            call $via_QTS_bjson_decode_273
            local.get 3
            i32.const 1
            i32.add
            local.set 3
            i32.const 0
            i32.ge_s
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        local.get 7
        i32.load
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 7
        i32.load offset=12
        local.get 10
        i32.load offset=12
        local.get 9
        i32.load offset=16
        i32.add
        local.get 0
        memory.copy
      end
      local.get 1
      return
    end
    local.get 0
    local.get 1
    call $fn_19
    i64.const 25769803776)
  ;; Function 389
  ;; Direct call path from QTS_Dump
  (func $via_QTS_Dump_389 (type 11) (param i32 i64) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    local.get 2
    block (result i32)  ;; label = @1
      local.get 1
      i64.const 0
      i64.ge_s
      if  ;; label = @2
        local.get 2
        local.get 1
        call $fn_494
        br 1 (;@1;)
      end
      local.get 2
      i32.const 45
      i32.store8
      local.get 2
      i32.const 1
      i32.or
      i64.const 0
      local.get 1
      i64.sub
      call $fn_494
      i32.const 1
      i32.add
    end
    call $fn_117
    local.tee 1
    i64.const 25769803776
    i64.ne
    if  ;; label = @1
      local.get 0
      i32.load offset=16
      local.get 1
      i32.wrap_i64
      i32.const 1
      call $fn_326
      local.set 3
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0
    local.get 3)
  ;; Function 390
  ;; Direct call path from QTS_Dump
  (func $via_QTS_Dump_390 (type 70) (param i32 i64 i64 i64 i64 i32) (result i32)
    (local i64 i64 i64 i64 i64 i64 i64 i64 i64 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 18
    global.set 0
    block  ;; label = @1
      local.get 1
      i64.const -4294967296
      i64.lt_u
      br_if 0 (;@1;)
      local.get 1
      i32.wrap_i64
      local.tee 16
      i32.load16_u offset=6
      i32.const 2
      i32.eq
      if  ;; label = @2
        local.get 16
        i32.load8_u offset=5
        i32.const 8
        i32.and
        br_if 1 (;@1;)
      end
      i32.const 0
      local.set 16
    end
    local.get 2
    local.get 4
    i64.add
    local.set 13
    local.get 3
    local.get 4
    i64.add
    local.set 14
    local.get 5
    i32.const 0
    i32.ge_s
    local.set 5
    loop  ;; label = @1
      block  ;; label = @2
        local.get 4
        local.get 10
        i64.le_s
        if  ;; label = @3
          i32.const 0
          local.set 15
          br 1 (;@2;)
        end
        block (result i64)  ;; label = @3
          local.get 5
          i32.eqz
          if  ;; label = @4
            local.get 13
            local.get 10
            i64.const -1
            i64.xor
            local.tee 8
            i64.add
            local.set 9
            local.get 8
            local.get 14
            i64.add
            br 1 (;@3;)
          end
          local.get 2
          local.get 10
          i64.add
          local.set 9
          local.get 3
          local.get 10
          i64.add
        end
        local.set 11
        block  ;; label = @3
          block  ;; label = @4
            local.get 16
            i32.eqz
            br_if 0 (;@4;)
            local.get 16
            i32.load8_u offset=5
            i32.const 8
            i32.and
            i32.eqz
            local.get 11
            i64.const 0
            i64.lt_s
            i32.or
            br_if 0 (;@4;)
            local.get 16
            i64.load32_u offset=40
            local.tee 6
            local.get 11
            i64.le_u
            local.get 6
            local.get 9
            i64.le_u
            i32.or
            br_if 0 (;@4;)
            local.get 4
            local.get 10
            i64.sub
            local.set 7
            local.get 5
            i32.eqz
            if  ;; label = @5
              i64.const 0
              local.set 8
              local.get 7
              local.get 11
              i64.const 1
              i64.add
              local.tee 6
              local.get 6
              local.get 7
              i64.gt_s
              select
              local.tee 7
              local.get 9
              i64.const 1
              i64.add
              local.tee 6
              local.get 6
              local.get 7
              i64.gt_s
              select
              local.tee 7
              i64.const 0
              local.get 7
              i64.const 0
              i64.gt_s
              select
              local.set 12
              loop  ;; label = @6
                local.get 8
                local.get 12
                i64.eq
                br_if 3 (;@3;)
                local.get 16
                i32.load offset=36
                local.tee 15
                local.get 9
                local.get 8
                i64.sub
                i32.wrap_i64
                i32.const 3
                i32.shl
                i32.add
                local.set 17
                local.get 15
                local.get 11
                local.get 8
                i64.sub
                i32.wrap_i64
                i32.const 3
                i32.shl
                i32.add
                i64.load
                local.tee 6
                i64.const -38654705664
                i64.ge_u
                if  ;; label = @7
                  local.get 6
                  i32.wrap_i64
                  local.tee 15
                  local.get 15
                  i32.load
                  i32.const 1
                  i32.add
                  i32.store
                end
                local.get 0
                local.get 17
                local.get 6
                call $fn_33
                local.get 8
                i64.const 1
                i64.add
                local.set 8
                br 0 (;@6;)
              end
              unreachable
            end
            i64.const 0
            local.set 8
            local.get 7
            local.get 6
            local.get 11
            i64.sub
            local.tee 12
            local.get 7
            local.get 12
            i64.lt_s
            select
            local.tee 7
            local.get 6
            local.get 9
            i64.sub
            local.tee 6
            local.get 6
            local.get 7
            i64.gt_s
            select
            local.tee 7
            i64.const 0
            local.get 7
            i64.const 0
            i64.gt_s
            select
            local.set 12
            loop  ;; label = @5
              local.get 8
              local.get 12
              i64.eq
              br_if 2 (;@3;)
              local.get 16
              i32.load offset=36
              local.tee 15
              local.get 8
              local.get 9
              i64.add
              i32.wrap_i64
              i32.const 3
              i32.shl
              i32.add
              local.set 17
              local.get 15
              local.get 8
              local.get 11
              i64.add
              i32.wrap_i64
              i32.const 3
              i32.shl
              i32.add
              i64.load
              local.tee 6
              i64.const -38654705664
              i64.ge_u
              if  ;; label = @6
                local.get 6
                i32.wrap_i64
                local.tee 15
                local.get 15
                i32.load
                i32.const 1
                i32.add
                i32.store
              end
              local.get 0
              local.get 17
              local.get 6
              call $fn_33
              local.get 8
              i64.const 1
              i64.add
              local.set 8
              br 0 (;@5;)
            end
            unreachable
          end
          i32.const -1
          local.set 15
          local.get 0
          local.get 1
          local.get 11
          local.get 18
          i32.const 8
          i32.add
          call $via_QTS_Dump_92
          local.tee 17
          i32.const 0
          i32.lt_s
          br_if 1 (;@2;)
          block  ;; label = @4
            local.get 17
            if  ;; label = @5
              local.get 0
              local.get 1
              local.get 9
              local.get 18
              i64.load offset=8
              call $via_QTS_Dump_154
              i32.const 0
              i32.ge_s
              br_if 1 (;@4;)
              br 3 (;@2;)
            end
            local.get 0
            local.get 1
            local.get 9
            call $via_QTS_Dump_270
            i32.const 0
            i32.lt_s
            br_if 2 (;@2;)
          end
          i64.const 1
          local.set 7
        end
        local.get 7
        local.get 10
        i64.add
        local.set 10
        br 1 (;@1;)
      end
    end
    local.get 18
    i32.const 16
    i32.add
    global.set 0
    local.get 15)
  ;; Function 391
  (func $fn_391 (type 22) (param i32 i32 i32) (result i64)
    (local i64 i64 i32)
    local.get 0
    local.get 2
    i64.load
    local.tee 3
    call $fn_91
    local.tee 5
    i32.eqz
    if  ;; label = @1
      i64.const 25769803776
      return
    end
    local.get 0
    local.get 3
    i64.const 12884901888
    call $via_QTS_Eval_275
    local.tee 3
    i64.const -4294967296
    i64.and
    local.tee 4
    i64.const 25769803776
    i64.eq
    if  ;; label = @1
      local.get 3
      return
    end
    local.get 2
    i32.const 8
    i32.add
    local.set 2
    local.get 4
    i64.const 12884901888
    i64.eq
    if  ;; label = @1
      local.get 0
      i64.const 12884901888
      local.get 0
      local.get 2
      local.get 5
      i32.load16_u offset=6
      call $via_QTS_bjson_decode_493
      return
    end
    local.get 0
    local.get 3
    local.get 1
    i32.const 1
    i32.sub
    local.get 2
    call $fn_492
    local.get 0
    local.get 3
    call $fn_19)
  ;; Function 392
  (func $fn_392 (type 7) (param i32 i64) (result i64)
    (local i64 i32 i32)
    local.get 1
    i64.const 2147483648
    i64.ge_s
    if  ;; label = @1
      local.get 0
      i32.const 12831
      i32.const 0
      call $fn_50
      i64.const 25769803776
      return
    end
    local.get 0
    call $fn_66
    local.tee 2
    i64.const 25769803776
    i64.eq
    local.get 1
    i64.const 0
    i64.le_s
    i32.or
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 2
      i32.wrap_i64
      local.tee 3
      local.get 1
      i32.wrap_i64
      local.tee 4
      call $fn_281
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 0
        local.get 2
        call $fn_19
        i64.const 25769803776
        return
      end
      local.get 3
      local.get 4
      i32.store offset=40
    end
    local.get 2)
  ;; Function 393
  ;; Initial table slot: 15
  (func $fn_393 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.const 2
      call $fn_86
      local.tee 4
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          i64.load
          local.tee 1
          i64.const 32
          i64.shr_u
          local.tee 5
          i64.eqz
          i32.eqz
          local.get 5
          i32.wrap_i64
          i32.const 9
          i32.add
          i32.const 17
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 1
          i64.const -38654705664
          i64.ge_u
          if  ;; label = @4
            local.get 1
            i32.wrap_i64
            local.tee 2
            local.get 2
            i32.load
            i32.const 1
            i32.add
            i32.store
          end
          local.get 0
          local.get 7
          i32.const 12
          i32.add
          local.get 1
          i32.const 1
          call $fn_331
          br_if 1 (;@2;)
          local.get 0
          local.get 4
          i32.const 50
          block (result i64)  ;; label = @4
            local.get 7
            i32.load offset=12
            local.tee 2
            i32.const 0
            i32.ge_s
            if  ;; label = @5
              local.get 2
              i64.extend_i32_u
              br 1 (;@4;)
            end
            i64.const -42949672960
            local.get 2
            f64.convert_i32_u
            i64.reinterpret_f64
            local.tee 1
            i64.const 9221120279990763520
            i64.sub
            local.get 1
            i64.const 9218868437227405312
            i64.gt_u
            select
          end
          call $fn_59
          i32.const 0
          i32.lt_s
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 2
        i32.const 0
        local.get 2
        i32.const 0
        i32.gt_s
        select
        local.set 2
        loop  ;; label = @3
          local.get 2
          local.get 6
          i32.eq
          br_if 2 (;@1;)
          local.get 3
          local.get 6
          i32.const 3
          i32.shl
          i32.add
          i64.load
          local.tee 1
          i64.const -38654705664
          i64.ge_u
          if  ;; label = @4
            local.get 1
            i32.wrap_i64
            local.tee 8
            local.get 8
            i32.load
            i32.const 1
            i32.add
            i32.store
          end
          local.get 0
          local.get 4
          local.get 6
          local.get 1
          call $via_QTS_bjson_decode_273
          local.get 6
          i32.const 1
          i32.add
          local.set 6
          i32.const 0
          i32.ge_s
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 4
      call $fn_19
      i64.const 25769803776
      local.set 4
    end
    local.get 7
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 394
  (func $fn_394 (type 0) (param i32 i32)
    (local i32)
    local.get 1
    i32.load
    i32.const 4
    i32.ne
    if  ;; label = @1
      local.get 1
      i32.load offset=4
      local.tee 2
      if  ;; label = @2
        local.get 0
        local.get 2
        call $fn_252
        local.get 1
        i32.const 0
        i32.store offset=4
      end
      local.get 1
      i32.const 4
      i32.store
    end)
  ;; Function 395
  (func $fn_395 (type 17) (param i32 i64 i32) (result i64)
    (local i64)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        call $fn_103
        local.tee 3
        i64.const 25769803776
        i64.eq
        if  ;; label = @3
          local.get 1
          local.set 3
          br 1 (;@2;)
        end
        local.get 0
        local.get 3
        i32.const 68
        local.get 1
        i32.const 7
        call $fn_30
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        local.get 0
        local.get 3
        i32.const 109
        local.get 2
        i32.const 0
        i32.ne
        i64.extend_i32_u
        i64.const 4294967296
        i64.or
        i32.const 7
        call $fn_30
        i32.const 0
        i32.ge_s
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 3
      call $fn_19
      i64.const 25769803776
      local.set 3
    end
    local.get 3)
  ;; Function 396
  (func $fn_396 (type 22) (param i32 i32 i32) (result i64)
    local.get 0
    local.get 2
    i32.const 1
    call $fn_224
    local.tee 0
    i32.eqz
    if  ;; label = @1
      i64.const 25769803776
      return
    end
    local.get 2
    i32.const 1
    i32.shl
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.const 16
      i32.add
      local.get 1
      local.get 2
      memory.copy
    end
    local.get 0
    i64.extend_i32_u
    i64.const -30064771072
    i64.or)
  ;; Function 397
  (func $fn_397 (type 1) (param i32 i32 i32) (result i32)
    local.get 0
    local.get 2
    i32.const 1
    i32.add
    call $fn_39
    local.tee 0
    if  ;; label = @1
      local.get 2
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        memory.copy
      end
      local.get 0
      local.get 2
      i32.add
      i32.const 0
      i32.store8
    end
    local.get 0)
  ;; Function 398
  (func $fn_398 (type 11) (param i32 i64) (result i32)
    (local i32 i32)
    block  ;; label = @1
      loop  ;; label = @2
        local.get 1
        i64.const -4294967296
        i64.lt_u
        br_if 1 (;@1;)
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 1
                    i32.wrap_i64
                    local.tee 2
                    i32.load16_u offset=6
                    local.tee 3
                    i32.const 12
                    i32.sub
                    br_table 5 (;@3;) 1 (;@7;) 3 (;@5;) 7 (;@1;) 1 (;@7;) 0 (;@8;)
                  end
                  local.get 3
                  i32.const 50
                  i32.eq
                  br_if 1 (;@6;)
                  local.get 3
                  i32.const 54
                  i32.sub
                  br_table 0 (;@7;) 6 (;@1;) 6 (;@1;) 6 (;@1;) 0 (;@7;) 6 (;@1;)
                end
                local.get 2
                i32.load offset=32
                i32.load offset=52
                return
              end
              local.get 2
              i32.load offset=32
              local.tee 2
              i32.eqz
              br_if 4 (;@1;)
              local.get 2
              i32.load8_u offset=17
              i32.eqz
              br_if 1 (;@4;)
              local.get 0
              call $fn_322
              i32.const 0
              return
            end
            local.get 2
            i32.load offset=32
            local.set 2
          end
          local.get 2
          i64.load
          local.set 1
          br 1 (;@2;)
        end
      end
      local.get 2
      i32.load offset=32
      local.set 0
    end
    local.get 0)
  ;; Function 399
  (func $fn_399 (type 0) (param i32 i32)
    (local i32)
    local.get 1
    local.get 1
    i32.load
    local.tee 2
    i32.const 1
    i32.sub
    i32.store
    local.get 2
    i32.const 1
    i32.le_s
    if  ;; label = @1
      local.get 1
      i32.load offset=8
      i32.const 1073741824
      i32.ge_u
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_433
        return
      end
      local.get 0
      i32.const 16
      i32.add
      local.get 1
      local.get 0
      i32.load offset=4
      call_indirect (type 0)
    end)

  ;; Function 1321
  ;; Initial table slot: 397
  (func $fn_1321 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 0
    local.get 1
    call $fn_585
    local.tee 1
    i64.store offset=8
    block  ;; label = @1
      local.get 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      if  ;; label = @2
        local.get 1
        local.set 4
        br 1 (;@1;)
      end
      local.get 0
      i64.const 12884901888
      i32.const 1
      local.get 2
      i32.const 8
      i32.add
      call $fn_659
      local.set 4
      local.get 0
      local.get 1
      call $fn_19
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 1322
  ;; Initial table slot: 400
  (func $fn_1322 (type 15) (param i32 i64 i32 i32 i32 i32) (result i64)
    (local i32 i32 i64)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                i64.const -4294967296
                i64.ge_u
                if  ;; label = @7
                  local.get 1
                  i32.wrap_i64
                  local.tee 2
                  i32.load16_u offset=6
                  i32.const 48
                  i32.eq
                  br_if 1 (;@6;)
                end
                local.get 4
                i32.const 1
                i32.store
                br 1 (;@5;)
              end
              local.get 2
              i32.load offset=32
              local.set 6
              local.get 4
              i32.const 1
              i32.store
              local.get 6
              br_if 1 (;@4;)
            end
            local.get 0
            i32.const 8951
            i32.const 0
            call $fn_22
            br 1 (;@3;)
          end
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 6
                      i32.load
                      local.tee 7
                      i32.const 1
                      i32.sub
                      br_table 1 (;@8;) 1 (;@8;) 5 (;@4;) 4 (;@5;) 0 (;@9;)
                    end
                    local.get 5
                    br_if 2 (;@6;)
                    i32.const 0
                    local.set 3
                    local.get 6
                    i32.load offset=4
                    local.tee 5
                    local.set 2
                    br 1 (;@7;)
                  end
                  local.get 6
                  i32.load offset=4
                  local.set 2
                  local.get 3
                  i64.load
                  local.tee 1
                  i64.const -38654705664
                  i64.ge_u
                  if  ;; label = @8
                    local.get 1
                    i32.wrap_i64
                    local.tee 3
                    local.get 3
                    i32.load
                    i32.const 1
                    i32.add
                    i32.store
                  end
                  block  ;; label = @8
                    local.get 5
                    i32.const 2
                    i32.ne
                    br_if 0 (;@8;)
                    i32.const 1
                    local.set 3
                    local.get 7
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 1
                    call $fn_138
                    local.get 6
                    i32.load offset=4
                    local.set 5
                    br 1 (;@7;)
                  end
                  local.get 2
                  i32.load offset=96
                  local.tee 3
                  local.get 5
                  i64.extend_i32_u
                  i64.store
                  local.get 3
                  i32.const 8
                  i32.sub
                  local.get 1
                  i64.store
                  local.get 2
                  local.get 3
                  i32.const 8
                  i32.add
                  i32.store offset=96
                  i32.const 0
                  local.set 3
                  local.get 2
                  local.set 5
                end
                local.get 5
                local.get 3
                i32.store offset=28
                local.get 6
                i32.const 3
                i32.store
                local.get 0
                local.get 5
                call $via_QTS_Eval_321
                local.set 1
                local.get 6
                i32.const 1
                i32.store
                local.get 6
                i32.load offset=4
                i32.load offset=32
                if  ;; label = @7
                  local.get 0
                  i32.load offset=16
                  local.get 6
                  call $fn_394
                  local.get 1
                  return
                end
                local.get 1
                i64.const 4294967296
                i64.ge_u
                br_if 5 (;@1;)
                local.get 2
                i32.load offset=96
                i32.const 8
                i32.sub
                local.tee 0
                i64.load
                local.set 8
                local.get 0
                i64.const 12884901888
                i64.store
                local.get 1
                i64.const 2
                i64.eq
                if  ;; label = @7
                  local.get 6
                  i32.const 2
                  i32.store
                  local.get 4
                  i32.const 2
                  i32.store
                  local.get 8
                  return
                end
                local.get 4
                i32.const 0
                i32.store
                local.get 8
                return
              end
              local.get 0
              i32.load offset=16
              local.get 6
              call $fn_394
            end
            i64.const 12884901888
            local.set 1
            block  ;; label = @5
              block  ;; label = @6
                local.get 5
                i32.const 1
                i32.sub
                br_table 0 (;@6;) 1 (;@5;) 4 (;@2;)
              end
              local.get 3
              i64.load
              local.tee 1
              i64.const -38654705664
              i64.lt_u
              br_if 3 (;@2;)
              local.get 1
              i32.wrap_i64
              local.tee 0
              local.get 0
              i32.load
              i32.const 1
              i32.add
              i32.store
              local.get 1
              return
            end
            local.get 3
            i64.load
            local.tee 1
            i64.const -38654705664
            i64.ge_u
            if  ;; label = @5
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
            local.get 1
            call $fn_138
            br 1 (;@3;)
          end
          local.get 0
          i32.const 8917
          i32.const 0
          call $fn_22
        end
        i64.const 25769803776
        local.set 1
      end
      local.get 1
      return
    end
    i32.const 19412
    i32.const 18527
    i32.const 20535
    i32.const 4937
    call $host_b
    unreachable)
  ;; Function 1323
  ;; Initial table slot: 401
  (func $fn_1323 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i64 i64 i64 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    i64.const 25769803776
    local.set 1
    block  ;; label = @1
      local.get 0
      local.get 2
      i32.const 8
      i32.add
      local.get 3
      i64.load
      call $via_QTS_bjson_decode_172
      br_if 0 (;@1;)
      local.get 3
      i64.load offset=8
      local.tee 5
      i64.const -38654705664
      i64.ge_u
      if  ;; label = @2
        local.get 5
        i32.wrap_i64
        local.tee 3
        local.get 3
        i32.load
        i32.const 1
        i32.add
        i32.store
      end
      local.get 0
      local.get 5
      call $fn_701
      local.tee 5
      i64.const -4294967296
      i64.and
      local.tee 7
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      local.get 2
      i64.load offset=8
      local.tee 6
      i64.eqz
      if  ;; label = @2
        local.get 0
        local.get 5
        call $fn_19
        i64.const 30064771072
        local.set 1
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 7
          i64.const 30064771072
          i64.eq
          if  ;; label = @4
            local.get 6
            i64.const 31
            i64.gt_u
            br_if 1 (;@3;)
            local.get 5
            i64.extend32_s
            i64.const 64
            local.get 6
            i64.sub
            local.tee 1
            i64.shl
            local.tee 5
            local.get 1
            i64.shr_s
            local.get 5
            local.get 1
            i64.shr_u
            local.get 4
            select
            i64.const 4294967295
            i64.and
            i64.const 30064771072
            i64.or
            local.set 1
            br 3 (;@1;)
          end
          local.get 6
          local.get 5
          i32.wrap_i64
          local.tee 8
          i32.load offset=4
          i32.const 5
          i32.shl
          i64.extend_i32_u
          i64.lt_u
          br_if 1 (;@2;)
        end
        local.get 5
        local.set 1
        br 1 (;@1;)
      end
      local.get 0
      local.get 6
      i64.const 31
      i64.add
      i64.const 5
      i64.shr_u
      i32.wrap_i64
      local.tee 3
      call $fn_89
      local.tee 10
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 5
        call $fn_19
        br 1 (;@1;)
      end
      local.get 10
      local.get 3
      i32.store offset=4
      local.get 10
      i32.const 8
      i32.add
      local.set 9
      local.get 8
      i32.const 8
      i32.add
      local.set 8
      local.get 3
      i32.const 1
      i32.sub
      local.set 11
      i32.const 0
      local.set 3
      loop  ;; label = @2
        local.get 3
        local.get 11
        i32.eq
        i32.eqz
        if  ;; label = @3
          local.get 9
          local.get 3
          i32.const 2
          i32.shl
          local.tee 12
          i32.add
          local.get 8
          local.get 12
          i32.add
          i32.load
          i32.store
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          br 1 (;@2;)
        end
      end
      local.get 9
      local.get 11
      i32.const 2
      i32.shl
      local.tee 3
      i32.add
      local.get 3
      local.get 8
      i32.add
      i32.load
      i32.const 0
      local.get 6
      i32.wrap_i64
      i32.sub
      local.tee 3
      i32.shl
      local.tee 9
      local.get 3
      i32.shr_s
      local.get 9
      local.get 3
      i32.shr_u
      local.get 4
      select
      i32.store
      local.get 0
      local.get 10
      call $fn_251
      local.set 3
      local.get 0
      local.get 5
      call $fn_19
      local.get 0
      local.get 3
      call $fn_194
      local.set 1
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 1324
  ;; Initial table slot: 403
  (func $fn_1324 (type 2) (param i32 i64 i32 i32) (result i64)
    local.get 0
    local.get 1
    call $fn_843)
  ;; Function 1325
  ;; Initial table slot: 402
  (func $fn_1325 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i32)
    local.get 0
    local.get 1
    call $fn_843
    local.tee 1
    i64.const -4294967296
    i64.and
    i64.const 25769803776
    i64.eq
    if  ;; label = @1
      local.get 1
      return
    end
    i32.const 10
    local.set 5
    block (result i64)  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i64.load
        local.tee 4
        i64.const -4294967296
        i64.and
        i64.const 12884901888
        i64.eq
        br_if 0 (;@2;)
        local.get 0
        local.get 4
        call $fn_842
        local.tee 5
        i32.const 0
        i32.ge_s
        br_if 0 (;@2;)
        i64.const 25769803776
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      local.get 5
      call $fn_759
    end
    local.get 0
    local.get 1
    call $fn_19)
  ;; Function 1326
  ;; Initial table slot: 223
  (func $fn_1326 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 f64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 4
    global.set 0
    local.get 4
    i32.const 0
    i32.const 56
    memory.fill
    local.get 4
    i64.const 4607182418800017408
    i64.store offset=16
    block (result i64)  ;; label = @1
      i64.const -42949672960
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      drop
      i32.const 7
      local.get 2
      i32.const 0
      local.get 2
      i32.const 0
      i32.gt_s
      select
      local.tee 2
      local.get 2
      i32.const 7
      i32.ge_s
      select
      local.set 6
      block  ;; label = @2
        loop  ;; label = @3
          local.get 5
          local.get 6
          i32.eq
          br_if 1 (;@2;)
          local.get 5
          i32.const 3
          i32.shl
          local.set 2
          local.get 5
          i32.const 1
          i32.add
          local.set 5
          local.get 0
          local.get 2
          local.get 4
          i32.add
          local.get 2
          local.get 3
          i32.add
          i64.load
          call $fn_72
          i32.eqz
          br_if 0 (;@3;)
        end
        i64.const 25769803776
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 4
        i32.const 0
        call $fn_851
        local.tee 7
        f64.const -0x1p+31 (;=-2.14748e+09;)
        f64.ge
        local.get 7
        f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
        f64.le
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 7
          i64.reinterpret_f64
          local.set 1
          br 1 (;@2;)
        end
        local.get 7
        i64.reinterpret_f64
        local.tee 1
        local.get 7
        i32.trunc_sat_f64_s
        local.tee 0
        f64.convert_i32_s
        i64.reinterpret_f64
        i64.ne
        br_if 0 (;@2;)
        local.get 0
        i64.extend_i32_u
        br 1 (;@1;)
      end
      i64.const -42949672960
      local.get 1
      i64.const 9221120279990763520
      i64.sub
      local.get 7
      i64.reinterpret_f64
      i64.const 9223372036854775807
      i64.and
      i64.const 9218868437227405312
      i64.gt_u
      select
    end
    local.get 4
    i32.const -64
    i32.sub
    global.set 0)

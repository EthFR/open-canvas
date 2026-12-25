  ;; Function 2400
  ;; Public source: hb_ucd_get_unicode_funcs | third_party/externals/harfbuzz/src/hb-ucd.cc | match: likely
  (func $fn_2400 (type 19) (result i32)
    (local i32 i32)
    block  ;; label = @1
      i32.const 1858892
      i32.atomic.load
      local.tee 0
      br_if 0 (;@1;)
      loop  ;; label = @2
        i32.const 1
        i32.const 112
        call $fn_289
        local.tee 0
        if (result i32)  ;; label = @3
          local.get 0
          i32.const 4
          i32.add
          i32.const 0
          i32.const 108
          memory.fill
          local.get 0
          i32.const 1
          i32.atomic.store
          local.get 0
          i32.const 1
          i32.atomic.store8 offset=4
          local.get 0
          i32.const 0
          i32.atomic.store offset=8
          local.get 0
          i32.atomic.load
          drop
          i32.const 1826096
          i32.atomic.load8_u
          i32.const 1
          i32.and
          if  ;; label = @4
            i32.const 1826096
            i32.const 0
            i32.atomic.store8
          end
          i32.const 1826092
          i32.atomic.load
          if  ;; label = @4
            i32.const 1826092
            i32.const 1
            i32.atomic.rmw.add
            drop
          end
          local.get 0
          i32.const 1826092
          i32.store offset=12
          local.get 0
          i32.const 1826108
          v128.load align=4
          v128.store offset=16 align=4
          local.get 0
          i32.const 1826124
          v128.load align=4
          v128.store offset=32 align=4
          local.get 0
          i32.const -64
          i32.sub
          i32.const 1826156
          v128.load align=4
          v128.store align=4
          local.get 0
          i32.const 1826140
          v128.load align=4
          v128.store offset=48 align=4
          local.get 0
        else
          i32.const 1826092
        end
        local.tee 0
        i32.atomic.load8_u offset=4
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 0
          i32.load offset=80
          local.tee 1
          if  ;; label = @4
            local.get 0
            i32.load offset=48
            local.get 1
            call_indirect (type 0)
          end
          local.get 0
          i32.const 0
          i32.store offset=80
          local.get 0
          i32.const 0
          i32.store offset=48
          local.get 0
          i32.const 4469
          i32.store offset=16
        end
        local.get 0
        i32.atomic.load8_u offset=4
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 0
          i32.load offset=88
          local.tee 1
          if  ;; label = @4
            local.get 0
            i32.load offset=56
            local.get 1
            call_indirect (type 0)
          end
          local.get 0
          i32.const 0
          i32.store offset=88
          local.get 0
          i32.const 0
          i32.store offset=56
          local.get 0
          i32.const 4470
          i32.store offset=24
        end
        local.get 0
        i32.atomic.load8_u offset=4
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 0
          i32.load offset=92
          local.tee 1
          if  ;; label = @4
            local.get 0
            i32.load offset=60
            local.get 1
            call_indirect (type 0)
          end
          local.get 0
          i32.const 0
          i32.store offset=92
          local.get 0
          i32.const 0
          i32.store offset=60
          local.get 0
          i32.const 4471
          i32.store offset=28
        end
        local.get 0
        i32.atomic.load8_u offset=4
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 0
          i32.load offset=96
          local.tee 1
          if  ;; label = @4
            local.get 0
            i32.load offset=64
            local.get 1
            call_indirect (type 0)
          end
          local.get 0
          i32.const 0
          i32.store offset=96
          local.get 0
          i32.const 0
          i32.store offset=64
          local.get 0
          i32.const 4472
          i32.store offset=32
        end
        local.get 0
        i32.atomic.load8_u offset=4
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 0
          i32.load offset=100
          local.tee 1
          if  ;; label = @4
            local.get 0
            i32.load offset=68
            local.get 1
            call_indirect (type 0)
          end
          local.get 0
          i32.const 0
          i32.store offset=100
          local.get 0
          i32.const 0
          i32.store offset=68
          local.get 0
          i32.const 4473
          i32.store offset=36
        end
        local.get 0
        i32.atomic.load8_u offset=4
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 0
          i32.load offset=104
          local.tee 1
          if  ;; label = @4
            local.get 0
            i32.load offset=72
            local.get 1
            call_indirect (type 0)
          end
          local.get 0
          i32.const 0
          i32.store offset=104
          local.get 0
          i32.const 0
          i32.store offset=72
          local.get 0
          i32.const 4474
          i32.store offset=40
        end
        local.get 0
        i32.atomic.load8_u offset=4
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.atomic.store8 offset=4
        end
        i32.const 1858892
        i32.const 0
        local.get 0
        i32.const 1826092
        local.get 0
        select
        local.tee 0
        i32.atomic.rmw.cmpxchg
        i32.eqz
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.const 1826092
          i32.eq
          br_if 0 (;@3;)
          local.get 0
          call $fn_1945
        end
        i32.const 1858892
        i32.atomic.load
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
      end
    end
    local.get 0)
  ;; Function 2401
  ;; Public source: SkUnicode::convertUtf8ToUtf16(char const*, int) | modules/skunicode/src/SkUnicode.cpp | match: exact
  (func $fn_2401 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    i32.const 0
    i32.const 0
    local.get 1
    local.get 2
    call $fn_1836
    local.tee 3
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      i64.const 0
      i64.store align=4
      local.get 0
      i32.const 0
      i32.store offset=8
      return
    end
    local.get 3
    i32.const 2147483640
    i32.lt_u
    if  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 5
          i32.ge_u
          if  ;; label = @4
            local.get 3
            i32.const 3
            i32.or
            local.tee 5
            i32.const 1
            i32.shl
            i32.const 2
            i32.add
            call $allocate_or_abort_207
            local.set 4
            local.get 0
            local.get 5
            i32.const 2147483647
            i32.sub
            i32.store offset=8
            local.get 0
            local.get 4
            i32.store
            local.get 0
            local.get 3
            i32.store offset=4
            br 1 (;@3;)
          end
          local.get 0
          local.get 3
          i32.store8 offset=11
          local.get 0
          local.set 4
          local.get 3
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 3
        i32.const 1
        i32.shl
        local.tee 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const 0
        local.get 5
        memory.fill
      end
      local.get 4
      local.get 3
      i32.const 1
      i32.shl
      i32.add
      i32.const 0
      i32.store16
      local.get 0
      i32.load
      local.get 0
      local.get 0
      i32.load8_s offset=11
      i32.const 0
      i32.lt_s
      select
      local.get 3
      local.get 1
      local.get 2
      call $fn_1836
      drop
      return
    end
    call $fn_225
    unreachable)
  ;; Function 2402
  ;; Public source: addPoint(UBiDi*, int, int) | third_party/externals/icu/source/common/ubidi.cpp | match: exact
  (func $fn_2402 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=328
    local.tee 3
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.const 80
      call $fn_228
      local.tee 4
      i32.store offset=344
      local.get 4
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 7
        i32.store offset=340
        return
      end
      local.get 0
      i32.const 10
      i32.store offset=328
      i32.const 10
      local.set 3
    end
    local.get 0
    i32.load offset=344
    local.set 4
    block  ;; label = @1
      local.get 3
      local.get 0
      i32.load offset=332
      local.tee 5
      i32.gt_s
      if  ;; label = @2
        local.get 4
        local.set 3
        br 1 (;@1;)
      end
      local.get 0
      local.get 4
      local.get 3
      i32.const 4
      i32.shl
      call $fn_491
      local.tee 3
      i32.store offset=344
      local.get 3
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 7
        i32.store offset=340
        local.get 0
        local.get 4
        i32.store offset=344
        return
      end
      local.get 0
      local.get 0
      i32.load offset=328
      i32.const 1
      i32.shl
      i32.store offset=328
      local.get 0
      i32.load offset=332
      local.set 5
    end
    local.get 3
    local.get 5
    i32.const 3
    i32.shl
    i32.add
    local.tee 4
    local.get 2
    i32.store offset=4
    local.get 4
    local.get 1
    i32.store
    local.get 0
    local.get 0
    i32.load offset=332
    i32.const 1
    i32.add
    i32.store offset=332)
  ;; Function 2403
  ;; Initial table slot: 4385
  (func $fn_2403 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128)
    global.get 0
    i32.const 1024
    i32.sub
    local.tee 25
    global.set 0
    block  ;; label = @1
      local.get 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const -1
          i32.lt_s
          br_if 0 (;@3;)
          local.get 3
          i32.const 126
          i32.sub
          i32.extend8_s
          i32.const 0
          i32.lt_s
          br_if 1 (;@2;)
        end
        local.get 5
        i32.const 1
        i32.store
        br 1 (;@1;)
      end
      local.get 2
      i32.const -1
      i32.eq
      if  ;; label = @2
        local.get 1
        call $fn_577
        local.set 2
      end
      local.get 0
      i32.load offset=84
      i32.const 3
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store offset=84
        block  ;; label = @3
          local.get 2
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.const 0
            local.get 3
            i32.const 0
            local.get 5
            call $fn_2403
            br 1 (;@3;)
          end
          local.get 2
          i32.const 7
          i32.mul
          call $fn_228
          local.tee 7
          i32.eqz
          if  ;; label = @4
            local.get 5
            i32.const 7
            i32.store
            i32.const 0
            local.set 7
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=88
          local.tee 27
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 0
            local.get 27
            i32.const -4
            i32.and
            i32.const 2
            i32.or
            i32.store offset=88
          end
          local.get 0
          local.get 1
          local.get 2
          local.get 3
          i32.const 1
          i32.and
          local.tee 29
          i32.const 0
          local.get 5
          call $fn_2403
          local.get 5
          i32.load
          local.tee 3
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
          local.get 7
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          local.tee 19
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          local.set 21
          block (result i32)  ;; label = @4
            local.get 5
            i32.const 0
            local.get 3
            i32.const 0
            i32.le_s
            select
            if  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load
                  local.tee 3
                  local.get 0
                  i32.eq
                  br_if 1 (;@6;)
                  local.get 3
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 3
                  i32.load
                  local.get 3
                  i32.eq
                  br_if 1 (;@6;)
                end
                local.get 5
                i32.const 27
                i32.store
                i32.const 0
                br 2 (;@4;)
              end
              local.get 0
              i32.load offset=12
              local.tee 6
              i32.const 0
              i32.le_s
              if  ;; label = @6
                local.get 5
                i32.const 1
                i32.store
                i32.const 0
                br 2 (;@4;)
              end
              local.get 0
              i32.load offset=128
              local.tee 3
              local.get 6
              i32.eq
              if  ;; label = @6
                local.get 0
                i32.load offset=76
                br 2 (;@4;)
              end
              local.get 0
              i32.const 48
              i32.add
              local.get 0
              i32.const 24
              i32.add
              local.get 0
              i32.load8_s offset=68
              local.get 6
              call $fn_1967
              if  ;; label = @6
                local.get 0
                i32.load offset=48
                local.set 4
                block  ;; label = @7
                  local.get 3
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  local.get 4
                  local.get 0
                  i32.load offset=76
                  local.tee 9
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 3
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 4
                  local.get 9
                  local.get 3
                  memory.copy
                end
                local.get 6
                local.get 3
                i32.sub
                local.tee 9
                if  ;; label = @7
                  local.get 3
                  local.get 4
                  i32.add
                  local.get 0
                  i32.load8_u offset=93
                  local.get 9
                  memory.fill
                end
                local.get 0
                local.get 4
                i32.store offset=76
                local.get 0
                local.get 6
                i32.store offset=128
                local.get 4
                br 2 (;@4;)
              end
              local.get 5
              i32.const 7
              i32.store
            end
            i32.const 0
          end
          local.set 3
          local.get 0
          i32.load offset=12
          local.tee 22
          if  ;; label = @4
            local.get 21
            local.get 3
            local.get 22
            memory.copy
          end
          local.get 0
          i32.load offset=116
          local.set 30
          local.get 0
          i32.load offset=128
          local.set 31
          local.get 19
          local.set 3
          i32.const 0
          local.set 4
          global.get 0
          i32.const 16
          i32.sub
          local.tee 13
          global.set 0
          block  ;; label = @4
            local.get 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            i32.load
            i32.const 0
            i32.gt_s
            br_if 0 (;@4;)
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=4
                local.tee 15
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=12
                local.tee 6
                local.get 2
                i32.or
                i32.const 0
                i32.lt_s
                br_if 0 (;@6;)
                local.get 3
                br_if 1 (;@5;)
                local.get 2
                i32.const 0
                i32.le_s
                br_if 1 (;@5;)
              end
              local.get 5
              i32.const 1
              i32.store
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 15
              local.get 3
              local.get 2
              i32.const 1
              i32.shl
              i32.add
              i32.lt_u
              local.get 3
              local.get 15
              i32.le_u
              i32.and
              i32.eqz
              if  ;; label = @6
                local.get 3
                local.get 15
                i32.lt_u
                br_if 1 (;@5;)
                local.get 3
                local.get 15
                local.get 0
                i32.load offset=8
                i32.const 1
                i32.shl
                i32.add
                i32.ge_u
                br_if 1 (;@5;)
              end
              local.get 5
              i32.const 1
              i32.store
              br 1 (;@4;)
            end
            local.get 6
            i32.eqz
            if  ;; label = @5
              local.get 3
              local.get 2
              i32.const 0
              local.get 5
              call $fn_781
              local.set 4
              br 1 (;@4;)
            end
            block (result i32)  ;; label = @5
              i32.const -1
              local.set 11
              block  ;; label = @6
                local.get 5
                local.tee 8
                i32.eqz
                br_if 0 (;@6;)
                local.get 8
                i32.load
                i32.const 0
                i32.gt_s
                br_if 0 (;@6;)
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 0
                    i32.load
                    local.tee 6
                    i32.eq
                    br_if 1 (;@7;)
                    local.get 6
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 6
                    i32.load
                    local.get 6
                    i32.eq
                    br_if 1 (;@7;)
                  end
                  local.get 8
                  i32.const 27
                  i32.store
                  i32.const -1
                  br 2 (;@5;)
                end
                local.get 0
                call $fn_2407
                local.get 8
                i32.load
                i32.const 0
                i32.gt_s
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=220
                local.set 11
              end
              local.get 11
            end
            local.set 9
            local.get 8
            i32.load
            i32.const 0
            i32.gt_s
            br_if 0 (;@4;)
            i32.const 10
            i32.const 6
            i32.const 2
            local.get 0
            i32.load offset=88
            local.tee 4
            i32.const 1
            i32.and
            select
            local.get 4
            i32.const 2
            i32.and
            select
            local.tee 4
            local.get 4
            i32.const 65531
            i32.and
            local.get 0
            i32.load offset=84
            i32.const 3
            i32.sub
            i32.const 4
            i32.lt_u
            select
            local.tee 14
            i32.const 4
            i32.and
            local.set 4
            block  ;; label = @5
              local.get 14
              i32.const 16
              i32.and
              i32.eqz
              if  ;; label = @6
                local.get 4
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  local.set 4
                  local.get 9
                  i32.const 0
                  i32.le_s
                  br_if 2 (;@5;)
                  local.get 14
                  i32.const 65513
                  i32.and
                  local.set 17
                  local.get 3
                  local.set 6
                  loop  ;; label = @8
                    local.get 0
                    local.get 16
                    local.get 13
                    i32.const 12
                    i32.add
                    local.get 13
                    i32.const 8
                    i32.add
                    call $fn_2406
                    local.set 20
                    local.get 15
                    local.get 13
                    i32.load offset=12
                    i32.const 1
                    i32.shl
                    i32.add
                    local.set 11
                    local.get 13
                    i32.load offset=8
                    local.set 18
                    local.get 13
                    block (result i32)  ;; label = @9
                      local.get 20
                      i32.eqz
                      if  ;; label = @10
                        local.get 11
                        local.get 18
                        local.get 6
                        local.get 4
                        local.get 17
                        local.get 8
                        call $fn_2404
                        br 1 (;@9;)
                      end
                      local.get 11
                      local.get 18
                      local.get 6
                      local.get 4
                      local.get 14
                      local.get 8
                      call $fn_2405
                    end
                    local.tee 11
                    i32.store offset=8
                    local.get 6
                    local.get 11
                    i32.const 1
                    i32.shl
                    i32.add
                    i32.const 0
                    local.get 6
                    select
                    local.set 6
                    local.get 4
                    local.get 11
                    i32.sub
                    local.set 4
                    local.get 16
                    i32.const 1
                    i32.add
                    local.tee 16
                    local.get 9
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  br 2 (;@5;)
                end
                local.get 2
                local.set 4
                local.get 9
                i32.const 0
                i32.le_s
                br_if 1 (;@5;)
                local.get 0
                i32.load offset=72
                local.set 18
                local.get 14
                i32.const 65517
                i32.and
                local.set 28
                local.get 3
                local.set 11
                loop  ;; label = @7
                  local.get 0
                  local.get 16
                  local.get 13
                  i32.const 12
                  i32.add
                  local.get 13
                  i32.const 8
                  i32.add
                  call $fn_2406
                  local.set 23
                  local.get 0
                  i32.load offset=224
                  local.get 16
                  i32.const 12
                  i32.mul
                  i32.add
                  i32.load offset=8
                  local.tee 6
                  i32.const 0
                  local.get 6
                  i32.const 0
                  i32.gt_s
                  select
                  local.set 6
                  local.get 15
                  local.get 13
                  i32.load offset=12
                  local.tee 17
                  i32.const 1
                  i32.shl
                  i32.add
                  local.set 20
                  local.get 0
                  i32.load8_u offset=80
                  local.set 24
                  block  ;; label = @8
                    block (result i32)  ;; label = @9
                      local.get 23
                      i32.eqz
                      if  ;; label = @10
                        local.get 24
                        if  ;; label = @11
                          local.get 6
                          local.get 17
                          local.get 18
                          i32.add
                          i32.load8_u
                          i32.const 0
                          i32.ne
                          i32.or
                          local.set 6
                        end
                        block  ;; label = @11
                          local.get 6
                          i32.const 1
                          i32.and
                          if (result i32)  ;; label = @12
                            i32.const 8206
                          else
                            local.get 6
                            i32.const 4
                            i32.and
                            i32.eqz
                            br_if 1 (;@11;)
                            i32.const 8207
                          end
                          local.set 17
                          local.get 4
                          i32.const 0
                          i32.gt_s
                          if  ;; label = @12
                            local.get 11
                            local.get 17
                            i32.store16
                            local.get 11
                            i32.const 2
                            i32.add
                            local.set 11
                          end
                          local.get 4
                          i32.const 1
                          i32.sub
                          local.set 4
                        end
                        local.get 13
                        local.get 20
                        local.get 13
                        i32.load offset=8
                        local.get 11
                        local.get 4
                        local.get 28
                        local.get 8
                        call $fn_2404
                        local.tee 17
                        i32.store offset=8
                        local.get 11
                        local.get 17
                        i32.const 1
                        i32.shl
                        i32.add
                        local.set 20
                        block  ;; label = @11
                          local.get 17
                          i32.const 0
                          i32.le_s
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load8_u offset=80
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 6
                          i32.const 2
                          i32.or
                          local.get 6
                          local.get 18
                          local.get 13
                          i32.load offset=12
                          i32.add
                          local.get 17
                          i32.add
                          i32.const 1
                          i32.sub
                          i32.load8_u
                          select
                          local.set 6
                        end
                        local.get 20
                        i32.const 0
                        local.get 11
                        select
                        local.set 11
                        local.get 4
                        local.get 17
                        i32.sub
                        local.set 4
                        local.get 6
                        i32.const 2
                        i32.and
                        if (result i32)  ;; label = @11
                          i32.const 8206
                        else
                          local.get 6
                          i32.const 8
                          i32.and
                          i32.eqz
                          br_if 3 (;@8;)
                          i32.const 8207
                        end
                        br 1 (;@9;)
                      end
                      local.get 24
                      if  ;; label = @10
                        local.get 6
                        local.get 6
                        i32.const 4
                        i32.or
                        i32.const 1
                        local.get 13
                        i32.load offset=8
                        local.get 17
                        local.get 18
                        i32.add
                        i32.add
                        i32.const 1
                        i32.sub
                        i32.load8_u
                        i32.shl
                        i32.const 8194
                        i32.and
                        select
                        local.set 6
                      end
                      block  ;; label = @10
                        local.get 6
                        i32.const 1
                        i32.and
                        if (result i32)  ;; label = @11
                          i32.const 8206
                        else
                          local.get 6
                          i32.const 4
                          i32.and
                          i32.eqz
                          br_if 1 (;@10;)
                          i32.const 8207
                        end
                        local.set 17
                        local.get 4
                        i32.const 0
                        i32.gt_s
                        if  ;; label = @11
                          local.get 11
                          local.get 17
                          i32.store16
                          local.get 11
                          i32.const 2
                          i32.add
                          local.set 11
                        end
                        local.get 4
                        i32.const 1
                        i32.sub
                        local.set 4
                      end
                      local.get 13
                      local.get 20
                      local.get 13
                      i32.load offset=8
                      local.get 11
                      local.get 4
                      local.get 14
                      local.get 8
                      call $fn_2405
                      local.tee 17
                      i32.store offset=8
                      local.get 11
                      local.get 17
                      i32.const 1
                      i32.shl
                      i32.add
                      local.tee 20
                      i32.const 0
                      local.get 11
                      select
                      local.set 11
                      local.get 4
                      local.get 17
                      i32.sub
                      local.set 4
                      local.get 0
                      i32.load8_u offset=80
                      if  ;; label = @10
                        local.get 6
                        local.get 6
                        i32.const 8
                        i32.or
                        i32.const 1
                        local.get 18
                        local.get 13
                        i32.load offset=12
                        i32.add
                        i32.load8_u
                        i32.shl
                        i32.const 8194
                        i32.and
                        select
                        local.set 6
                      end
                      local.get 6
                      i32.const 2
                      i32.and
                      if (result i32)  ;; label = @10
                        i32.const 8206
                      else
                        local.get 6
                        i32.const 8
                        i32.and
                        i32.eqz
                        br_if 2 (;@8;)
                        i32.const 8207
                      end
                    end
                    local.set 6
                    local.get 4
                    i32.const 0
                    i32.gt_s
                    if  ;; label = @9
                      local.get 20
                      local.get 6
                      i32.store16
                      local.get 11
                      i32.const 2
                      i32.add
                      local.set 11
                    end
                    local.get 4
                    i32.const 1
                    i32.sub
                    local.set 4
                  end
                  local.get 16
                  i32.const 1
                  i32.add
                  local.tee 16
                  local.get 9
                  i32.ne
                  br_if 0 (;@7;)
                end
                br 1 (;@5;)
              end
              local.get 4
              i32.eqz
              if  ;; label = @6
                local.get 2
                local.set 4
                local.get 9
                i32.const 0
                i32.le_s
                br_if 1 (;@5;)
                local.get 14
                i32.const 65529
                i32.and
                local.set 17
                local.get 3
                local.set 6
                loop  ;; label = @7
                  local.get 0
                  local.get 9
                  i32.const 1
                  i32.sub
                  local.tee 11
                  local.get 13
                  i32.const 12
                  i32.add
                  local.get 13
                  i32.const 8
                  i32.add
                  call $fn_2406
                  local.set 20
                  local.get 15
                  local.get 13
                  i32.load offset=12
                  i32.const 1
                  i32.shl
                  i32.add
                  local.set 16
                  local.get 13
                  i32.load offset=8
                  local.set 18
                  local.get 13
                  block (result i32)  ;; label = @8
                    local.get 20
                    i32.eqz
                    if  ;; label = @9
                      local.get 16
                      local.get 18
                      local.get 6
                      local.get 4
                      local.get 17
                      local.get 8
                      call $fn_2405
                      br 1 (;@8;)
                    end
                    local.get 16
                    local.get 18
                    local.get 6
                    local.get 4
                    local.get 14
                    local.get 8
                    call $fn_2404
                  end
                  local.tee 16
                  i32.store offset=8
                  local.get 6
                  local.get 16
                  i32.const 1
                  i32.shl
                  i32.add
                  i32.const 0
                  local.get 6
                  select
                  local.set 6
                  local.get 4
                  local.get 16
                  i32.sub
                  local.set 4
                  local.get 9
                  i32.const 1
                  i32.gt_u
                  local.get 11
                  local.set 9
                  br_if 0 (;@7;)
                end
                br 1 (;@5;)
              end
              local.get 2
              local.set 4
              local.get 9
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=72
              local.set 16
              local.get 14
              i32.const 65533
              i32.and
              local.set 20
              local.get 3
              local.set 6
              loop  ;; label = @6
                local.get 0
                local.get 9
                local.tee 11
                i32.const 1
                i32.sub
                local.tee 9
                local.get 13
                i32.const 12
                i32.add
                local.get 13
                i32.const 8
                i32.add
                call $fn_2406
                local.set 24
                local.get 15
                local.get 13
                i32.load offset=12
                local.tee 18
                i32.const 1
                i32.shl
                i32.add
                local.set 17
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 24
                      i32.eqz
                      if  ;; label = @10
                        local.get 13
                        i32.load offset=8
                        local.tee 24
                        local.get 16
                        local.get 18
                        i32.add
                        i32.add
                        i32.const 1
                        i32.sub
                        i32.load8_u
                        if  ;; label = @11
                          local.get 4
                          i32.const 0
                          i32.gt_s
                          if  ;; label = @12
                            local.get 6
                            i32.const 8206
                            i32.store16
                            local.get 6
                            i32.const 2
                            i32.add
                            local.set 6
                          end
                          local.get 4
                          i32.const 1
                          i32.sub
                          local.set 4
                        end
                        local.get 13
                        local.get 17
                        local.get 24
                        local.get 6
                        local.get 4
                        local.get 20
                        local.get 8
                        call $fn_2405
                        local.tee 18
                        i32.store offset=8
                        local.get 6
                        local.get 18
                        i32.const 1
                        i32.shl
                        i32.add
                        local.tee 17
                        i32.const 0
                        local.get 6
                        select
                        local.set 6
                        local.get 4
                        local.get 18
                        i32.sub
                        local.set 4
                        local.get 16
                        local.get 13
                        i32.load offset=12
                        i32.add
                        i32.load8_u
                        i32.eqz
                        br_if 3 (;@7;)
                        local.get 4
                        i32.const 0
                        i32.le_s
                        br_if 2 (;@8;)
                        local.get 17
                        i32.const 8206
                        i32.store16
                        br 1 (;@9;)
                      end
                      i32.const 1
                      local.get 16
                      local.get 18
                      i32.add
                      i32.load8_u
                      i32.shl
                      i32.const 8194
                      i32.and
                      i32.eqz
                      if  ;; label = @10
                        local.get 4
                        i32.const 0
                        i32.gt_s
                        if  ;; label = @11
                          local.get 6
                          i32.const 8207
                          i32.store16
                          local.get 6
                          i32.const 2
                          i32.add
                          local.set 6
                        end
                        local.get 4
                        i32.const 1
                        i32.sub
                        local.set 4
                      end
                      local.get 13
                      local.get 17
                      local.get 13
                      i32.load offset=8
                      local.get 6
                      local.get 4
                      local.get 14
                      local.get 8
                      call $fn_2404
                      local.tee 18
                      i32.store offset=8
                      local.get 6
                      local.get 18
                      i32.const 1
                      i32.shl
                      i32.add
                      local.tee 17
                      i32.const 0
                      local.get 6
                      select
                      local.set 6
                      local.get 4
                      local.get 18
                      i32.sub
                      local.set 4
                      local.get 18
                      i32.const 0
                      i32.le_s
                      br_if 2 (;@7;)
                      i32.const 1
                      local.get 16
                      local.get 13
                      i32.load offset=12
                      i32.add
                      local.get 18
                      i32.add
                      i32.const 1
                      i32.sub
                      i32.load8_u
                      i32.shl
                      i32.const 8194
                      i32.and
                      br_if 2 (;@7;)
                      local.get 4
                      i32.const 0
                      i32.le_s
                      br_if 1 (;@8;)
                      local.get 17
                      i32.const 8207
                      i32.store16
                    end
                    local.get 6
                    i32.const 2
                    i32.add
                    local.set 6
                  end
                  local.get 4
                  i32.const 1
                  i32.sub
                  local.set 4
                end
                local.get 11
                i32.const 1
                i32.gt_u
                br_if 0 (;@6;)
              end
            end
            local.get 3
            local.get 2
            local.get 2
            local.get 4
            i32.sub
            local.get 8
            call $fn_781
            local.set 4
          end
          local.get 13
          i32.const 16
          i32.add
          global.set 0
          local.get 4
          local.set 24
          block  ;; label = @4
            local.get 5
            local.tee 14
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            i32.load
            i32.const 0
            i32.gt_s
            br_if 0 (;@4;)
            block  ;; label = @5
              local.get 7
              i32.eqz
              if  ;; label = @6
                i32.const 1
                local.set 6
                br 1 (;@5;)
              end
              i32.const 27
              local.set 6
              local.get 0
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              local.get 0
              i32.load
              local.tee 3
              i32.ne
              if  ;; label = @6
                local.get 3
                i32.eqz
                br_if 1 (;@5;)
                local.get 3
                i32.load
                local.get 3
                i32.ne
                br_if 1 (;@5;)
              end
              local.get 0
              call $fn_2407
              local.get 14
              i32.load
              i32.const 0
              i32.gt_s
              br_if 1 (;@4;)
              local.get 0
              i32.load offset=16
              i32.const 0
              i32.le_s
              br_if 1 (;@4;)
              local.get 0
              i32.load offset=224
              local.set 13
              local.get 0
              i32.load offset=220
              local.tee 3
              i32.const 0
              i32.gt_s
              if  ;; label = @6
                local.get 13
                local.get 3
                i32.const 12
                i32.mul
                i32.add
                local.set 18
                i32.const 0
                local.set 3
                local.get 13
                local.set 8
                local.get 7
                local.set 5
                loop  ;; label = @7
                  local.get 8
                  i32.load offset=4
                  local.set 4
                  block (result i32)  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 8
                        i32.load
                        local.tee 6
                        i32.const 0
                        i32.ge_s
                        if  ;; label = @11
                          local.get 4
                          local.get 3
                          i32.const 1
                          i32.add
                          local.tee 9
                          local.get 4
                          local.get 9
                          i32.gt_s
                          select
                          local.tee 15
                          local.get 3
                          i32.sub
                          local.tee 16
                          i32.const 4
                          i32.lt_u
                          if  ;; label = @12
                            local.get 5
                            local.set 11
                            br 2 (;@10;)
                          end
                          local.get 6
                          i32x4.splat
                          v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
                          i32x4.add
                          local.set 32
                          local.get 6
                          local.get 16
                          i32.const -4
                          i32.and
                          local.tee 4
                          i32.add
                          local.set 6
                          local.get 3
                          local.get 4
                          i32.add
                          local.set 3
                          local.get 5
                          local.get 4
                          i32.const 2
                          i32.shl
                          i32.add
                          local.set 11
                          i32.const 0
                          local.set 9
                          loop  ;; label = @12
                            local.get 5
                            local.get 9
                            i32.const 2
                            i32.shl
                            i32.add
                            local.get 32
                            v128.store align=4
                            local.get 32
                            v128.const i32x4 0x00000004 0x00000004 0x00000004 0x00000004
                            i32x4.add
                            local.set 32
                            local.get 9
                            i32.const 4
                            i32.add
                            local.tee 9
                            local.get 4
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          local.get 4
                          local.get 16
                          i32.ne
                          br_if 1 (;@10;)
                          br 2 (;@9;)
                        end
                        local.get 4
                        local.get 3
                        i32.sub
                        local.get 6
                        i32.const 2147483647
                        i32.and
                        i32.add
                        local.set 11
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 4
                            local.get 3
                            i32.const 1
                            i32.add
                            local.tee 6
                            local.get 4
                            local.get 6
                            i32.gt_s
                            select
                            local.tee 17
                            local.get 3
                            i32.sub
                            local.tee 16
                            i32.const 4
                            i32.lt_u
                            if  ;; label = @13
                              local.get 5
                              local.set 6
                              br 1 (;@12;)
                            end
                            local.get 11
                            i32x4.splat
                            v128.const i32x4 0x00000000 0xffffffff 0xfffffffe 0xfffffffd
                            i32x4.add
                            local.set 32
                            local.get 11
                            local.get 16
                            i32.const -4
                            i32.and
                            local.tee 15
                            i32.sub
                            local.set 11
                            local.get 3
                            local.get 15
                            i32.add
                            local.set 3
                            local.get 5
                            local.get 15
                            i32.const 2
                            i32.shl
                            i32.add
                            local.set 6
                            i32.const 0
                            local.set 9
                            loop  ;; label = @13
                              local.get 5
                              local.get 9
                              i32.const 2
                              i32.shl
                              i32.add
                              local.get 32
                              v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
                              i32x4.add
                              v128.store align=4
                              local.get 32
                              v128.const i32x4 0xfffffffc 0xfffffffc 0xfffffffc 0xfffffffc
                              i32x4.add
                              local.set 32
                              local.get 9
                              i32.const 4
                              i32.add
                              local.tee 9
                              local.get 15
                              i32.ne
                              br_if 0 (;@13;)
                            end
                            local.get 15
                            local.get 16
                            i32.eq
                            br_if 1 (;@11;)
                          end
                          loop  ;; label = @12
                            local.get 6
                            local.get 11
                            i32.const 1
                            i32.sub
                            local.tee 11
                            i32.store
                            local.get 6
                            i32.const 4
                            i32.add
                            local.set 6
                            local.get 3
                            i32.const 1
                            i32.add
                            local.tee 3
                            local.get 4
                            i32.lt_s
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 6
                        local.set 5
                        local.get 17
                        br 2 (;@8;)
                      end
                      loop  ;; label = @10
                        local.get 11
                        local.get 6
                        i32.store
                        local.get 11
                        i32.const 4
                        i32.add
                        local.set 11
                        local.get 6
                        i32.const 1
                        i32.add
                        local.set 6
                        local.get 3
                        i32.const 1
                        i32.add
                        local.tee 3
                        local.get 15
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 11
                    local.set 5
                    local.get 15
                  end
                  local.set 3
                  local.get 8
                  i32.const 12
                  i32.add
                  local.tee 8
                  local.get 18
                  i32.lt_u
                  br_if 0 (;@7;)
                end
              end
              local.get 0
              i32.load offset=332
              i32.const 0
              i32.gt_s
              if  ;; label = @6
                local.get 0
                i32.load offset=220
                local.tee 9
                i32.const 0
                i32.le_s
                br_if 2 (;@4;)
                i32.const 0
                local.set 4
                i32.const 0
                local.set 3
                local.get 9
                i32.const 5
                i32.ge_u
                if  ;; label = @7
                  local.get 9
                  local.get 9
                  i32.const 3
                  i32.and
                  local.tee 3
                  i32.const 4
                  local.get 3
                  select
                  i32.sub
                  local.set 3
                  i32.const 0
                  local.set 6
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  local.set 32
                  loop  ;; label = @8
                    local.get 32
                    local.get 13
                    local.get 6
                    i32.const 3
                    i32.or
                    i32.const 12
                    i32.mul
                    i32.add
                    i32.const 8
                    i32.add
                    local.get 13
                    local.get 6
                    i32.const 2
                    i32.or
                    i32.const 12
                    i32.mul
                    i32.add
                    i32.const 8
                    i32.add
                    local.get 13
                    local.get 6
                    i32.const 1
                    i32.or
                    i32.const 12
                    i32.mul
                    i32.add
                    i32.const 8
                    i32.add
                    local.get 13
                    local.get 6
                    i32.const 12
                    i32.mul
                    i32.add
                    v128.load32_zero offset=8
                    v128.load32_lane 1
                    v128.load32_lane 2
                    v128.load32_lane 3
                    local.tee 32
                    v128.const i32x4 0x00000005 0x00000005 0x00000005 0x00000005
                    v128.and
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    i32x4.ne
                    i32x4.sub
                    local.get 32
                    v128.const i32x4 0x0000000a 0x0000000a 0x0000000a 0x0000000a
                    v128.and
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    i32x4.ne
                    i32x4.sub
                    local.set 32
                    local.get 6
                    i32.const 4
                    i32.add
                    local.tee 6
                    local.get 3
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  local.get 32
                  local.get 32
                  local.get 32
                  i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                  i32x4.add
                  local.tee 32
                  local.get 32
                  local.get 32
                  i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                  i32x4.add
                  i32x4.extract_lane 0
                  local.set 4
                end
                loop  ;; label = @7
                  local.get 4
                  local.get 13
                  local.get 3
                  i32.const 12
                  i32.mul
                  i32.add
                  i32.load offset=8
                  local.tee 5
                  i32.const 5
                  i32.and
                  i32.const 0
                  i32.ne
                  i32.add
                  local.get 5
                  i32.const 10
                  i32.and
                  i32.const 0
                  i32.ne
                  i32.add
                  local.set 4
                  local.get 3
                  i32.const 1
                  i32.add
                  local.tee 3
                  local.get 9
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 4
                i32.const 0
                i32.le_s
                br_if 2 (;@4;)
                local.get 13
                i32.const 20
                i32.sub
                local.set 18
                local.get 7
                i32.const 12
                i32.sub
                local.set 15
                local.get 0
                i32.load offset=16
                local.set 6
                loop  ;; label = @7
                  local.get 13
                  local.get 9
                  i32.const 1
                  i32.sub
                  local.tee 5
                  i32.const 12
                  i32.mul
                  i32.add
                  local.tee 3
                  i32.load offset=8
                  local.tee 17
                  i32.const 10
                  i32.and
                  if  ;; label = @8
                    local.get 7
                    local.get 6
                    i32.const 1
                    i32.sub
                    local.tee 6
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.const -1
                    i32.store
                    local.get 4
                    i32.const 1
                    i32.sub
                    local.set 4
                  end
                  i32.const 0
                  local.set 11
                  local.get 9
                  i32.const 2
                  i32.lt_u
                  local.tee 20
                  i32.eqz
                  if  ;; label = @8
                    local.get 18
                    local.get 9
                    i32.const 12
                    i32.mul
                    i32.add
                    i32.load
                    local.set 11
                  end
                  block  ;; label = @8
                    local.get 3
                    i32.load offset=4
                    local.tee 3
                    local.get 11
                    i32.le_s
                    br_if 0 (;@8;)
                    local.get 4
                    i32.eqz
                    br_if 0 (;@8;)
                    block  ;; label = @9
                      local.get 3
                      local.get 11
                      i32.sub
                      local.tee 16
                      i32.const 4
                      i32.lt_u
                      br_if 0 (;@9;)
                      local.get 3
                      local.get 6
                      i32.sub
                      i32.const 1073741820
                      i32.and
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 15
                      local.get 6
                      i32.const 2
                      i32.shl
                      i32.add
                      local.set 26
                      local.get 15
                      local.get 3
                      i32.const 2
                      i32.shl
                      i32.add
                      local.set 28
                      local.get 3
                      local.get 16
                      i32.const -4
                      i32.and
                      local.tee 8
                      i32.sub
                      local.set 3
                      local.get 6
                      local.get 8
                      i32.sub
                      local.set 6
                      i32.const 0
                      local.set 9
                      loop  ;; label = @10
                        local.get 26
                        local.get 9
                        i32.const -1
                        i32.xor
                        i32.const 2
                        i32.shl
                        local.tee 23
                        i32.add
                        local.get 23
                        local.get 28
                        i32.add
                        v128.load align=4
                        v128.store align=4
                        local.get 9
                        i32.const 4
                        i32.add
                        local.tee 9
                        local.get 8
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.get 8
                      local.get 16
                      i32.eq
                      br_if 1 (;@8;)
                    end
                    loop  ;; label = @9
                      local.get 7
                      local.get 6
                      i32.const 1
                      i32.sub
                      local.tee 6
                      i32.const 2
                      i32.shl
                      i32.add
                      local.get 7
                      local.get 3
                      i32.const 1
                      i32.sub
                      local.tee 3
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      i32.store
                      local.get 3
                      local.get 11
                      i32.gt_s
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 17
                  i32.const 5
                  i32.and
                  if  ;; label = @8
                    local.get 7
                    local.get 6
                    i32.const 1
                    i32.sub
                    local.tee 6
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.const -1
                    i32.store
                    local.get 4
                    i32.const 1
                    i32.sub
                    local.set 4
                  end
                  local.get 20
                  br_if 3 (;@4;)
                  local.get 5
                  local.set 9
                  local.get 4
                  i32.const 0
                  i32.gt_s
                  br_if 0 (;@7;)
                end
                br 2 (;@4;)
              end
              local.get 0
              i32.load offset=348
              i32.const 0
              i32.le_s
              br_if 1 (;@4;)
              local.get 0
              i32.load offset=220
              local.tee 28
              i32.const 0
              i32.le_s
              br_if 1 (;@4;)
              local.get 7
              i32.const 12
              i32.add
              local.set 18
              local.get 7
              i32.const 8
              i32.add
              local.set 17
              local.get 7
              i32.const 4
              i32.add
              local.set 20
              i32.const 0
              local.set 9
              i32.const 0
              local.set 3
              loop  ;; label = @6
                local.get 3
                local.set 4
                local.get 9
                local.set 5
                local.get 13
                local.get 26
                i32.const 12
                i32.mul
                i32.add
                local.tee 6
                i32.load offset=4
                local.set 9
                block  ;; label = @7
                  local.get 6
                  i32.load offset=8
                  local.tee 11
                  i32.eqz
                  if  ;; label = @8
                    local.get 9
                    local.set 3
                    local.get 4
                    local.get 5
                    i32.eq
                    br_if 1 (;@7;)
                  end
                  local.get 9
                  local.get 5
                  i32.sub
                  local.set 15
                  local.get 11
                  i32.eqz
                  if  ;; label = @8
                    local.get 5
                    local.get 9
                    i32.ge_s
                    if  ;; label = @9
                      local.get 4
                      local.set 3
                      br 2 (;@7;)
                    end
                    block  ;; label = @9
                      local.get 15
                      i32.const 4
                      i32.lt_u
                      if  ;; label = @10
                        local.get 4
                        local.set 3
                        br 1 (;@9;)
                      end
                      local.get 4
                      local.get 5
                      i32.sub
                      i32.const 1073741820
                      i32.and
                      i32.eqz
                      if  ;; label = @10
                        local.get 4
                        local.set 3
                        br 1 (;@9;)
                      end
                      local.get 7
                      local.get 4
                      i32.const 2
                      i32.shl
                      i32.add
                      local.set 8
                      local.get 7
                      local.get 5
                      i32.const 2
                      i32.shl
                      i32.add
                      local.set 16
                      local.get 5
                      local.get 15
                      i32.const -4
                      i32.and
                      local.tee 11
                      i32.add
                      local.set 5
                      local.get 4
                      local.get 11
                      i32.add
                      local.set 3
                      i32.const 0
                      local.set 6
                      loop  ;; label = @10
                        local.get 8
                        local.get 6
                        i32.const 2
                        i32.shl
                        local.tee 4
                        i32.add
                        local.get 4
                        local.get 16
                        i32.add
                        v128.load align=4
                        v128.store align=4
                        local.get 6
                        i32.const 4
                        i32.add
                        local.tee 6
                        local.get 11
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.get 11
                      local.get 15
                      i32.eq
                      br_if 2 (;@7;)
                    end
                    i32.const 0
                    local.set 11
                    local.get 9
                    local.get 5
                    local.tee 6
                    i32.sub
                    i32.const 3
                    i32.and
                    local.tee 4
                    if  ;; label = @9
                      loop  ;; label = @10
                        local.get 7
                        local.get 3
                        i32.const 2
                        i32.shl
                        i32.add
                        local.get 7
                        local.get 6
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load
                        i32.store
                        local.get 6
                        i32.const 1
                        i32.add
                        local.set 6
                        local.get 3
                        i32.const 1
                        i32.add
                        local.set 3
                        local.get 11
                        i32.const 1
                        i32.add
                        local.tee 11
                        local.get 4
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 5
                    local.get 9
                    i32.sub
                    i32.const -4
                    i32.gt_u
                    br_if 1 (;@7;)
                    loop  ;; label = @9
                      local.get 7
                      local.get 3
                      i32.const 2
                      i32.shl
                      local.tee 4
                      i32.add
                      local.get 7
                      local.get 6
                      i32.const 2
                      i32.shl
                      local.tee 5
                      i32.add
                      i32.load
                      i32.store
                      local.get 4
                      local.get 20
                      i32.add
                      local.get 5
                      local.get 20
                      i32.add
                      i32.load
                      i32.store
                      local.get 4
                      local.get 17
                      i32.add
                      local.get 5
                      local.get 17
                      i32.add
                      i32.load
                      i32.store
                      local.get 4
                      local.get 18
                      i32.add
                      local.get 5
                      local.get 18
                      i32.add
                      i32.load
                      i32.store
                      local.get 3
                      i32.const 4
                      i32.add
                      local.set 3
                      local.get 6
                      i32.const 4
                      i32.add
                      local.tee 6
                      local.get 9
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    br 1 (;@7;)
                  end
                  local.get 15
                  i32.const 0
                  i32.le_s
                  if  ;; label = @8
                    local.get 4
                    local.set 3
                    br 1 (;@7;)
                  end
                  local.get 6
                  i32.load
                  local.tee 3
                  i32.const 2147483647
                  i32.and
                  local.set 6
                  local.get 0
                  i32.load offset=4
                  local.set 16
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 3
                        i32.const 0
                        i32.ge_s
                        if  ;; label = @11
                          local.get 15
                          i32.const 1
                          i32.and
                          local.set 8
                          i32.const 0
                          local.set 11
                          local.get 9
                          local.get 5
                          i32.const 1
                          i32.add
                          i32.ne
                          br_if 1 (;@10;)
                          local.get 4
                          local.set 3
                          br 2 (;@9;)
                        end
                        local.get 6
                        local.get 15
                        i32.add
                        local.set 11
                        i32.const -1
                        local.set 6
                        local.get 5
                        i32.const 1
                        i32.add
                        local.get 9
                        i32.ne
                        if  ;; label = @11
                          local.get 15
                          i32.const 2147483646
                          i32.and
                          local.set 6
                          i32.const 0
                          local.set 5
                          i32.const 0
                          local.set 8
                          loop  ;; label = @12
                            block  ;; label = @13
                              local.get 16
                              local.get 11
                              local.get 5
                              local.tee 3
                              i32.const -1
                              i32.xor
                              i32.add
                              local.tee 5
                              i32.const 1
                              i32.shl
                              i32.add
                              i32.load16_u
                              local.tee 23
                              i32.const 65532
                              i32.and
                              i32.const 8204
                              i32.eq
                              br_if 0 (;@13;)
                              block  ;; label = @14
                                local.get 23
                                i32.const 8234
                                i32.sub
                                br_table 1 (;@13;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 0 (;@14;)
                              end
                              local.get 7
                              local.get 4
                              i32.const 2
                              i32.shl
                              i32.add
                              local.get 5
                              i32.store
                              local.get 4
                              i32.const 1
                              i32.add
                              local.set 4
                            end
                            block  ;; label = @13
                              local.get 16
                              local.get 11
                              local.get 3
                              i32.const -2
                              i32.xor
                              i32.add
                              local.tee 5
                              i32.const 1
                              i32.shl
                              i32.add
                              i32.load16_u
                              local.tee 23
                              i32.const 65532
                              i32.and
                              i32.const 8204
                              i32.eq
                              br_if 0 (;@13;)
                              block  ;; label = @14
                                local.get 23
                                i32.const 8234
                                i32.sub
                                br_table 1 (;@13;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 0 (;@14;)
                              end
                              local.get 7
                              local.get 4
                              i32.const 2
                              i32.shl
                              i32.add
                              local.get 5
                              i32.store
                              local.get 4
                              i32.const 1
                              i32.add
                              local.set 4
                            end
                            local.get 3
                            i32.const 2
                            i32.add
                            local.set 5
                            local.get 8
                            i32.const 2
                            i32.add
                            local.tee 8
                            local.get 6
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          i32.const -3
                          local.get 3
                          i32.sub
                          local.set 6
                        end
                        local.get 4
                        local.set 3
                        local.get 15
                        i32.const 1
                        i32.and
                        i32.eqz
                        br_if 3 (;@7;)
                        local.get 16
                        local.get 6
                        local.get 11
                        i32.add
                        local.tee 4
                        i32.const 1
                        i32.shl
                        i32.add
                        i32.load16_u
                        local.tee 5
                        i32.const 65532
                        i32.and
                        i32.const 8204
                        i32.eq
                        br_if 3 (;@7;)
                        local.get 5
                        i32.const 8234
                        i32.sub
                        br_table 3 (;@7;) 3 (;@7;) 3 (;@7;) 3 (;@7;) 3 (;@7;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 3 (;@7;) 3 (;@7;) 3 (;@7;) 3 (;@7;) 2 (;@8;)
                      end
                      local.get 15
                      i32.const 2147483646
                      i32.and
                      local.set 15
                      local.get 4
                      local.set 3
                      i32.const 0
                      local.set 5
                      loop  ;; label = @10
                        block  ;; label = @11
                          local.get 16
                          local.get 6
                          local.get 11
                          i32.add
                          local.tee 4
                          i32.const 1
                          i32.shl
                          i32.add
                          i32.load16_u
                          local.tee 23
                          i32.const 65532
                          i32.and
                          i32.const 8204
                          i32.eq
                          br_if 0 (;@11;)
                          block  ;; label = @12
                            local.get 23
                            i32.const 8234
                            i32.sub
                            br_table 1 (;@11;) 1 (;@11;) 1 (;@11;) 1 (;@11;) 1 (;@11;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 1 (;@11;) 1 (;@11;) 1 (;@11;) 1 (;@11;) 0 (;@12;)
                          end
                          local.get 7
                          local.get 3
                          i32.const 2
                          i32.shl
                          i32.add
                          local.get 4
                          i32.store
                          local.get 3
                          i32.const 1
                          i32.add
                          local.set 3
                        end
                        block  ;; label = @11
                          local.get 16
                          local.get 4
                          i32.const 1
                          i32.add
                          local.tee 4
                          i32.const 1
                          i32.shl
                          i32.add
                          i32.load16_u
                          local.tee 23
                          i32.const 65532
                          i32.and
                          i32.const 8204
                          i32.eq
                          br_if 0 (;@11;)
                          block  ;; label = @12
                            local.get 23
                            i32.const 8234
                            i32.sub
                            br_table 1 (;@11;) 1 (;@11;) 1 (;@11;) 1 (;@11;) 1 (;@11;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 1 (;@11;) 1 (;@11;) 1 (;@11;) 1 (;@11;) 0 (;@12;)
                          end
                          local.get 7
                          local.get 3
                          i32.const 2
                          i32.shl
                          i32.add
                          local.get 4
                          i32.store
                          local.get 3
                          i32.const 1
                          i32.add
                          local.set 3
                        end
                        local.get 11
                        i32.const 2
                        i32.add
                        local.set 11
                        local.get 5
                        i32.const 2
                        i32.add
                        local.tee 5
                        local.get 15
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 8
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 16
                    local.get 6
                    local.get 11
                    i32.add
                    local.tee 4
                    i32.const 1
                    i32.shl
                    i32.add
                    i32.load16_u
                    local.tee 5
                    i32.const 65532
                    i32.and
                    i32.const 8204
                    i32.eq
                    br_if 1 (;@7;)
                    block  ;; label = @9
                      local.get 5
                      i32.const 8234
                      i32.sub
                      br_table 2 (;@7;) 2 (;@7;) 2 (;@7;) 2 (;@7;) 2 (;@7;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 2 (;@7;) 2 (;@7;) 2 (;@7;) 2 (;@7;) 0 (;@9;)
                    end
                  end
                  local.get 7
                  local.get 3
                  i32.const 2
                  i32.shl
                  i32.add
                  local.get 4
                  i32.store
                  local.get 3
                  i32.const 1
                  i32.add
                  local.set 3
                end
                local.get 26
                i32.const 1
                i32.add
                local.tee 26
                local.get 28
                i32.ne
                br_if 0 (;@6;)
              end
              br 1 (;@4;)
            end
            local.get 14
            local.get 6
            i32.store
          end
          local.get 14
          i32.load
          i32.const 0
          i32.le_s
          if  ;; label = @4
            local.get 0
            i32.const 5
            i32.store offset=84
            local.get 0
            local.get 27
            i32.store offset=88
            local.get 0
            i32.load8_u offset=68
            local.set 3
            local.get 0
            i32.const 0
            i32.store8 offset=68
            local.get 0
            local.get 19
            local.get 24
            local.get 29
            i32.eqz
            i32.const 0
            local.get 14
            call $fn_2403
            local.get 0
            local.get 3
            i32.store8 offset=68
            local.get 0
            call $fn_2407
            block  ;; label = @5
              local.get 14
              i32.load
              i32.const 0
              i32.gt_s
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=220
              local.tee 14
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=224
              local.set 19
              i32.const 0
              local.set 5
              loop  ;; label = @6
                local.get 19
                local.get 10
                i32.const 12
                i32.mul
                i32.add
                local.tee 3
                i32.load offset=4
                local.tee 4
                local.get 5
                i32.sub
                local.tee 6
                i32.const 2
                i32.ge_s
                if  ;; label = @7
                  local.get 3
                  i32.load
                  local.tee 3
                  i32.const 2147483647
                  i32.and
                  local.tee 9
                  i32.const 1
                  i32.add
                  local.set 5
                  local.get 6
                  local.get 9
                  i32.add
                  local.set 9
                  local.get 7
                  local.get 3
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.set 6
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 7
                      local.get 5
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      local.tee 3
                      local.get 6
                      i32.sub
                      local.tee 11
                      local.get 11
                      i32.const 31
                      i32.shr_s
                      local.tee 11
                      i32.xor
                      local.get 11
                      i32.sub
                      i32.const 1
                      i32.eq
                      if  ;; label = @10
                        local.get 3
                        local.get 21
                        i32.add
                        i32.load8_u
                        local.get 6
                        local.get 21
                        i32.add
                        i32.load8_u
                        i32.eq
                        br_if 1 (;@9;)
                      end
                      local.get 12
                      i32.const 1
                      i32.add
                      local.set 12
                    end
                    local.get 3
                    local.set 6
                    local.get 5
                    i32.const 1
                    i32.add
                    local.tee 5
                    local.get 9
                    i32.lt_s
                    br_if 0 (;@8;)
                  end
                end
                local.get 4
                local.set 5
                local.get 10
                i32.const 1
                i32.add
                local.tee 10
                local.get 14
                i32.ne
                br_if 0 (;@6;)
              end
              block  ;; label = @6
                local.get 12
                i32.eqz
                if  ;; label = @7
                  i32.const 0
                  local.set 12
                  br 1 (;@6;)
                end
                local.get 0
                i32.const 60
                i32.add
                local.get 0
                i32.const 36
                i32.add
                local.get 0
                i32.load8_s offset=69
                local.get 12
                local.get 14
                i32.add
                i32.const 12
                i32.mul
                call $fn_1967
                i32.eqz
                br_if 1 (;@5;)
                local.get 14
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 0
                  i32.load offset=60
                  local.tee 3
                  local.get 19
                  i64.load align=4
                  i64.store align=4
                  local.get 3
                  local.get 19
                  i32.load offset=8
                  i32.store offset=8
                end
                local.get 0
                local.get 0
                i32.load offset=60
                local.tee 19
                i32.store offset=224
                local.get 0
                local.get 0
                i32.load offset=220
                local.get 12
                i32.add
                i32.store offset=220
              end
              local.get 19
              i32.const 20
              i32.sub
              local.set 15
              loop  ;; label = @6
                block (result i32)  ;; label = @7
                  local.get 14
                  i32.const 1
                  i32.sub
                  local.tee 4
                  i32.eqz
                  if  ;; label = @8
                    local.get 19
                    i32.load offset=4
                    br 1 (;@7;)
                  end
                  local.get 19
                  local.get 4
                  i32.const 12
                  i32.mul
                  i32.add
                  i32.load offset=4
                  local.get 15
                  local.get 14
                  i32.const 12
                  i32.mul
                  i32.add
                  i32.load
                  i32.sub
                end
                local.set 6
                local.get 19
                local.get 4
                i32.const 12
                i32.mul
                i32.add
                local.tee 5
                i32.load
                local.tee 9
                i32.const 2147483647
                i32.and
                local.set 3
                local.get 9
                i32.const 31
                i32.shr_u
                local.set 11
                block (result i32)  ;; label = @7
                  local.get 6
                  i32.const 1
                  i32.le_s
                  if  ;; label = @8
                    local.get 12
                    if  ;; label = @9
                      local.get 5
                      local.get 12
                      i32.const 12
                      i32.mul
                      i32.add
                      local.tee 6
                      local.get 5
                      i64.load align=4
                      i64.store align=4
                      local.get 6
                      local.get 5
                      i32.load offset=8
                      i32.store offset=8
                    end
                    local.get 7
                    local.get 3
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    br 1 (;@7;)
                  end
                  local.get 3
                  local.get 3
                  local.get 6
                  i32.add
                  i32.const 1
                  i32.sub
                  local.tee 13
                  local.get 9
                  i32.const 0
                  i32.ge_s
                  local.tee 6
                  select
                  local.set 8
                  i32.const -1
                  i32.const 1
                  local.get 6
                  select
                  local.set 16
                  local.get 13
                  local.get 3
                  local.get 6
                  select
                  local.tee 13
                  local.set 6
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 7
                      local.get 6
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      local.tee 9
                      local.get 7
                      local.get 6
                      local.get 16
                      i32.add
                      local.tee 3
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      local.tee 10
                      i32.sub
                      local.tee 18
                      local.get 18
                      i32.const 31
                      i32.shr_s
                      local.tee 18
                      i32.xor
                      local.get 18
                      i32.sub
                      i32.const 1
                      i32.eq
                      if  ;; label = @10
                        local.get 9
                        local.get 21
                        i32.add
                        i32.load8_u
                        local.get 10
                        local.get 21
                        i32.add
                        i32.load8_u
                        i32.eq
                        br_if 1 (;@9;)
                      end
                      local.get 5
                      local.get 12
                      i32.const 12
                      i32.mul
                      i32.add
                      local.tee 10
                      local.get 11
                      local.get 21
                      local.get 7
                      local.get 13
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      local.tee 18
                      local.get 9
                      local.get 9
                      local.get 18
                      i32.gt_s
                      select
                      local.tee 9
                      i32.add
                      i32.load8_u
                      i32.xor
                      i32.const 31
                      i32.shl
                      local.get 9
                      i32.or
                      i32.store
                      local.get 10
                      local.get 5
                      i32.load offset=4
                      local.tee 9
                      i32.store offset=4
                      local.get 5
                      local.get 9
                      local.get 6
                      local.get 13
                      i32.sub
                      local.tee 6
                      local.get 6
                      i32.const 31
                      i32.shr_s
                      local.tee 6
                      i32.xor
                      local.get 6
                      i32.sub
                      i32.const -1
                      i32.xor
                      i32.add
                      i32.store offset=4
                      local.get 10
                      local.get 5
                      i32.load offset=8
                      i32.const 10
                      i32.and
                      local.tee 6
                      i32.store offset=8
                      local.get 5
                      local.get 5
                      i32.load offset=8
                      local.get 6
                      i32.const -1
                      i32.xor
                      i32.and
                      i32.store offset=8
                      local.get 12
                      i32.const 1
                      i32.sub
                      local.set 12
                      local.get 3
                      local.set 13
                    end
                    local.get 3
                    local.tee 6
                    local.get 8
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  local.get 12
                  if  ;; label = @8
                    local.get 5
                    local.get 12
                    i32.const 12
                    i32.mul
                    i32.add
                    local.tee 3
                    local.get 5
                    i64.load align=4
                    i64.store align=4
                    local.get 3
                    local.get 5
                    i32.load offset=8
                    i32.store offset=8
                  end
                  local.get 7
                  local.get 13
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.tee 3
                  local.get 7
                  local.get 8
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.tee 6
                  local.get 3
                  local.get 6
                  i32.lt_s
                  select
                end
                local.set 3
                local.get 5
                local.get 12
                i32.const 12
                i32.mul
                i32.add
                local.get 11
                local.get 3
                local.get 21
                i32.add
                i32.load8_u
                i32.xor
                i32.const 31
                i32.shl
                local.get 3
                i32.or
                i32.store
                local.get 14
                i32.const 1
                i32.gt_s
                local.get 4
                local.set 14
                br_if 0 (;@6;)
              end
            end
            local.get 0
            local.get 0
            i32.load8_u offset=93
            i32.const 1
            i32.xor
            i32.store8 offset=93
          end
          local.get 0
          local.get 22
          i32.store offset=12
          local.get 0
          local.get 1
          i32.store offset=4
          local.get 0
          local.get 30
          i32.store offset=116
          local.get 0
          local.get 2
          i32.store offset=8
          local.get 22
          local.get 0
          i32.load offset=24
          local.tee 1
          local.get 1
          local.get 22
          i32.gt_s
          select
          local.tee 1
          if  ;; label = @4
            local.get 0
            i32.load offset=76
            local.get 21
            local.get 1
            memory.copy
          end
          local.get 0
          local.get 31
          i32.store offset=128
          local.get 0
          i32.load offset=220
          i32.const 2
          i32.lt_s
          br_if 0 (;@3;)
          local.get 0
          i32.const 2
          i32.store offset=116
        end
        local.get 7
        call $fn_214
        local.get 0
        i32.const 3
        i32.store offset=84
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      i32.store offset=16
      local.get 0
      local.get 1
      i32.store offset=4
      local.get 0
      i32.const 0
      i32.store
      local.get 0
      i32.const 1
      i32.store offset=132
      local.get 0
      local.get 3
      i32.store8 offset=93
      local.get 0
      local.get 2
      i32.store offset=12
      local.get 0
      local.get 2
      i32.store offset=8
      local.get 0
      i64.const 0
      i64.store offset=332 align=4
      local.get 0
      i32.const 0
      i32.store offset=224
      local.get 0
      i64.const 0
      i64.store offset=72 align=4
      local.get 0
      local.get 3
      i32.const 1
      i32.and
      local.tee 6
      i32.store offset=116
      local.get 0
      local.get 3
      i32.const 253
      i32.gt_u
      i32.store8 offset=94
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.eqz
            if  ;; label = @5
              local.get 3
              i32.const 254
              i32.ge_u
              if  ;; label = @6
                local.get 0
                i32.const 0
                i32.store8 offset=94
                local.get 0
                local.get 6
                i32.store8 offset=93
              end
              local.get 0
              i32.const 0
              i32.store offset=220
              local.get 0
              i32.const 0
              i32.store offset=132
              local.get 0
              i32.const 0
              i32.store offset=108
              local.get 0
              i32.const 0
              i32.store offset=100
              local.get 0
              local.get 6
              i32.const 2
              i32.shl
              i32.const 702912
              i32.add
              i32.load
              i32.store offset=120
              br 1 (;@4;)
            end
            local.get 0
            i32.const -1
            i32.store offset=220
            local.get 0
            local.get 0
            i32.load offset=56
            local.tee 6
            local.get 0
            i32.const 140
            i32.add
            local.get 6
            select
            i32.store offset=136
            local.get 0
            i32.load8_u offset=68
            local.set 6
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load offset=44
                local.tee 13
                i32.eqz
                if  ;; label = @7
                  local.get 6
                  i32.eqz
                  br_if 5 (;@2;)
                  local.get 0
                  local.get 2
                  call $fn_228
                  local.tee 13
                  i32.store offset=44
                  local.get 13
                  br_if 1 (;@6;)
                  br 5 (;@2;)
                end
                local.get 2
                local.get 0
                i32.load offset=20
                i32.le_s
                br_if 1 (;@5;)
                local.get 6
                i32.eqz
                br_if 4 (;@2;)
                local.get 13
                local.get 2
                call $fn_491
                local.tee 13
                i32.eqz
                br_if 4 (;@2;)
                local.get 0
                local.get 13
                i32.store offset=44
              end
              local.get 0
              local.get 2
              i32.store offset=20
              local.get 0
              i32.load8_u offset=93
              local.set 3
              local.get 0
              i32.load offset=8
              local.set 2
              local.get 0
              i32.load offset=4
              local.set 1
            end
            local.get 0
            local.get 13
            i32.store offset=72
            local.get 3
            i32.const 255
            i32.and
            i32.const 254
            i32.ge_u
            if  ;; label = @5
              local.get 0
              i32.load offset=84
              i32.const 5
              i32.sub
              i32.const 2
              i32.lt_u
              local.set 21
            end
            local.get 0
            i32.load offset=88
            local.tee 19
            i32.const 4
            i32.and
            if  ;; label = @5
              local.get 0
              i32.const 0
              i32.store offset=12
            end
            i32.const 1
            local.set 14
            local.get 3
            i32.const 1
            i32.and
            local.set 11
            local.get 0
            i32.load offset=136
            local.set 6
            block  ;; label = @5
              local.get 3
              i32.const 255
              i32.and
              local.tee 7
              i32.const 254
              i32.ge_u
              if  ;; label = @6
                local.get 6
                local.get 11
                i32.store offset=4
                local.get 11
                local.set 9
                local.get 0
                i32.load offset=100
                local.tee 10
                i32.const 0
                i32.le_s
                br_if 1 (;@5;)
                local.get 0
                i32.load offset=96
                local.set 14
                i32.const 0
                local.set 7
                i32.const 10
                local.set 6
                loop  ;; label = @7
                  block (result i32)  ;; label = @8
                    local.get 7
                    i32.const 1
                    i32.add
                    local.tee 9
                    local.get 14
                    local.get 7
                    i32.const 1
                    i32.shl
                    i32.add
                    i32.load16_u
                    local.tee 8
                    i32.const 64512
                    i32.and
                    i32.const 55296
                    i32.ne
                    br_if 0 (;@8;)
                    drop
                    local.get 9
                    local.get 9
                    local.get 10
                    i32.eq
                    br_if 0 (;@8;)
                    drop
                    local.get 9
                    local.get 14
                    local.get 9
                    i32.const 1
                    i32.shl
                    i32.add
                    i32.load16_u
                    local.tee 9
                    i32.const 64512
                    i32.and
                    i32.const 56320
                    i32.ne
                    br_if 0 (;@8;)
                    drop
                    local.get 8
                    i32.const 10
                    i32.shl
                    local.get 9
                    i32.add
                    i32.const 56613888
                    i32.sub
                    local.set 8
                    local.get 7
                    i32.const 2
                    i32.add
                  end
                  local.set 7
                  block  ;; label = @8
                    local.get 0
                    i32.load offset=352
                    local.tee 9
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=356
                      local.get 8
                      local.get 9
                      call_indirect (type 3)
                      local.tee 12
                      i32.const 23
                      i32.ne
                      br_if 1 (;@8;)
                    end
                    local.get 8
                    call $fn_1980
                    local.set 12
                  end
                  i32.const 10
                  local.get 12
                  local.get 12
                  i32.const 22
                  i32.gt_s
                  select
                  local.set 9
                  block  ;; label = @8
                    local.get 6
                    i32.const 255
                    i32.and
                    i32.const 10
                    i32.eq
                    if  ;; label = @9
                      i32.const 10
                      local.set 6
                      local.get 9
                      i32.const 255
                      i32.and
                      local.tee 12
                      i32.const 13
                      i32.gt_u
                      br_if 1 (;@8;)
                      i32.const 1
                      local.get 12
                      i32.shl
                      i32.const 8195
                      i32.and
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 9
                      local.set 6
                      br 1 (;@8;)
                    end
                    i32.const 10
                    local.get 6
                    local.get 9
                    i32.const 255
                    i32.and
                    i32.const 7
                    i32.eq
                    select
                    local.set 6
                  end
                  local.get 7
                  local.get 10
                  i32.lt_s
                  br_if 0 (;@7;)
                end
                i32.const 1
                local.set 14
                local.get 11
                local.set 9
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 6
                    i32.const 255
                    i32.and
                    br_table 0 (;@8;) 1 (;@7;) 1 (;@7;) 1 (;@7;) 1 (;@7;) 1 (;@7;) 1 (;@7;) 1 (;@7;) 1 (;@7;) 1 (;@7;) 3 (;@5;) 1 (;@7;)
                  end
                  i32.const 0
                  local.set 14
                  local.get 0
                  i32.load offset=136
                  i32.const 0
                  i32.store offset=4
                  br 2 (;@5;)
                end
                local.get 0
                i32.load offset=136
                i32.const 1
                i32.store offset=4
                i32.const 0
                local.set 14
                br 1 (;@5;)
              end
              local.get 6
              local.get 7
              i32.store offset=4
              i32.const 10
              local.set 9
              i32.const 0
              local.set 14
            end
            block  ;; label = @5
              local.get 2
              i32.const 0
              i32.le_s
              if  ;; label = @6
                i32.const -1
                local.set 19
                i32.const 0
                local.set 6
                br 1 (;@5;)
              end
              local.get 13
              i32.const 2
              i32.sub
              local.set 18
              local.get 0
              i32.const 140
              i32.add
              local.set 16
              local.get 19
              i32.const 2
              i32.and
              local.set 17
              i32.const -1
              local.set 10
              i32.const 0
              local.set 7
              i32.const -1
              local.set 19
              i32.const 0
              local.set 6
              loop  ;; label = @6
                block (result i32)  ;; label = @7
                  local.get 7
                  i32.const 1
                  i32.add
                  local.tee 8
                  local.get 1
                  local.get 7
                  i32.const 1
                  i32.shl
                  i32.add
                  i32.load16_u
                  local.tee 12
                  i32.const 64512
                  i32.and
                  i32.const 55296
                  i32.ne
                  br_if 0 (;@7;)
                  drop
                  local.get 8
                  local.get 2
                  local.get 8
                  i32.eq
                  br_if 0 (;@7;)
                  drop
                  local.get 8
                  local.get 1
                  local.get 8
                  i32.const 1
                  i32.shl
                  i32.add
                  i32.load16_u
                  local.tee 8
                  i32.const 64512
                  i32.and
                  i32.const 56320
                  i32.ne
                  br_if 0 (;@7;)
                  drop
                  local.get 12
                  i32.const 10
                  i32.shl
                  local.get 8
                  i32.add
                  i32.const 56613888
                  i32.sub
                  local.set 12
                  local.get 7
                  i32.const 2
                  i32.add
                end
                local.set 7
                block  ;; label = @7
                  local.get 0
                  i32.load offset=352
                  local.tee 8
                  if  ;; label = @8
                    local.get 0
                    i32.load offset=356
                    local.get 12
                    local.get 8
                    call_indirect (type 3)
                    local.tee 8
                    i32.const 23
                    i32.ne
                    br_if 1 (;@7;)
                  end
                  local.get 12
                  call $fn_1980
                  local.set 8
                end
                local.get 13
                local.get 7
                i32.const 1
                i32.sub
                local.tee 22
                i32.add
                local.tee 20
                i32.const 10
                local.get 8
                local.get 8
                i32.const 22
                i32.gt_s
                select
                local.tee 8
                i32.store8
                i32.const 1
                local.get 8
                i32.const 255
                i32.and
                local.tee 8
                i32.shl
                local.get 6
                i32.or
                local.set 6
                local.get 12
                i32.const 65536
                i32.ge_u
                if  ;; label = @7
                  local.get 7
                  local.get 18
                  i32.add
                  i32.const 18
                  i32.store8
                  local.get 6
                  i32.const 262144
                  i32.or
                  local.set 6
                end
                local.get 17
                if  ;; label = @7
                  local.get 15
                  local.get 12
                  i32.const 8234
                  i32.sub
                  i32.const 5
                  i32.lt_u
                  local.get 12
                  i32.const 8294
                  i32.sub
                  i32.const 4
                  i32.lt_u
                  i32.or
                  local.get 12
                  i32.const -4
                  i32.and
                  i32.const 8204
                  i32.eq
                  i32.or
                  i32.add
                  local.set 15
                end
                block  ;; label = @7
                  local.get 8
                  i32.eqz
                  if  ;; label = @8
                    i32.const 0
                    local.set 9
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 14
                        i32.const 1
                        i32.sub
                        br_table 0 (;@10;) 1 (;@9;) 3 (;@7;)
                      end
                      i32.const 0
                      local.set 14
                      local.get 0
                      i32.load offset=136
                      local.get 0
                      i32.load offset=132
                      i32.const 3
                      i32.shl
                      i32.add
                      i32.const 4
                      i32.sub
                      i32.const 0
                      i32.store
                      br 2 (;@7;)
                    end
                    local.get 6
                    i32.const 1048576
                    i32.or
                    local.get 6
                    local.get 10
                    i32.const 126
                    i32.lt_s
                    select
                    local.set 6
                    i32.const 3
                    local.set 14
                    br 1 (;@7;)
                  end
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 8
                      i32.const 1
                      i32.sub
                      br_table 0 (;@9;) 1 (;@8;) 1 (;@8;) 1 (;@8;) 1 (;@8;) 1 (;@8;) 1 (;@8;) 1 (;@8;) 1 (;@8;) 1 (;@8;) 1 (;@8;) 1 (;@8;) 0 (;@9;) 1 (;@8;)
                    end
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 14
                          i32.const 1
                          i32.sub
                          br_table 0 (;@11;) 1 (;@10;) 2 (;@9;)
                        end
                        local.get 0
                        i32.load offset=136
                        local.get 0
                        i32.load offset=132
                        i32.const 3
                        i32.shl
                        i32.add
                        i32.const 4
                        i32.sub
                        i32.const 1
                        i32.store
                        i32.const 0
                        local.set 14
                        br 1 (;@9;)
                      end
                      i32.const 3
                      local.set 14
                      local.get 10
                      i32.const 125
                      i32.gt_s
                      br_if 0 (;@9;)
                      local.get 13
                      local.get 25
                      i32.const 512
                      i32.add
                      local.get 10
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      i32.add
                      i32.const 21
                      i32.store8
                      local.get 6
                      i32.const 2097152
                      i32.or
                      local.set 6
                    end
                    local.get 22
                    local.get 19
                    local.get 8
                    i32.const 13
                    i32.eq
                    select
                    local.set 19
                    i32.const 1
                    local.set 9
                    br 1 (;@7;)
                  end
                  local.get 8
                  i32.const 19
                  i32.sub
                  i32.const 2
                  i32.le_u
                  if  ;; label = @8
                    local.get 10
                    i32.const 1
                    i32.add
                    local.set 12
                    local.get 10
                    i32.const 124
                    i32.le_s
                    if  ;; label = @9
                      local.get 25
                      local.get 12
                      i32.const 2
                      i32.shl
                      local.tee 10
                      i32.add
                      local.get 14
                      i32.store
                      local.get 25
                      i32.const 512
                      i32.add
                      local.get 10
                      i32.add
                      local.get 22
                      i32.store
                    end
                    i32.const 3
                    local.set 14
                    local.get 8
                    i32.const 19
                    i32.eq
                    if  ;; label = @9
                      local.get 20
                      i32.const 20
                      i32.store8
                      i32.const 2
                      local.set 14
                    end
                    local.get 12
                    local.set 10
                    br 1 (;@7;)
                  end
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 8
                      i32.const 7
                      i32.sub
                      br_table 1 (;@8;) 2 (;@7;) 2 (;@7;) 2 (;@7;) 2 (;@7;) 2 (;@7;) 2 (;@7;) 2 (;@7;) 2 (;@7;) 2 (;@7;) 2 (;@7;) 2 (;@7;) 2 (;@7;) 2 (;@7;) 2 (;@7;) 0 (;@9;) 2 (;@7;)
                    end
                    local.get 6
                    i32.const 1048576
                    i32.or
                    local.get 6
                    local.get 10
                    i32.const 126
                    i32.lt_s
                    select
                    local.get 6
                    local.get 14
                    i32.const 2
                    i32.eq
                    select
                    local.set 6
                    local.get 10
                    i32.const 0
                    i32.lt_s
                    br_if 1 (;@7;)
                    local.get 10
                    i32.const 125
                    i32.le_s
                    if  ;; label = @9
                      local.get 25
                      local.get 10
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      local.set 14
                    end
                    local.get 10
                    i32.const 1
                    i32.sub
                    local.set 10
                    br 1 (;@7;)
                  end
                  local.get 2
                  local.get 7
                  i32.gt_s
                  local.set 8
                  block  ;; label = @8
                    local.get 12
                    i32.const 13
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 2
                    local.get 7
                    i32.le_s
                    br_if 0 (;@8;)
                    i32.const 1
                    local.set 8
                    local.get 1
                    local.get 7
                    i32.const 1
                    i32.shl
                    i32.add
                    i32.load16_u
                    i32.const 10
                    i32.ne
                    br_if 0 (;@8;)
                    br 1 (;@7;)
                  end
                  local.get 0
                  i32.load offset=136
                  local.tee 22
                  local.get 0
                  i32.load offset=132
                  local.tee 12
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 20
                  i32.const 8
                  i32.sub
                  local.get 7
                  i32.store
                  local.get 9
                  i32.const 255
                  i32.and
                  i32.const 1
                  i32.eq
                  local.get 21
                  i32.and
                  if  ;; label = @8
                    local.get 20
                    i32.const 4
                    i32.sub
                    i32.const 1
                    i32.store
                  end
                  local.get 0
                  i32.load8_u offset=88
                  i32.const 4
                  i32.and
                  if  ;; label = @8
                    local.get 0
                    local.get 15
                    i32.store offset=348
                    local.get 0
                    local.get 7
                    i32.store offset=12
                  end
                  local.get 8
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 12
                  i32.const 1
                  i32.add
                  local.tee 8
                  i32.store offset=132
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 16
                      local.get 22
                      i32.eq
                      if  ;; label = @10
                        local.get 12
                        i32.const 10
                        i32.lt_s
                        br_if 1 (;@9;)
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 0
                            i32.load offset=56
                            local.tee 12
                            i32.eqz
                            if  ;; label = @13
                              local.get 0
                              i32.const 160
                              call $fn_228
                              local.tee 12
                              i32.store offset=56
                              local.get 12
                              br_if 1 (;@12;)
                              br 5 (;@8;)
                            end
                            local.get 0
                            i32.load offset=32
                            i32.const 159
                            i32.gt_s
                            br_if 1 (;@11;)
                            local.get 12
                            i32.const 160
                            call $fn_491
                            local.tee 12
                            i32.eqz
                            br_if 4 (;@8;)
                            local.get 0
                            local.get 12
                            i32.store offset=56
                          end
                          local.get 0
                          i32.const 160
                          i32.store offset=32
                        end
                        local.get 0
                        local.get 12
                        i32.store offset=136
                        local.get 12
                        local.get 16
                        i32.const 80
                        memory.copy
                        br 1 (;@9;)
                      end
                      local.get 8
                      i32.const 4
                      i32.shl
                      local.set 8
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 0
                          i32.load offset=56
                          local.tee 12
                          i32.eqz
                          if  ;; label = @12
                            local.get 0
                            local.get 8
                            call $fn_228
                            local.tee 12
                            i32.store offset=56
                            local.get 12
                            br_if 1 (;@11;)
                            br 4 (;@8;)
                          end
                          local.get 8
                          local.get 0
                          i32.load offset=32
                          i32.le_s
                          br_if 1 (;@10;)
                          local.get 12
                          local.get 8
                          call $fn_491
                          local.tee 12
                          i32.eqz
                          br_if 3 (;@8;)
                          local.get 0
                          local.get 12
                          i32.store offset=56
                        end
                        local.get 0
                        local.get 8
                        i32.store offset=32
                      end
                      local.get 0
                      local.get 12
                      i32.store offset=136
                    end
                    local.get 3
                    i32.const 255
                    i32.and
                    i32.const 254
                    i32.ge_u
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=136
                      local.get 0
                      i32.load offset=132
                      i32.const 3
                      i32.shl
                      i32.add
                      i32.const 4
                      i32.sub
                      local.get 11
                      i32.store
                      i32.const -1
                      local.set 10
                      i32.const 1
                      local.set 14
                      local.get 11
                      local.set 9
                      br 2 (;@7;)
                    end
                    local.get 0
                    i32.load offset=136
                    local.get 0
                    i32.load offset=132
                    i32.const 3
                    i32.shl
                    i32.add
                    i32.const 4
                    i32.sub
                    local.get 0
                    i32.load8_u offset=93
                    i32.store
                    i32.const -1
                    local.set 10
                    i32.const 0
                    local.set 14
                    br 1 (;@7;)
                  end
                  local.get 5
                  i32.const 7
                  i32.store
                  br 6 (;@1;)
                end
                local.get 2
                local.get 7
                i32.gt_s
                br_if 0 (;@6;)
              end
              local.get 10
              i32.const 0
              i32.lt_s
              br_if 0 (;@5;)
              i32.const 2
              local.get 14
              local.get 10
              i32.const 125
              i32.gt_u
              select
              local.set 12
              i32.const 125
              local.get 10
              local.get 10
              i32.const 125
              i32.ge_u
              select
              local.set 7
              loop  ;; label = @6
                local.get 12
                i32.const 2
                i32.eq
                if  ;; label = @7
                  local.get 6
                  i32.const 1048576
                  i32.or
                  local.set 6
                  br 2 (;@5;)
                end
                local.get 7
                i32.const 0
                i32.gt_s
                local.get 25
                local.get 7
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.set 12
                local.get 7
                i32.const 1
                i32.sub
                local.set 7
                br_if 0 (;@6;)
              end
            end
            block  ;; label = @5
              local.get 0
              i32.load8_u offset=88
              i32.const 4
              i32.and
              if  ;; label = @6
                local.get 0
                i32.load offset=12
                local.get 2
                i32.ge_s
                br_if 1 (;@5;)
                local.get 0
                local.get 0
                i32.load offset=132
                i32.const 1
                i32.sub
                i32.store offset=132
                br 1 (;@5;)
              end
              local.get 0
              i32.load offset=136
              local.get 0
              i32.load offset=132
              i32.const 3
              i32.shl
              i32.add
              i32.const 8
              i32.sub
              local.get 2
              i32.store
              local.get 0
              local.get 15
              i32.store offset=348
            end
            local.get 9
            i32.const 255
            i32.and
            i32.const 1
            i32.eq
            local.get 21
            i32.and
            if  ;; label = @5
              local.get 0
              i32.load offset=136
              local.get 0
              i32.load offset=132
              i32.const 3
              i32.shl
              i32.add
              i32.const 4
              i32.sub
              i32.const 1
              i32.store
            end
            local.get 3
            i32.const 255
            i32.and
            i32.const 254
            i32.ge_u
            if  ;; label = @5
              local.get 0
              local.get 0
              i32.load offset=136
              i32.load offset=4
              i32.store8 offset=93
            end
            local.get 0
            i32.load offset=132
            local.tee 1
            i32.const 0
            i32.gt_s
            if  ;; label = @5
              local.get 0
              i32.load offset=136
              local.set 2
              i32.const 0
              local.set 7
              local.get 1
              i32.const 5
              i32.ge_u
              if  ;; label = @6
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                local.get 6
                i32x4.replace_lane 0
                local.set 32
                local.get 1
                local.get 1
                i32.const 3
                i32.and
                local.tee 3
                i32.const 4
                local.get 3
                select
                i32.sub
                local.set 7
                i32.const 0
                local.set 6
                loop  ;; label = @7
                  local.get 2
                  local.get 6
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 3
                  v128.load offset=20 align=4
                  local.set 33
                  local.get 3
                  v128.load offset=4 align=4
                  local.get 33
                  i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
                  v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
                  v128.and
                  local.tee 33
                  i32x4.extract_lane 3
                  i32.const 2
                  i32.shl
                  i32.const 702912
                  i32.add
                  local.get 33
                  i32x4.extract_lane 2
                  i32.const 2
                  i32.shl
                  i32.const 702912
                  i32.add
                  local.get 33
                  i32x4.extract_lane 1
                  i32.const 2
                  i32.shl
                  i32.const 702912
                  i32.add
                  local.get 33
                  i32x4.extract_lane 0
                  i32.const 2
                  i32.shl
                  i32.const 702912
                  i32.add
                  v128.load32_zero
                  v128.load32_lane 1
                  v128.load32_lane 2
                  v128.load32_lane 3
                  local.get 32
                  v128.or
                  local.set 32
                  local.get 6
                  i32.const 4
                  i32.add
                  local.tee 6
                  local.get 7
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 32
                local.get 32
                local.get 33
                i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                v128.or
                local.tee 32
                local.get 32
                local.get 32
                i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                v128.or
                i32x4.extract_lane 0
                local.set 6
              end
              loop  ;; label = @6
                local.get 2
                local.get 7
                i32.const 3
                i32.shl
                i32.add
                i32.load offset=4
                i32.const 1
                i32.and
                i32.const 2
                i32.shl
                i32.const 702912
                i32.add
                i32.load
                local.get 6
                i32.or
                local.set 6
                local.get 7
                i32.const 1
                i32.add
                local.tee 7
                local.get 1
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 0
            local.get 19
            i32.store offset=124
            local.get 0
            local.get 6
            local.get 6
            i32.const 128
            i32.and
            i32.const 7
            i32.shr_u
            local.get 0
            i32.load8_u offset=92
            i32.const 0
            i32.ne
            i32.and
            i32.or
            i32.store offset=120
            local.get 0
            local.get 0
            i32.load offset=12
            local.tee 11
            i32.store offset=128
            local.get 0
            i32.load offset=72
            local.set 21
            block  ;; label = @5
              local.get 4
              i32.eqz
              if  ;; label = @6
                local.get 0
                i32.const 48
                i32.add
                local.get 0
                i32.const 24
                i32.add
                local.get 0
                i32.load8_s offset=68
                local.get 11
                call $fn_1967
                if  ;; label = @7
                  local.get 0
                  local.get 0
                  i32.load offset=48
                  i32.store offset=76
                  i32.const 0
                  local.set 7
                  i32.const 0
                  local.set 12
                  i32.const 0
                  local.set 13
                  i32.const 0
                  local.set 19
                  global.get 0
                  i32.const 2800
                  i32.sub
                  local.tee 10
                  global.set 0
                  block (result i32)  ;; label = @8
                    block  ;; label = @9
                      local.get 0
                      i32.load8_u offset=94
                      local.tee 6
                      if  ;; label = @10
                        local.get 0
                        i32.load offset=136
                        local.tee 1
                        i32.load
                        i32.const 0
                        i32.le_s
                        br_if 1 (;@9;)
                      end
                      local.get 0
                      i32.load8_u offset=93
                      br 1 (;@8;)
                    end
                    block  ;; label = @9
                      local.get 0
                      i32.load offset=132
                      local.tee 2
                      i32.const 0
                      i32.gt_s
                      if  ;; label = @10
                        loop  ;; label = @11
                          local.get 1
                          local.get 7
                          i32.const 3
                          i32.shl
                          i32.add
                          i32.load
                          i32.const 0
                          i32.gt_s
                          br_if 2 (;@9;)
                          local.get 7
                          i32.const 1
                          i32.add
                          local.tee 7
                          local.get 2
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 2
                      i32.const 1
                      i32.sub
                      local.set 7
                    end
                    local.get 1
                    local.get 7
                    i32.const 3
                    i32.shl
                    i32.add
                    i32.load offset=4
                  end
                  local.set 3
                  local.get 0
                  i32.load offset=120
                  local.set 2
                  local.get 0
                  i32.load offset=12
                  local.set 16
                  local.get 0
                  i32.load offset=4
                  local.set 22
                  local.get 0
                  i32.load offset=76
                  local.set 15
                  local.get 0
                  i32.load offset=72
                  local.set 27
                  i32.const 0
                  local.set 1
                  local.get 0
                  i32.const 0
                  i32.store offset=240
                  block  ;; label = @8
                    local.get 5
                    i32.load
                    i32.const 0
                    i32.gt_s
                    br_if 0 (;@8;)
                    local.get 2
                    i32.const 2154498
                    i32.and
                    i32.eqz
                    if  ;; label = @9
                      local.get 2
                      i32.const 32
                      i32.and
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 2
                      i32.const 6103000
                      i32.and
                      i32.eqz
                      br_if 1 (;@8;)
                    end
                    local.get 2
                    i32.const 26220581
                    i32.and
                    i32.eqz
                    if  ;; label = @9
                      i32.const 1
                      local.set 1
                      br 1 (;@8;)
                    end
                    i32.const 2
                    local.set 1
                    local.get 0
                    i32.load offset=84
                    local.tee 9
                    i32.const 2
                    i32.ge_s
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=132
                      local.tee 8
                      i32.const 0
                      i32.le_s
                      br_if 1 (;@8;)
                      local.get 0
                      i32.load offset=136
                      local.tee 2
                      i32.load
                      local.tee 1
                      i32.const 0
                      i32.gt_s
                      if  ;; label = @10
                        local.get 1
                        if  ;; label = @11
                          local.get 15
                          local.get 2
                          i32.load offset=4
                          local.get 1
                          memory.fill
                        end
                        local.get 0
                        i32.load offset=132
                        local.set 8
                      end
                      i32.const 2
                      local.set 1
                      local.get 8
                      i32.const 2
                      i32.lt_s
                      br_if 1 (;@8;)
                      i32.const 1
                      local.set 7
                      loop  ;; label = @10
                        local.get 0
                        i32.load offset=136
                        local.get 7
                        i32.const 3
                        i32.shl
                        i32.add
                        local.tee 2
                        i32.load
                        local.tee 6
                        local.get 2
                        i32.const 8
                        i32.sub
                        i32.load
                        local.tee 3
                        i32.gt_s
                        if  ;; label = @11
                          local.get 6
                          local.get 3
                          i32.sub
                          local.tee 6
                          if  ;; label = @12
                            local.get 3
                            local.get 15
                            i32.add
                            local.get 2
                            i32.load offset=4
                            local.get 6
                            memory.fill
                          end
                          local.get 0
                          i32.load offset=132
                          local.set 8
                        end
                        local.get 7
                        i32.const 1
                        i32.add
                        local.tee 7
                        local.get 8
                        i32.lt_s
                        br_if 0 (;@10;)
                      end
                      br 1 (;@8;)
                    end
                    local.get 2
                    i32.const 7985152
                    i32.and
                    i32.eqz
                    if  ;; label = @9
                      local.get 10
                      i32.const 0
                      i32.store offset=768
                      local.get 10
                      i32.const 0
                      i32.store offset=760
                      local.get 10
                      local.get 0
                      i32.store offset=268
                      local.get 10
                      block (result i32)  ;; label = @10
                        block  ;; label = @11
                          local.get 6
                          if  ;; label = @12
                            local.get 0
                            i32.load offset=136
                            local.tee 1
                            i32.load
                            i32.const 0
                            i32.le_s
                            br_if 1 (;@11;)
                          end
                          local.get 0
                          i32.load8_u offset=93
                          br 1 (;@10;)
                        end
                        block  ;; label = @11
                          local.get 0
                          i32.load offset=132
                          local.tee 2
                          i32.const 0
                          i32.gt_s
                          if  ;; label = @12
                            i32.const 0
                            local.set 7
                            loop  ;; label = @13
                              local.get 1
                              local.get 7
                              i32.const 3
                              i32.shl
                              i32.add
                              i32.load
                              i32.const 0
                              i32.gt_s
                              br_if 2 (;@11;)
                              local.get 7
                              i32.const 1
                              i32.add
                              local.tee 7
                              local.get 2
                              i32.ne
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 2
                          i32.const 1
                          i32.sub
                          local.set 7
                        end
                        local.get 1
                        local.get 7
                        i32.const 3
                        i32.shl
                        i32.add
                        i32.load offset=4
                      end
                      i32.store8 offset=772
                      block (result i32)  ;; label = @10
                        block  ;; label = @11
                          local.get 6
                          if  ;; label = @12
                            local.get 0
                            i32.load offset=136
                            local.tee 1
                            i32.load
                            i32.const 0
                            i32.le_s
                            br_if 1 (;@11;)
                          end
                          local.get 0
                          i32.load8_u offset=93
                          br 1 (;@10;)
                        end
                        block  ;; label = @11
                          local.get 0
                          i32.load offset=132
                          local.tee 2
                          i32.const 0
                          i32.gt_s
                          if  ;; label = @12
                            i32.const 0
                            local.set 7
                            loop  ;; label = @13
                              local.get 1
                              local.get 7
                              i32.const 3
                              i32.shl
                              i32.add
                              i32.load
                              i32.const 0
                              i32.gt_s
                              br_if 2 (;@11;)
                              local.get 7
                              i32.const 1
                              i32.add
                              local.tee 7
                              local.get 2
                              i32.ne
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 2
                          i32.const 1
                          i32.sub
                          local.set 7
                        end
                        local.get 1
                        local.get 7
                        i32.const 3
                        i32.shl
                        i32.add
                        i32.load offset=4
                      end
                      local.set 1
                      local.get 10
                      i32.const 0
                      i32.store offset=764
                      local.get 10
                      local.get 1
                      i32.const 1
                      i32.and
                      local.tee 1
                      i32.store offset=776
                      local.get 10
                      local.get 1
                      i32.store8 offset=773
                      local.get 10
                      local.get 1
                      i32.store8 offset=774
                      local.get 10
                      block (result i32)  ;; label = @10
                        local.get 0
                        i32.load offset=52
                        local.tee 7
                        if  ;; label = @11
                          local.get 0
                          i32.load offset=28
                          i32.const 24
                          i32.div_u
                          br 1 (;@10;)
                        end
                        local.get 10
                        i32.const 272
                        i32.add
                        local.set 7
                        i32.const 20
                      end
                      i32.store offset=756
                      local.get 10
                      local.get 7
                      i32.store offset=752
                      local.get 10
                      local.get 9
                      i32.const 1
                      i32.eq
                      i32.store8 offset=2796
                      i32.const 2
                      local.set 1
                      local.get 0
                      i32.load offset=132
                      local.tee 3
                      i32.const 0
                      i32.le_s
                      br_if 1 (;@8;)
                      i32.const 0
                      local.set 9
                      loop  ;; label = @10
                        local.get 0
                        i32.load offset=136
                        local.set 2
                        i32.const 0
                        local.set 7
                        local.get 9
                        if  ;; label = @11
                          local.get 2
                          local.get 9
                          i32.const 3
                          i32.shl
                          i32.add
                          i32.const 8
                          i32.sub
                          i32.load
                          local.set 7
                        end
                        local.get 2
                        local.get 9
                        i32.const 3
                        i32.shl
                        i32.add
                        local.tee 2
                        i32.load
                        local.tee 6
                        local.get 7
                        i32.gt_s
                        if  ;; label = @11
                          local.get 2
                          i32.load offset=4
                          local.tee 3
                          i32.const 1
                          i32.and
                          local.set 2
                          loop  ;; label = @12
                            local.get 7
                            local.get 15
                            i32.add
                            local.get 3
                            i32.store8
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 7
                                  local.get 27
                                  i32.add
                                  i32.load8_u
                                  i32.const 7
                                  i32.sub
                                  br_table 0 (;@15;) 1 (;@14;) 1 (;@14;) 1 (;@14;) 1 (;@14;) 1 (;@14;) 1 (;@14;) 1 (;@14;) 1 (;@14;) 1 (;@14;) 1 (;@14;) 2 (;@13;) 1 (;@14;)
                                end
                                local.get 7
                                i32.const 1
                                i32.add
                                local.tee 12
                                local.get 16
                                i32.ge_s
                                br_if 1 (;@13;)
                                local.get 22
                                local.get 7
                                i32.const 1
                                i32.shl
                                i32.add
                                i32.load16_u
                                i32.const 13
                                i32.eq
                                if  ;; label = @15
                                  local.get 22
                                  local.get 12
                                  i32.const 1
                                  i32.shl
                                  i32.add
                                  i32.load16_u
                                  i32.const 10
                                  i32.eq
                                  br_if 2 (;@13;)
                                end
                                local.get 10
                                local.get 2
                                i32.store8 offset=774
                                local.get 10
                                local.get 3
                                i32.store8 offset=772
                                local.get 10
                                i32.const 0
                                i32.store16 offset=770
                                local.get 10
                                i64.const 0
                                i64.store offset=760 align=4
                                local.get 10
                                local.get 2
                                i32.store offset=776
                                local.get 10
                                local.get 2
                                i32.store8 offset=773
                                br 1 (;@13;)
                              end
                              local.get 10
                              i32.const 268
                              i32.add
                              local.get 7
                              call $fn_4883
                              br_if 0 (;@13;)
                              local.get 5
                              i32.const 7
                              i32.store
                              i32.const 0
                              local.set 1
                              br 5 (;@8;)
                            end
                            local.get 7
                            i32.const 1
                            i32.add
                            local.tee 7
                            local.get 6
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          local.get 0
                          i32.load offset=132
                          local.set 3
                        end
                        local.get 9
                        i32.const 1
                        i32.add
                        local.tee 9
                        local.get 3
                        i32.lt_s
                        br_if 0 (;@10;)
                      end
                      br 1 (;@8;)
                    end
                    local.get 10
                    i32.const 0
                    i32.store offset=768
                    local.get 10
                    i32.const 0
                    i32.store offset=760
                    local.get 10
                    local.get 0
                    i32.store offset=268
                    local.get 10
                    block (result i32)  ;; label = @9
                      block  ;; label = @10
                        local.get 6
                        if  ;; label = @11
                          local.get 0
                          i32.load offset=136
                          local.tee 1
                          i32.load
                          i32.const 0
                          i32.le_s
                          br_if 1 (;@10;)
                        end
                        local.get 0
                        i32.load8_u offset=93
                        br 1 (;@9;)
                      end
                      block  ;; label = @10
                        local.get 0
                        i32.load offset=132
                        local.tee 2
                        i32.const 0
                        i32.gt_s
                        if  ;; label = @11
                          i32.const 0
                          local.set 7
                          loop  ;; label = @12
                            local.get 1
                            local.get 7
                            i32.const 3
                            i32.shl
                            i32.add
                            i32.load
                            i32.const 0
                            i32.gt_s
                            br_if 2 (;@10;)
                            local.get 7
                            i32.const 1
                            i32.add
                            local.tee 7
                            local.get 2
                            i32.ne
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 2
                        i32.const 1
                        i32.sub
                        local.set 7
                      end
                      local.get 1
                      local.get 7
                      i32.const 3
                      i32.shl
                      i32.add
                      i32.load offset=4
                    end
                    i32.store8 offset=772
                    block (result i32)  ;; label = @9
                      block  ;; label = @10
                        local.get 6
                        if  ;; label = @11
                          local.get 0
                          i32.load offset=136
                          local.tee 1
                          i32.load
                          i32.const 0
                          i32.le_s
                          br_if 1 (;@10;)
                        end
                        local.get 0
                        i32.load8_u offset=93
                        br 1 (;@9;)
                      end
                      block  ;; label = @10
                        local.get 0
                        i32.load offset=132
                        local.tee 2
                        i32.const 0
                        i32.gt_s
                        if  ;; label = @11
                          i32.const 0
                          local.set 7
                          loop  ;; label = @12
                            local.get 1
                            local.get 7
                            i32.const 3
                            i32.shl
                            i32.add
                            i32.load
                            i32.const 0
                            i32.gt_s
                            br_if 2 (;@10;)
                            local.get 7
                            i32.const 1
                            i32.add
                            local.tee 7
                            local.get 2
                            i32.ne
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 2
                        i32.const 1
                        i32.sub
                        local.set 7
                      end
                      local.get 1
                      local.get 7
                      i32.const 3
                      i32.shl
                      i32.add
                      i32.load offset=4
                    end
                    local.set 1
                    local.get 10
                    i32.const 0
                    i32.store offset=764
                    local.get 10
                    local.get 1
                    i32.const 1
                    i32.and
                    local.tee 1
                    i32.store offset=776
                    local.get 10
                    local.get 1
                    i32.store8 offset=773
                    local.get 10
                    local.get 1
                    i32.store8 offset=774
                    local.get 10
                    block (result i32)  ;; label = @9
                      local.get 0
                      i32.load offset=52
                      local.tee 7
                      if  ;; label = @10
                        local.get 0
                        i32.load offset=28
                        i32.const 24
                        i32.div_u
                        br 1 (;@9;)
                      end
                      local.get 10
                      i32.const 272
                      i32.add
                      local.set 7
                      i32.const 20
                    end
                    i32.store offset=756
                    local.get 10
                    local.get 7
                    i32.store offset=752
                    local.get 10
                    local.get 9
                    i32.const 1
                    i32.eq
                    i32.store8 offset=2796
                    local.get 10
                    local.get 3
                    i32.const 255
                    i32.and
                    i32.store16
                    i32.const 0
                    local.set 8
                    block  ;; label = @9
                      local.get 16
                      i32.const 0
                      i32.le_s
                      br_if 0 (;@9;)
                      local.get 10
                      i32.const 764
                      i32.add
                      local.set 18
                      local.get 10
                      i32.const 774
                      i32.add
                      local.set 24
                      i32.const 0
                      local.set 9
                      i32.const 0
                      local.set 6
                      local.get 3
                      local.set 1
                      i32.const 0
                      local.set 7
                      loop  ;; label = @10
                        local.get 1
                        local.set 2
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
                                            local.get 7
                                            local.get 27
                                            i32.add
                                            local.tee 14
                                            i32.load8_u
                                            local.tee 17
                                            i32.const 7
                                            i32.sub
                                            br_table 5 (;@15;) 7 (;@13;) 7 (;@13;) 7 (;@13;) 0 (;@20;) 0 (;@20;) 7 (;@13;) 0 (;@20;) 0 (;@20;) 1 (;@19;) 7 (;@13;) 6 (;@14;) 7 (;@13;) 3 (;@17;) 3 (;@17;) 4 (;@16;) 7 (;@13;)
                                          end
                                          local.get 7
                                          local.get 15
                                          i32.add
                                          local.get 3
                                          i32.store8
                                          local.get 8
                                          i32.const 262144
                                          i32.or
                                          local.set 8
                                          block  ;; label = @20
                                            local.get 17
                                            i32.const 11
                                            i32.sub
                                            i32.const 255
                                            i32.and
                                            i32.const 1
                                            i32.le_u
                                            if (result i32)  ;; label = @21
                                              local.get 2
                                              i32.const 2
                                              i32.add
                                              i32.const 126
                                              i32.and
                                            else
                                              local.get 2
                                              i32.const 127
                                              i32.and
                                              i32.const 1
                                              i32.add
                                              i32.const 1
                                              i32.or
                                            end
                                            local.tee 1
                                            i32.const 125
                                            i32.gt_u
                                            br_if 0 (;@20;)
                                            local.get 13
                                            br_if 0 (;@20;)
                                            local.get 19
                                            br_if 0 (;@20;)
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                local.get 17
                                                i32.const 12
                                                i32.sub
                                                br_table 0 (;@22;) 1 (;@21;) 1 (;@21;) 0 (;@22;) 1 (;@21;)
                                              end
                                              local.get 1
                                              i32.const -128
                                              i32.or
                                              local.set 1
                                            end
                                            local.get 10
                                            local.get 9
                                            i32.const 1
                                            i32.add
                                            local.tee 9
                                            i32.const 1
                                            i32.shl
                                            i32.add
                                            local.get 1
                                            i32.const 255
                                            i32.and
                                            i32.store16
                                            i32.const 0
                                            local.set 13
                                            br 2 (;@18;)
                                          end
                                          local.get 19
                                          local.get 13
                                          i32.eqz
                                          i32.add
                                          local.set 19
                                          local.get 2
                                          local.set 1
                                          br 8 (;@11;)
                                        end
                                        local.get 7
                                        local.get 15
                                        i32.add
                                        local.get 3
                                        i32.store8
                                        local.get 8
                                        i32.const 262144
                                        i32.or
                                        local.set 8
                                        local.get 13
                                        br_if 7 (;@11;)
                                        local.get 19
                                        if  ;; label = @19
                                          local.get 19
                                          i32.const 1
                                          i32.sub
                                          local.set 19
                                          i32.const 0
                                          local.set 13
                                          br 8 (;@11;)
                                        end
                                        i32.const 0
                                        local.set 13
                                        local.get 9
                                        i32.eqz
                                        if  ;; label = @19
                                          i32.const 0
                                          local.set 9
                                          i32.const 0
                                          local.set 19
                                          br 8 (;@11;)
                                        end
                                        local.get 10
                                        local.get 9
                                        i32.const 1
                                        i32.shl
                                        i32.add
                                        i32.load16_u
                                        i32.const 255
                                        i32.gt_u
                                        if  ;; label = @19
                                          i32.const 0
                                          local.set 19
                                          br 8 (;@11;)
                                        end
                                        local.get 10
                                        local.get 9
                                        i32.const 1
                                        i32.sub
                                        local.tee 9
                                        i32.const 1
                                        i32.shl
                                        i32.add
                                        i32.load8_u
                                        local.set 1
                                      end
                                      local.get 7
                                      local.set 6
                                      i32.const 0
                                      local.set 19
                                      br 6 (;@11;)
                                    end
                                    local.get 7
                                    local.get 15
                                    i32.add
                                    local.get 2
                                    i32.const 127
                                    i32.and
                                    local.tee 20
                                    i32.store8
                                    local.get 8
                                    local.get 2
                                    i32.const 1
                                    i32.and
                                    i32.const 2
                                    i32.shl
                                    i32.const 702912
                                    i32.add
                                    i32.load
                                    i32.or
                                    local.set 8
                                    local.get 3
                                    i32.const 127
                                    i32.and
                                    local.tee 26
                                    local.get 20
                                    i32.eq
                                    if (result i32)  ;; label = @17
                                      local.get 8
                                      i32.const 1024
                                      i32.or
                                    else
                                      i32.const 1
                                      local.get 10
                                      i32.load offset=268
                                      i32.load offset=72
                                      local.get 6
                                      i32.add
                                      i32.load8_u
                                      i32.shl
                                      i32.const 7864320
                                      i32.and
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 18
                                        local.get 10
                                        i32.load offset=760
                                        i32.const 4
                                        i32.shl
                                        i32.add
                                        local.tee 1
                                        local.get 2
                                        i32.store8 offset=8
                                        local.get 1
                                        local.get 6
                                        i32.store
                                        local.get 1
                                        local.get 1
                                        i32.load16_u offset=4
                                        i32.store16 offset=6
                                        local.get 1
                                        local.get 2
                                        local.get 3
                                        local.get 20
                                        local.get 26
                                        i32.gt_u
                                        select
                                        i32.const 1
                                        i32.and
                                        local.tee 3
                                        i32.store8 offset=10
                                        local.get 1
                                        local.get 3
                                        i32.store offset=12
                                        local.get 1
                                        local.get 3
                                        i32.store8 offset=9
                                      end
                                      local.get 8
                                      i32.const -2147482624
                                      i32.or
                                    end
                                    local.set 8
                                    block  ;; label = @17
                                      local.get 2
                                      i32.const 2
                                      i32.add
                                      i32.const 126
                                      i32.and
                                      local.get 20
                                      i32.const 1
                                      i32.add
                                      i32.const 1
                                      i32.or
                                      local.get 17
                                      i32.const 20
                                      i32.eq
                                      select
                                      local.tee 1
                                      i32.const 125
                                      i32.gt_u
                                      br_if 0 (;@17;)
                                      local.get 13
                                      br_if 0 (;@17;)
                                      local.get 19
                                      br_if 0 (;@17;)
                                      local.get 12
                                      i32.const 1
                                      i32.add
                                      local.set 14
                                      local.get 0
                                      i32.load offset=240
                                      local.get 12
                                      i32.le_s
                                      if  ;; label = @18
                                        local.get 0
                                        local.get 14
                                        i32.store offset=240
                                      end
                                      i32.const 1
                                      local.get 17
                                      i32.shl
                                      local.get 8
                                      i32.or
                                      local.set 8
                                      local.get 10
                                      local.get 9
                                      i32.const 1
                                      i32.add
                                      local.tee 9
                                      i32.const 1
                                      i32.shl
                                      i32.add
                                      local.get 1
                                      i32.const 256
                                      i32.or
                                      i32.store16
                                      local.get 18
                                      local.get 10
                                      i32.load offset=760
                                      local.tee 12
                                      i32.const 4
                                      i32.shl
                                      i32.add
                                      local.tee 3
                                      i32.const 10
                                      i32.store8 offset=10
                                      local.get 3
                                      i32.load16_u offset=6
                                      local.set 6
                                      local.get 10
                                      local.get 12
                                      i32.const 1
                                      i32.add
                                      i32.store offset=760
                                      local.get 3
                                      local.get 1
                                      i32.const 1
                                      i32.and
                                      local.tee 12
                                      i32.store8 offset=26
                                      local.get 3
                                      local.get 1
                                      i32.store8 offset=24
                                      local.get 3
                                      local.get 6
                                      i32.store16 offset=20
                                      local.get 3
                                      local.get 6
                                      i32.store16 offset=22
                                      local.get 3
                                      local.get 12
                                      i32.store offset=28
                                      local.get 3
                                      local.get 12
                                      i32.store8 offset=25
                                      i32.const 0
                                      local.set 13
                                      local.get 3
                                      i32.const 0
                                      i32.store offset=16
                                      local.get 2
                                      local.set 3
                                      local.get 7
                                      local.set 6
                                      i32.const 0
                                      local.set 19
                                      local.get 14
                                      local.set 12
                                      br 6 (;@11;)
                                    end
                                    local.get 14
                                    i32.const 9
                                    i32.store8
                                    local.get 13
                                    i32.const 1
                                    i32.add
                                    local.set 13
                                    br 4 (;@12;)
                                  end
                                  local.get 2
                                  local.get 3
                                  i32.xor
                                  i32.const 127
                                  i32.and
                                  if  ;; label = @16
                                    i32.const 1
                                    local.get 10
                                    i32.load offset=268
                                    i32.load offset=72
                                    local.get 6
                                    i32.add
                                    i32.load8_u
                                    i32.shl
                                    i32.const 7864320
                                    i32.and
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 18
                                      local.get 10
                                      i32.load offset=760
                                      i32.const 4
                                      i32.shl
                                      i32.add
                                      local.tee 1
                                      local.get 2
                                      i32.store8 offset=8
                                      local.get 1
                                      local.get 6
                                      i32.store
                                      local.get 1
                                      local.get 1
                                      i32.load16_u offset=4
                                      i32.store16 offset=6
                                      local.get 1
                                      local.get 2
                                      local.get 3
                                      local.get 2
                                      i32.const 127
                                      i32.and
                                      local.get 3
                                      i32.const 127
                                      i32.and
                                      i32.gt_u
                                      select
                                      i32.const 1
                                      i32.and
                                      local.tee 2
                                      i32.store8 offset=10
                                      local.get 1
                                      local.get 2
                                      i32.store offset=12
                                      local.get 1
                                      local.get 2
                                      i32.store8 offset=9
                                    end
                                    local.get 8
                                    i32.const -2147483648
                                    i32.or
                                    local.set 8
                                  end
                                  block (result i32)  ;; label = @16
                                    local.get 13
                                    if  ;; label = @17
                                      local.get 14
                                      i32.const 9
                                      i32.store8
                                      local.get 13
                                      i32.const 1
                                      i32.sub
                                      br 1 (;@16;)
                                    end
                                    local.get 12
                                    if  ;; label = @17
                                      local.get 9
                                      local.set 1
                                      loop  ;; label = @18
                                        local.get 1
                                        i32.const 1
                                        i32.shl
                                        local.get 1
                                        i32.const 1
                                        i32.sub
                                        local.tee 9
                                        local.set 1
                                        local.get 10
                                        i32.add
                                        i32.load16_u
                                        i32.const 256
                                        i32.lt_u
                                        br_if 0 (;@18;)
                                      end
                                      local.get 10
                                      local.get 10
                                      i32.load offset=760
                                      i32.const 1
                                      i32.sub
                                      local.tee 1
                                      i32.store offset=760
                                      local.get 24
                                      local.get 1
                                      i32.const 4
                                      i32.shl
                                      i32.add
                                      i32.const 10
                                      i32.store8
                                      local.get 12
                                      i32.const 1
                                      i32.sub
                                      local.set 12
                                      local.get 8
                                      i32.const 4194304
                                      i32.or
                                      local.set 8
                                      local.get 7
                                      local.set 6
                                      i32.const 0
                                      local.set 19
                                      i32.const 0
                                      br 1 (;@16;)
                                    end
                                    local.get 14
                                    i32.const 9
                                    i32.store8
                                    i32.const 0
                                    local.set 12
                                    i32.const 0
                                  end
                                  local.set 13
                                  local.get 7
                                  local.get 15
                                  i32.add
                                  local.get 10
                                  local.get 9
                                  i32.const 1
                                  i32.shl
                                  i32.add
                                  i32.load16_u
                                  local.tee 1
                                  i32.const 127
                                  i32.and
                                  i32.store8
                                  local.get 8
                                  local.get 1
                                  i32.const 1
                                  i32.and
                                  i32.const 2
                                  i32.shl
                                  i32.const 702912
                                  i32.add
                                  i32.load
                                  i32.or
                                  i32.const 1024
                                  i32.or
                                  local.set 8
                                  local.get 1
                                  local.set 3
                                  br 4 (;@11;)
                                end
                                local.get 8
                                i32.const 128
                                i32.or
                                local.set 8
                                local.get 7
                                local.get 15
                                i32.add
                                block (result i32)  ;; label = @15
                                  block  ;; label = @16
                                    local.get 0
                                    i32.load8_u offset=94
                                    if  ;; label = @17
                                      local.get 7
                                      local.get 0
                                      i32.load offset=136
                                      local.tee 14
                                      i32.load
                                      i32.ge_s
                                      br_if 1 (;@16;)
                                    end
                                    local.get 0
                                    i32.load8_u offset=93
                                    br 1 (;@15;)
                                  end
                                  i32.const 0
                                  local.set 1
                                  block  ;; label = @16
                                    local.get 0
                                    i32.load offset=132
                                    local.tee 17
                                    i32.const 0
                                    i32.gt_s
                                    if  ;; label = @17
                                      loop  ;; label = @18
                                        local.get 7
                                        local.get 14
                                        local.get 1
                                        i32.const 3
                                        i32.shl
                                        i32.add
                                        i32.load
                                        i32.lt_s
                                        br_if 2 (;@16;)
                                        local.get 1
                                        i32.const 1
                                        i32.add
                                        local.tee 1
                                        local.get 17
                                        i32.ne
                                        br_if 0 (;@18;)
                                      end
                                    end
                                    local.get 17
                                    i32.const 1
                                    i32.sub
                                    local.set 1
                                  end
                                  local.get 14
                                  local.get 1
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  i32.load offset=4
                                end
                                i32.store8
                                local.get 16
                                local.get 7
                                i32.const 1
                                i32.add
                                local.tee 14
                                i32.le_s
                                if  ;; label = @15
                                  local.get 2
                                  local.set 1
                                  br 4 (;@11;)
                                end
                                block  ;; label = @15
                                  local.get 22
                                  local.get 7
                                  i32.const 1
                                  i32.shl
                                  i32.add
                                  i32.load16_u
                                  i32.const 13
                                  i32.ne
                                  br_if 0 (;@15;)
                                  local.get 22
                                  local.get 14
                                  i32.const 1
                                  i32.shl
                                  i32.add
                                  i32.load16_u
                                  i32.const 10
                                  i32.ne
                                  br_if 0 (;@15;)
                                  local.get 2
                                  local.set 1
                                  br 4 (;@11;)
                                end
                                block (result i32)  ;; label = @15
                                  block  ;; label = @16
                                    local.get 0
                                    i32.load8_u offset=94
                                    if  ;; label = @17
                                      local.get 14
                                      local.get 0
                                      i32.load offset=136
                                      local.tee 2
                                      i32.load
                                      i32.ge_s
                                      br_if 1 (;@16;)
                                    end
                                    local.get 0
                                    i32.load8_u offset=93
                                    br 1 (;@15;)
                                  end
                                  i32.const 0
                                  local.set 1
                                  block  ;; label = @16
                                    local.get 0
                                    i32.load offset=132
                                    local.tee 3
                                    i32.const 0
                                    i32.gt_s
                                    if  ;; label = @17
                                      loop  ;; label = @18
                                        local.get 14
                                        local.get 2
                                        local.get 1
                                        i32.const 3
                                        i32.shl
                                        i32.add
                                        i32.load
                                        i32.lt_s
                                        br_if 2 (;@16;)
                                        local.get 1
                                        i32.const 1
                                        i32.add
                                        local.tee 1
                                        local.get 3
                                        i32.ne
                                        br_if 0 (;@18;)
                                      end
                                    end
                                    local.get 3
                                    i32.const 1
                                    i32.sub
                                    local.set 1
                                  end
                                  local.get 2
                                  local.get 1
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  i32.load offset=4
                                end
                                local.set 1
                                i32.const 0
                                local.set 9
                                local.get 10
                                i32.const 0
                                i32.store16 offset=770
                                local.get 10
                                i64.const 0
                                i64.store offset=760 align=4
                                local.get 10
                                local.get 1
                                i32.store8 offset=772
                                local.get 10
                                local.get 1
                                i32.const 1
                                i32.and
                                local.tee 2
                                i32.store8 offset=774
                                local.get 10
                                local.get 1
                                i32.const 255
                                i32.and
                                i32.store16
                                local.get 10
                                local.get 2
                                i32.store offset=776
                                local.get 10
                                local.get 2
                                i32.store8 offset=773
                                local.get 1
                                local.set 3
                                i32.const 0
                                local.set 13
                                i32.const 0
                                local.set 19
                                i32.const 0
                                local.set 12
                                br 3 (;@11;)
                              end
                              local.get 7
                              local.get 15
                              i32.add
                              local.get 3
                              i32.store8
                              local.get 8
                              i32.const 262144
                              i32.or
                              local.set 8
                              br 2 (;@11;)
                            end
                            local.get 2
                            i32.const 127
                            i32.and
                            local.tee 17
                            local.get 3
                            i32.const 127
                            i32.and
                            local.tee 20
                            i32.ne
                            if  ;; label = @13
                              i32.const 1
                              local.get 10
                              i32.load offset=268
                              i32.load offset=72
                              local.get 6
                              i32.add
                              i32.load8_u
                              i32.shl
                              i32.const 7864320
                              i32.and
                              i32.eqz
                              if  ;; label = @14
                                local.get 18
                                local.get 10
                                i32.load offset=760
                                i32.const 4
                                i32.shl
                                i32.add
                                local.tee 1
                                local.get 2
                                i32.store8 offset=8
                                local.get 1
                                local.get 6
                                i32.store
                                local.get 1
                                local.get 1
                                i32.load16_u offset=4
                                i32.store16 offset=6
                                local.get 1
                                local.get 2
                                local.get 3
                                local.get 17
                                local.get 20
                                i32.gt_u
                                select
                                i32.const 1
                                i32.and
                                local.tee 3
                                i32.store8 offset=10
                                local.get 1
                                local.get 3
                                i32.store offset=12
                                local.get 1
                                local.get 3
                                i32.store8 offset=9
                              end
                              local.get 8
                              local.get 2
                              i32.const 1
                              i32.and
                              i32.const 2
                              i32.shl
                              i32.const 702928
                              i32.const 702920
                              local.get 2
                              i32.extend8_s
                              i32.const 0
                              i32.ge_s
                              select
                              i32.add
                              i32.load
                              i32.or
                              i32.const -2147483648
                              i32.or
                              local.set 8
                            end
                            local.get 7
                            local.get 15
                            i32.add
                            local.get 2
                            i32.store8
                            local.get 10
                            i32.const 268
                            i32.add
                            local.get 7
                            call $fn_4883
                            i32.eqz
                            if  ;; label = @13
                              i32.const -1
                              local.set 1
                              br 5 (;@8;)
                            end
                            i32.const 1
                            local.get 14
                            i32.load8_u
                            i32.shl
                            local.get 8
                            i32.or
                            local.set 8
                          end
                          local.get 2
                          local.tee 1
                          local.set 3
                        end
                        local.get 7
                        i32.const 1
                        i32.add
                        local.tee 7
                        local.get 16
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.get 8
                      i32.const 8380376
                      i32.and
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load8_u offset=93
                      i32.const 1
                      i32.and
                      i32.const 2
                      i32.shl
                      i32.const 702912
                      i32.add
                      i32.load
                      local.get 8
                      i32.or
                      local.set 8
                    end
                    local.get 0
                    local.get 8
                    local.get 8
                    i32.const 128
                    i32.and
                    i32.const 7
                    i32.shr_u
                    local.get 0
                    i32.load8_u offset=92
                    i32.const 0
                    i32.ne
                    i32.and
                    i32.or
                    local.tee 2
                    i32.store offset=120
                    local.get 8
                    i32.const 2154498
                    i32.and
                    i32.eqz
                    if  ;; label = @9
                      i32.const 0
                      local.set 1
                      local.get 8
                      i32.const 32
                      i32.and
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 8
                      i32.const 6103000
                      i32.and
                      i32.eqz
                      br_if 1 (;@8;)
                    end
                    i32.const 2
                    i32.const 1
                    local.get 2
                    i32.const 26220581
                    i32.and
                    select
                    local.set 1
                  end
                  local.get 10
                  i32.const 2800
                  i32.add
                  global.set 0
                  local.get 1
                  local.set 7
                  local.get 5
                  i32.load
                  i32.const 0
                  i32.le_s
                  br_if 2 (;@5;)
                  br 6 (;@1;)
                end
                local.get 5
                i32.const 7
                i32.store
                br 5 (;@1;)
              end
              local.get 0
              local.get 4
              i32.store offset=76
              block (result i32)  ;; label = @6
                i32.const 0
                local.set 12
                i32.const 0
                local.set 3
                i32.const 0
                local.set 1
                i32.const 0
                local.set 9
                local.get 0
                i32.const 0
                i32.store offset=240
                local.get 0
                i32.load offset=12
                local.tee 14
                i32.const 0
                i32.le_s
                if  ;; label = @7
                  local.get 0
                  i32.const 0
                  i32.store offset=120
                  i32.const 0
                  br 1 (;@6;)
                end
                local.get 0
                i32.load offset=76
                local.set 10
                local.get 0
                i32.load offset=72
                local.set 19
                local.get 0
                i32.load8_u offset=93
                local.set 7
                local.get 0
                i32.load offset=136
                i32.load
                local.set 6
                loop  ;; label = @7
                  local.get 3
                  local.get 10
                  i32.add
                  local.tee 15
                  i32.load8_s
                  local.set 8
                  block  ;; label = @8
                    local.get 3
                    local.get 19
                    i32.add
                    i32.load8_u
                    local.tee 13
                    i32.const 254
                    i32.and
                    i32.const 20
                    i32.eq
                    if  ;; label = @9
                      local.get 1
                      i32.const 1
                      i32.add
                      local.set 2
                      local.get 0
                      i32.load offset=240
                      local.get 1
                      i32.gt_s
                      if  ;; label = @10
                        local.get 2
                        local.set 1
                        br 2 (;@8;)
                      end
                      local.get 0
                      local.get 2
                      i32.store offset=240
                      local.get 2
                      local.set 1
                      br 1 (;@8;)
                    end
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 13
                        i32.const 7
                        i32.sub
                        br_table 1 (;@9;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 0 (;@10;) 2 (;@8;)
                      end
                      local.get 1
                      i32.const 1
                      i32.sub
                      local.set 1
                      br 1 (;@8;)
                    end
                    i32.const 0
                    local.set 1
                  end
                  block  ;; label = @8
                    local.get 0
                    i32.load8_u offset=94
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 3
                    local.get 6
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 3
                    local.set 6
                    local.get 9
                    i32.const 1
                    i32.add
                    local.tee 2
                    local.get 0
                    i32.load offset=132
                    i32.ge_s
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load offset=136
                    local.get 2
                    i32.const 3
                    i32.shl
                    i32.add
                    local.tee 7
                    i32.load
                    local.set 6
                    local.get 7
                    i32.load offset=4
                    local.set 7
                    local.get 2
                    local.set 9
                  end
                  block (result i32)  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 8
                          i32.const 127
                          i32.and
                          local.tee 2
                          local.get 7
                          i32.ge_s
                          local.get 2
                          i32.const 126
                          i32.lt_u
                          i32.and
                          br_if 0 (;@11;)
                          local.get 2
                          br_if 1 (;@10;)
                          i32.const 0
                          local.set 2
                          local.get 13
                          i32.const 7
                          i32.eq
                          br_if 0 (;@11;)
                          local.get 15
                          local.get 7
                          local.get 8
                          i32.or
                          i32.store8
                          local.get 7
                          local.set 2
                        end
                        local.get 2
                        i32.const 1
                        i32.and
                        local.set 2
                        local.get 8
                        i32.const 0
                        i32.ge_s
                        br_if 1 (;@9;)
                        local.get 2
                        i32.const 2
                        i32.shl
                        i32.const 702920
                        i32.add
                        i32.load
                        br 2 (;@8;)
                      end
                      local.get 5
                      i32.const 1
                      i32.store
                      i32.const 0
                      br 3 (;@6;)
                    end
                    local.get 2
                    i32.const 2
                    i32.shl
                    i32.const 702928
                    i32.add
                    i32.load
                    i32.const 1
                    local.get 13
                    i32.shl
                    i32.or
                  end
                  local.get 12
                  i32.or
                  local.set 12
                  local.get 3
                  i32.const 1
                  i32.add
                  local.tee 3
                  local.get 14
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 12
                i32.const 8380376
                i32.and
                if  ;; label = @7
                  local.get 0
                  i32.load8_u offset=93
                  i32.const 1
                  i32.and
                  i32.const 2
                  i32.shl
                  i32.const 702912
                  i32.add
                  i32.load
                  local.get 12
                  i32.or
                  local.set 12
                end
                local.get 0
                local.get 12
                i32.store offset=120
                block  ;; label = @7
                  local.get 12
                  i32.const 2154498
                  i32.and
                  i32.eqz
                  if  ;; label = @8
                    i32.const 0
                    local.set 3
                    local.get 12
                    i32.const 32
                    i32.and
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 12
                    i32.const 6103000
                    i32.and
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                  i32.const 2
                  i32.const 1
                  local.get 12
                  i32.const 26220581
                  i32.and
                  select
                  local.set 3
                end
                local.get 3
              end
              local.set 7
              local.get 5
              i32.load
              i32.const 0
              i32.gt_s
              br_if 4 (;@1;)
            end
            local.get 0
            i32.load offset=240
            local.tee 2
            i32.const 5
            i32.le_s
            if (result i32)  ;; label = @5
              local.get 0
              i32.const 248
              i32.add
            else
              local.get 0
              i32.const -64
              i32.sub
              local.set 1
              local.get 2
              i32.const 4
              i32.shl
              local.tee 2
              local.get 0
              i32.load offset=40
              i32.gt_s
              if  ;; label = @6
                local.get 1
                local.get 0
                i32.const 40
                i32.add
                i32.const 1
                local.get 2
                call $fn_1967
                i32.eqz
                br_if 3 (;@3;)
              end
              local.get 1
              i32.load
            end
            local.set 1
            local.get 0
            i32.const -1
            i32.store offset=240
            local.get 0
            local.get 1
            i32.store offset=244
            local.get 0
            local.get 7
            i32.store offset=116
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 7
                    br_table 0 (;@8;) 1 (;@7;) 2 (;@6;)
                  end
                  local.get 0
                  i32.const 0
                  i32.store offset=128
                  br 2 (;@5;)
                end
                local.get 0
                i32.const 0
                i32.store offset=128
                br 1 (;@5;)
              end
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 0
                              i32.load offset=84
                              br_table 6 (;@7;) 0 (;@13;) 1 (;@12;) 5 (;@8;) 2 (;@11;) 3 (;@10;) 4 (;@9;) 5 (;@8;)
                            end
                            local.get 0
                            i32.const 1824292
                            i32.store offset=112
                            br 6 (;@6;)
                          end
                          local.get 0
                          i32.const 1824308
                          i32.store offset=112
                          br 5 (;@6;)
                        end
                        local.get 0
                        i32.const 1824324
                        i32.store offset=112
                        br 4 (;@6;)
                      end
                      local.get 0
                      i32.load8_u offset=88
                      i32.const 1
                      i32.and
                      if  ;; label = @10
                        local.get 0
                        i32.const 1824340
                        i32.store offset=112
                        br 4 (;@6;)
                      end
                      local.get 0
                      i32.const 1824356
                      i32.store offset=112
                      br 3 (;@6;)
                    end
                    local.get 0
                    i32.load8_u offset=88
                    i32.const 1
                    i32.and
                    if  ;; label = @9
                      local.get 0
                      i32.const 1824372
                      i32.store offset=112
                      br 3 (;@6;)
                    end
                    local.get 0
                    i32.const 1824388
                    i32.store offset=112
                    br 2 (;@6;)
                  end
                  call $fn_225
                  unreachable
                end
                local.get 0
                i32.const 1824276
                i32.store offset=112
              end
              block  ;; label = @6
                block  ;; label = @7
                  local.get 4
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load offset=132
                  local.tee 1
                  i32.const 1
                  i32.gt_s
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load offset=120
                  i32.const 0
                  i32.lt_s
                  br_if 0 (;@7;)
                  block (result i32)  ;; label = @8
                    local.get 0
                    i32.load8_u offset=94
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load8_u offset=93
                      local.tee 1
                      i32.const 1
                      i32.and
                      local.set 2
                      local.get 1
                      br 1 (;@8;)
                    end
                    block (result i32)  ;; label = @9
                      local.get 0
                      i32.load offset=136
                      local.tee 2
                      i32.load
                      i32.const 0
                      i32.le_s
                      if  ;; label = @10
                        local.get 1
                        i32.const 3
                        i32.shl
                        local.get 2
                        i32.add
                        i32.const 4
                        i32.sub
                        i32.load
                        br 1 (;@9;)
                      end
                      local.get 0
                      i32.load8_u offset=93
                    end
                    i32.const 1
                    i32.and
                    local.set 2
                    local.get 0
                    i32.load offset=136
                    local.tee 3
                    i32.load
                    local.get 11
                    i32.ge_s
                    if  ;; label = @9
                      local.get 0
                      i32.load8_u offset=93
                      br 1 (;@8;)
                    end
                    local.get 1
                    i32.const 3
                    i32.shl
                    local.get 3
                    i32.add
                    i32.const 4
                    i32.sub
                    i32.load
                  end
                  local.set 1
                  local.get 0
                  i32.const 0
                  local.get 11
                  local.get 2
                  local.get 1
                  i32.const 1
                  i32.and
                  call $fn_4884
                  br 1 (;@6;)
                end
                local.get 0
                i32.load offset=76
                local.set 12
                block (result i32)  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    i32.load8_u offset=94
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=136
                      local.tee 1
                      i32.load
                      i32.const 0
                      i32.le_s
                      br_if 1 (;@8;)
                    end
                    local.get 0
                    i32.load8_u offset=93
                    br 1 (;@7;)
                  end
                  block  ;; label = @8
                    local.get 0
                    i32.load offset=132
                    local.tee 2
                    i32.const 0
                    i32.gt_s
                    if  ;; label = @9
                      i32.const 0
                      local.set 7
                      loop  ;; label = @10
                        local.get 1
                        local.get 7
                        i32.const 3
                        i32.shl
                        i32.add
                        i32.load
                        i32.const 0
                        i32.gt_s
                        br_if 2 (;@8;)
                        local.get 7
                        i32.const 1
                        i32.add
                        local.tee 7
                        local.get 2
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 2
                    i32.const 1
                    i32.sub
                    local.set 7
                  end
                  local.get 1
                  local.get 7
                  i32.const 3
                  i32.shl
                  i32.add
                  i32.load offset=4
                end
                i32.const 255
                i32.and
                local.tee 1
                local.get 12
                i32.load8_u
                local.tee 8
                local.get 1
                local.get 8
                i32.gt_u
                select
                i32.const 1
                i32.and
                local.set 1
                local.get 11
                i32.const 1
                i32.sub
                local.set 9
                local.get 21
                i32.const 1
                i32.sub
                local.set 13
                i32.const 0
                local.set 2
                loop  ;; label = @7
                  local.get 8
                  local.set 4
                  block (result i32)  ;; label = @8
                    local.get 1
                    local.get 2
                    local.tee 7
                    i32.const 0
                    i32.le_s
                    br_if 0 (;@8;)
                    drop
                    local.get 1
                    local.get 2
                    local.get 13
                    i32.add
                    i32.load8_u
                    i32.const 7
                    i32.ne
                    br_if 0 (;@8;)
                    drop
                    block (result i32)  ;; label = @9
                      block  ;; label = @10
                        local.get 0
                        i32.load8_u offset=94
                        if  ;; label = @11
                          local.get 2
                          local.get 0
                          i32.load offset=136
                          local.tee 1
                          i32.load
                          i32.ge_s
                          br_if 1 (;@10;)
                        end
                        local.get 0
                        i32.load8_u offset=93
                        br 1 (;@9;)
                      end
                      i32.const 0
                      local.set 2
                      block  ;; label = @10
                        local.get 0
                        i32.load offset=132
                        local.tee 3
                        i32.const 0
                        i32.gt_s
                        if  ;; label = @11
                          loop  ;; label = @12
                            local.get 7
                            local.get 1
                            local.get 2
                            i32.const 3
                            i32.shl
                            i32.add
                            i32.load
                            i32.lt_s
                            br_if 2 (;@10;)
                            local.get 2
                            i32.const 1
                            i32.add
                            local.tee 2
                            local.get 3
                            i32.ne
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 3
                        i32.const 1
                        i32.sub
                        local.set 2
                      end
                      local.get 1
                      local.get 2
                      i32.const 3
                      i32.shl
                      i32.add
                      i32.load offset=4
                    end
                    i32.const 1
                    i32.and
                  end
                  local.set 14
                  block  ;; label = @8
                    local.get 11
                    local.get 7
                    local.tee 3
                    i32.const 1
                    i32.add
                    local.tee 2
                    i32.gt_s
                    if  ;; label = @9
                      loop  ;; label = @10
                        block  ;; label = @11
                          local.get 2
                          local.get 12
                          i32.add
                          i32.load8_u
                          local.tee 8
                          local.get 4
                          i32.const 255
                          i32.and
                          i32.eq
                          br_if 0 (;@11;)
                          i32.const 1
                          local.set 10
                          i32.const 1
                          local.get 2
                          local.get 21
                          i32.add
                          i32.load8_u
                          i32.shl
                          i32.const 382976
                          i32.and
                          br_if 0 (;@11;)
                          br 3 (;@8;)
                        end
                        local.get 2
                        local.tee 3
                        i32.const 1
                        i32.add
                        local.tee 2
                        local.get 11
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.get 9
                      local.set 3
                      local.get 11
                      local.set 2
                    end
                    block (result i32)  ;; label = @9
                      block  ;; label = @10
                        local.get 0
                        i32.load8_u offset=94
                        if  ;; label = @11
                          local.get 11
                          local.get 0
                          i32.load offset=136
                          local.tee 1
                          i32.load
                          i32.gt_s
                          br_if 1 (;@10;)
                        end
                        local.get 0
                        i32.load8_u offset=93
                        br 1 (;@9;)
                      end
                      i32.const 0
                      local.set 8
                      block  ;; label = @10
                        local.get 0
                        i32.load offset=132
                        local.tee 6
                        i32.const 0
                        i32.gt_s
                        if  ;; label = @11
                          loop  ;; label = @12
                            local.get 11
                            local.get 1
                            local.get 8
                            i32.const 3
                            i32.shl
                            i32.add
                            i32.load
                            i32.le_s
                            br_if 2 (;@10;)
                            local.get 8
                            i32.const 1
                            i32.add
                            local.tee 8
                            local.get 6
                            i32.ne
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 6
                        i32.const 1
                        i32.sub
                        local.set 8
                      end
                      local.get 1
                      local.get 8
                      i32.const 3
                      i32.shl
                      i32.add
                      i32.load offset=4
                    end
                    local.set 8
                    i32.const 0
                    local.set 10
                  end
                  local.get 8
                  local.get 4
                  local.get 4
                  i32.const 127
                  i32.and
                  local.get 8
                  i32.const 127
                  i32.and
                  i32.lt_u
                  select
                  i32.const 1
                  i32.and
                  local.set 1
                  block  ;; label = @8
                    local.get 4
                    i32.extend8_s
                    i32.const 0
                    i32.lt_s
                    if  ;; label = @9
                      local.get 3
                      local.get 7
                      local.get 3
                      local.get 7
                      i32.gt_s
                      select
                      local.tee 14
                      local.get 7
                      i32.sub
                      i32.const 1
                      i32.add
                      local.tee 3
                      i32.const 16
                      i32.ge_u
                      if  ;; label = @10
                        local.get 7
                        local.get 12
                        i32.add
                        local.set 19
                        local.get 7
                        local.get 3
                        i32.const -16
                        i32.and
                        local.tee 4
                        i32.add
                        local.set 7
                        i32.const 0
                        local.set 6
                        loop  ;; label = @11
                          local.get 6
                          local.get 19
                          i32.add
                          local.tee 15
                          local.get 15
                          v128.load align=1
                          v128.const i32x4 0x7f7f7f7f 0x7f7f7f7f 0x7f7f7f7f 0x7f7f7f7f
                          v128.and
                          v128.store align=1
                          local.get 6
                          i32.const 16
                          i32.add
                          local.tee 6
                          local.get 4
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        local.get 3
                        local.get 4
                        i32.eq
                        br_if 2 (;@8;)
                      end
                      loop  ;; label = @10
                        local.get 7
                        local.get 12
                        i32.add
                        local.tee 3
                        local.get 3
                        i32.load8_u
                        i32.const 127
                        i32.and
                        i32.store8
                        local.get 7
                        local.get 14
                        i32.ne
                        local.get 7
                        i32.const 1
                        i32.add
                        local.set 7
                        br_if 0 (;@10;)
                      end
                      br 1 (;@8;)
                    end
                    local.get 0
                    local.get 7
                    local.get 2
                    local.get 14
                    i32.const 255
                    i32.and
                    local.get 1
                    call $fn_4884
                  end
                  local.get 10
                  br_if 0 (;@7;)
                end
              end
              local.get 0
              i32.load offset=340
              local.tee 1
              i32.const 0
              i32.gt_s
              if  ;; label = @6
                local.get 5
                local.get 1
                i32.store
                br 5 (;@1;)
              end
              block  ;; label = @6
                local.get 0
                i32.load offset=120
                i32.const 8248192
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=128
                local.tee 1
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=76
                local.set 4
                local.get 0
                i32.load offset=72
                local.set 5
                local.get 0
                i32.load8_u offset=92
                local.set 6
                loop  ;; label = @7
                  i32.const 1
                  local.get 5
                  local.get 1
                  i32.const 1
                  i32.sub
                  local.tee 2
                  i32.add
                  i32.load8_u
                  i32.shl
                  local.tee 3
                  i32.const 8248192
                  i32.and
                  if  ;; label = @8
                    local.get 2
                    local.get 4
                    i32.add
                    block (result i32)  ;; label = @9
                      local.get 6
                      if  ;; label = @10
                        i32.const 0
                        local.get 3
                        i32.const 128
                        i32.and
                        br_if 1 (;@9;)
                        drop
                      end
                      block  ;; label = @10
                        local.get 0
                        i32.load8_u offset=94
                        if  ;; label = @11
                          local.get 1
                          local.get 0
                          i32.load offset=136
                          local.tee 7
                          i32.load
                          i32.gt_s
                          br_if 1 (;@10;)
                        end
                        local.get 0
                        i32.load8_u offset=93
                        br 1 (;@9;)
                      end
                      i32.const 0
                      local.set 3
                      block  ;; label = @10
                        local.get 0
                        i32.load offset=132
                        local.tee 9
                        i32.const 0
                        i32.gt_s
                        if  ;; label = @11
                          loop  ;; label = @12
                            local.get 1
                            local.get 7
                            local.get 3
                            i32.const 3
                            i32.shl
                            i32.add
                            i32.load
                            i32.le_s
                            br_if 2 (;@10;)
                            local.get 3
                            i32.const 1
                            i32.add
                            local.tee 3
                            local.get 9
                            i32.ne
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 9
                        i32.const 1
                        i32.sub
                        local.set 3
                      end
                      local.get 7
                      local.get 3
                      i32.const 3
                      i32.shl
                      i32.add
                      i32.load offset=4
                    end
                    i32.store8
                    local.get 1
                    i32.const 1
                    i32.gt_s
                    local.get 2
                    local.set 1
                    br_if 1 (;@7;)
                    br 2 (;@6;)
                  end
                  local.get 1
                  i32.const 2
                  i32.lt_s
                  br_if 1 (;@6;)
                  loop  ;; label = @8
                    block  ;; label = @9
                      i32.const 1
                      local.get 5
                      local.get 2
                      i32.const 1
                      i32.sub
                      local.tee 1
                      i32.add
                      i32.load8_u
                      i32.shl
                      local.tee 3
                      i32.const 382976
                      i32.and
                      if  ;; label = @10
                        local.get 1
                        local.get 4
                        i32.add
                        local.get 2
                        local.get 4
                        i32.add
                        i32.load8_u
                        i32.store8
                        br 1 (;@9;)
                      end
                      local.get 1
                      local.get 4
                      i32.add
                      block (result i32)  ;; label = @10
                        block  ;; label = @11
                          local.get 6
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 3
                          i32.const 128
                          i32.and
                          i32.eqz
                          br_if 0 (;@11;)
                          i32.const 0
                          br 1 (;@10;)
                        end
                        local.get 3
                        i32.const 384
                        i32.and
                        i32.eqz
                        br_if 1 (;@9;)
                        block  ;; label = @11
                          local.get 0
                          i32.load8_u offset=94
                          if  ;; label = @12
                            local.get 2
                            local.get 0
                            i32.load offset=136
                            local.tee 7
                            i32.load
                            i32.gt_s
                            br_if 1 (;@11;)
                          end
                          local.get 0
                          i32.load8_u offset=93
                          br 1 (;@10;)
                        end
                        i32.const 0
                        local.set 3
                        block  ;; label = @11
                          local.get 0
                          i32.load offset=132
                          local.tee 9
                          i32.const 0
                          i32.gt_s
                          if  ;; label = @12
                            loop  ;; label = @13
                              local.get 2
                              local.get 7
                              local.get 3
                              i32.const 3
                              i32.shl
                              i32.add
                              i32.load
                              i32.le_s
                              br_if 2 (;@11;)
                              local.get 3
                              i32.const 1
                              i32.add
                              local.tee 3
                              local.get 9
                              i32.ne
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 9
                          i32.const 1
                          i32.sub
                          local.set 3
                        end
                        local.get 7
                        local.get 3
                        i32.const 3
                        i32.shl
                        i32.add
                        i32.load offset=4
                      end
                      i32.store8
                      local.get 2
                      i32.const 1
                      i32.gt_s
                      br_if 2 (;@7;)
                      br 3 (;@6;)
                    end
                    local.get 2
                    i32.const 1
                    i32.gt_u
                    local.get 1
                    local.set 2
                    br_if 0 (;@8;)
                  end
                end
              end
            end
            local.get 0
            i32.load offset=88
            local.set 7
            block  ;; label = @5
              local.get 0
              i32.load8_u offset=94
              i32.eqz
              br_if 0 (;@5;)
              local.get 7
              i32.const 1
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=84
              i32.const 5
              i32.sub
              i32.const 1
              i32.gt_u
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=132
              local.tee 1
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              i32.const 0
              local.set 6
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.load offset=136
                  local.get 6
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 2
                  i32.load8_u offset=4
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  i32.load
                  local.tee 3
                  i32.const 1
                  i32.sub
                  local.tee 12
                  local.set 7
                  local.get 3
                  local.get 6
                  if (result i32)  ;; label = @8
                    local.get 2
                    i32.const 8
                    i32.sub
                    i32.load
                  else
                    i32.const 0
                  end
                  local.tee 2
                  i32.le_s
                  br_if 0 (;@7;)
                  loop  ;; label = @8
                    local.get 7
                    local.get 21
                    i32.add
                    i32.load8_u
                    local.tee 3
                    i32.eqz
                    if  ;; label = @9
                      local.get 12
                      local.tee 2
                      local.get 7
                      i32.gt_s
                      if  ;; label = @10
                        loop  ;; label = @11
                          local.get 12
                          local.tee 2
                          i32.const 1
                          i32.sub
                          local.set 12
                          local.get 2
                          local.get 21
                          i32.add
                          i32.load8_u
                          i32.const 7
                          i32.eq
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 0
                      local.get 2
                      i32.const 4
                      call $fn_2402
                      local.get 0
                      i32.load offset=132
                      local.set 1
                      br 2 (;@7;)
                    end
                    i32.const 1
                    local.get 3
                    i32.shl
                    i32.const 8194
                    i32.and
                    br_if 1 (;@7;)
                    local.get 2
                    local.get 7
                    i32.lt_s
                    local.get 7
                    i32.const 1
                    i32.sub
                    local.set 7
                    br_if 0 (;@8;)
                  end
                end
                local.get 6
                i32.const 1
                i32.add
                local.tee 6
                local.get 1
                i32.lt_s
                br_if 0 (;@6;)
              end
              local.get 0
              i32.load offset=88
              local.set 7
            end
            block (result i32)  ;; label = @5
              local.get 7
              i32.const 2
              i32.and
              if  ;; label = @6
                local.get 0
                i32.load offset=16
                local.get 0
                i32.load offset=348
                i32.sub
                br 1 (;@5;)
              end
              local.get 0
              i32.load offset=16
              local.get 0
              i32.load offset=332
              i32.add
            end
            local.set 1
            local.get 0
            i32.const 0
            i32.store offset=108
            local.get 0
            i32.const 0
            i32.store offset=100
            local.get 0
            local.get 1
            i32.store offset=16
          end
          local.get 0
          local.get 0
          i32.store
          br 2 (;@1;)
        end
        local.get 5
        i32.const 7
        i32.store
        br 1 (;@1;)
      end
      local.get 5
      i32.const 7
      i32.store
    end
    local.get 25
    i32.const 1024
    i32.add
    global.set 0)
  ;; Function 2404
  (func $fn_2404 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 v128 v128)
    local.get 1
    local.set 6
    local.get 3
    local.set 7
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 4
                    i32.const 1
                    i32.shr_u
                    i32.const 5
                    i32.and
                    i32.const 1
                    i32.sub
                    br_table 1 (;@7;) 3 (;@5;) 3 (;@5;) 2 (;@6;) 4 (;@4;) 0 (;@8;)
                  end
                  local.get 1
                  local.get 3
                  i32.le_s
                  if  ;; label = @8
                    local.get 1
                    i32.const 8
                    i32.lt_s
                    br_if 6 (;@2;)
                    local.get 2
                    local.get 0
                    i32.sub
                    i32.const 16
                    i32.lt_u
                    br_if 6 (;@2;)
                    local.get 1
                    i32.const 1
                    local.get 1
                    local.get 1
                    i32.const 1
                    i32.le_s
                    select
                    local.tee 5
                    i32.const 2147483640
                    i32.and
                    local.tee 3
                    i32.sub
                    local.set 8
                    local.get 0
                    local.get 3
                    i32.const 1
                    i32.shl
                    local.tee 4
                    i32.add
                    local.set 6
                    local.get 2
                    local.get 4
                    i32.add
                    local.set 4
                    i32.const 0
                    local.set 7
                    loop  ;; label = @9
                      local.get 2
                      local.get 7
                      i32.const 1
                      i32.shl
                      local.tee 9
                      i32.add
                      local.get 0
                      local.get 9
                      i32.add
                      v128.load align=2
                      v128.store align=2
                      local.get 7
                      i32.const 8
                      i32.add
                      local.tee 7
                      local.get 3
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 3
                    local.get 5
                    i32.ne
                    br_if 7 (;@1;)
                    local.get 1
                    return
                  end
                  local.get 5
                  i32.const 15
                  i32.store
                  local.get 1
                  return
                end
                local.get 1
                local.get 3
                i32.gt_s
                br_if 3 (;@3;)
                i32.const 0
                local.set 4
                loop  ;; label = @7
                  local.get 4
                  i32.const 1
                  i32.add
                  local.set 3
                  block (result i32)  ;; label = @8
                    local.get 3
                    local.get 0
                    local.get 4
                    i32.const 1
                    i32.shl
                    i32.add
                    i32.load16_u
                    local.tee 7
                    i32.const 64512
                    i32.and
                    i32.const 55296
                    i32.ne
                    br_if 0 (;@8;)
                    drop
                    local.get 3
                    local.get 1
                    local.get 3
                    i32.eq
                    br_if 0 (;@8;)
                    drop
                    local.get 3
                    local.get 0
                    local.get 3
                    i32.const 1
                    i32.shl
                    i32.add
                    i32.load16_u
                    local.tee 5
                    i32.const 64512
                    i32.and
                    i32.const 56320
                    i32.ne
                    br_if 0 (;@8;)
                    drop
                    local.get 7
                    i32.const 10
                    i32.shl
                    local.get 5
                    i32.add
                    i32.const 56613888
                    i32.sub
                    local.set 7
                    local.get 4
                    i32.const 2
                    i32.add
                  end
                  local.set 4
                  block (result i32)  ;; label = @8
                    local.get 7
                    call $fn_3192
                    local.tee 3
                    i32.const 65535
                    i32.le_u
                    if  ;; label = @9
                      local.get 2
                      local.get 8
                      i32.const 1
                      i32.shl
                      i32.add
                      local.get 3
                      i32.store16
                      local.get 8
                      i32.const 1
                      i32.add
                      br 1 (;@8;)
                    end
                    local.get 2
                    local.get 8
                    i32.const 1
                    i32.shl
                    i32.add
                    local.tee 5
                    local.get 3
                    i32.const 10
                    i32.shr_u
                    i32.const 10304
                    i32.sub
                    i32.store16
                    local.get 5
                    local.get 3
                    i32.const 1023
                    i32.and
                    i32.const 56320
                    i32.or
                    i32.store16 offset=2
                    local.get 8
                    i32.const 2
                    i32.add
                  end
                  local.set 8
                  local.get 1
                  local.get 4
                  i32.gt_s
                  br_if 0 (;@7;)
                end
                local.get 1
                return
              end
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 6
                  local.set 4
                  local.get 0
                  local.tee 6
                  i32.const 2
                  i32.add
                  local.set 0
                  block  ;; label = @8
                    local.get 6
                    i32.load16_u
                    local.tee 9
                    i32.const 65532
                    i32.and
                    i32.const 8204
                    i32.eq
                    br_if 0 (;@8;)
                    block  ;; label = @9
                      local.get 9
                      i32.const 8234
                      i32.sub
                      br_table 1 (;@8;) 1 (;@8;) 1 (;@8;) 1 (;@8;) 1 (;@8;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 1 (;@8;) 1 (;@8;) 1 (;@8;) 1 (;@8;) 0 (;@9;)
                    end
                    local.get 7
                    i32.const 1
                    i32.sub
                    local.set 6
                    local.get 7
                    i32.const 0
                    i32.le_s
                    if  ;; label = @9
                      local.get 5
                      i32.const 15
                      i32.store
                      local.get 4
                      i32.const 2
                      i32.lt_s
                      if  ;; label = @10
                        local.get 3
                        local.get 6
                        i32.sub
                        return
                      end
                      block  ;; label = @10
                        local.get 1
                        local.get 8
                        i32.const -1
                        i32.xor
                        i32.add
                        local.tee 5
                        i32.const 4
                        i32.lt_u
                        if  ;; label = @11
                          local.get 6
                          local.set 7
                          local.get 0
                          local.set 1
                          br 1 (;@10;)
                        end
                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                        local.get 6
                        i32x4.replace_lane 0
                        local.set 10
                        local.get 4
                        local.get 5
                        i32.const -4
                        i32.and
                        local.tee 2
                        i32.sub
                        local.set 4
                        local.get 0
                        local.get 2
                        i32.const 1
                        i32.shl
                        i32.add
                        local.set 1
                        i32.const 0
                        local.set 8
                        loop  ;; label = @11
                          local.get 10
                          local.get 0
                          local.get 8
                          i32.const 1
                          i32.shl
                          i32.add
                          v128.load64_zero align=2
                          local.tee 11
                          v128.const i32x4 0xdfd1dfd1 0xdfd1dfd1 0xdfd1dfd1 0xdfd1dfd1
                          i16x8.add
                          v128.const i32x4 0xfffbfffb 0xfffbfffb 0xfffbfffb 0xfffbfffb
                          i16x8.lt_u
                          local.get 11
                          v128.const i32x4 0xdf96df96 0xdf96df96 0xdf96df96 0xdf96df96
                          i16x8.add
                          v128.const i32x4 0xfffcfffc 0xfffcfffc 0xfffcfffc 0xfffcfffc
                          i16x8.lt_u
                          v128.and
                          local.get 11
                          v128.const i32x4 0xfffcfffc 0xfffcfffc 0xfffcfffc 0xfffcfffc
                          v128.and
                          v128.const i32x4 0x200c200c 0x200c200c 0x200c200c 0x200c200c
                          i16x8.ne
                          v128.and
                          i32x4.extend_low_i16x8_s
                          i32x4.add
                          local.set 10
                          local.get 8
                          i32.const 4
                          i32.add
                          local.tee 8
                          local.get 2
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        local.get 10
                        local.get 10
                        local.get 11
                        i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                        i32x4.add
                        local.tee 10
                        local.get 10
                        local.get 10
                        i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                        i32x4.add
                        i32x4.extract_lane 0
                        local.set 7
                        local.get 2
                        local.get 5
                        i32.eq
                        br_if 3 (;@7;)
                      end
                      loop  ;; label = @10
                        local.get 7
                        local.get 1
                        i32.load16_u
                        local.tee 0
                        i32.const 8239
                        i32.sub
                        i32.const 65535
                        i32.and
                        i32.const 65531
                        i32.lt_u
                        local.get 0
                        i32.const 8298
                        i32.sub
                        i32.const 65535
                        i32.and
                        i32.const 65532
                        i32.lt_u
                        i32.and
                        local.get 0
                        i32.const 65532
                        i32.and
                        i32.const 8204
                        i32.ne
                        i32.and
                        i32.sub
                        local.set 7
                        local.get 1
                        i32.const 2
                        i32.add
                        local.set 1
                        local.get 4
                        i32.const 2
                        i32.gt_u
                        local.get 4
                        i32.const 1
                        i32.sub
                        local.set 4
                        br_if 0 (;@10;)
                      end
                      br 2 (;@7;)
                    end
                    local.get 2
                    local.get 9
                    i32.store16
                    local.get 2
                    i32.const 2
                    i32.add
                    local.set 2
                    local.get 6
                    local.set 7
                  end
                  local.get 8
                  i32.const 1
                  i32.add
                  local.set 8
                  local.get 4
                  i32.const 1
                  i32.sub
                  local.set 6
                  local.get 4
                  i32.const 1
                  i32.gt_s
                  br_if 1 (;@6;)
                end
              end
              local.get 3
              local.get 7
              i32.sub
              return
            end
            unreachable
          end
          loop  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load16_u
              local.tee 4
              i32.const 64512
              i32.and
              i32.const 55296
              i32.ne
              if  ;; label = @6
                i32.const 1
                local.set 6
                br 1 (;@5;)
              end
              i32.const 1
              local.set 6
              local.get 1
              i32.const 1
              i32.eq
              if  ;; label = @6
                br 1 (;@5;)
              end
              local.get 0
              i32.load16_u offset=2
              local.tee 9
              i32.const 64512
              i32.and
              i32.const 56320
              i32.ne
              br_if 0 (;@5;)
              local.get 4
              i32.const 10
              i32.shl
              local.get 9
              i32.add
              i32.const 56613888
              i32.sub
              local.set 4
              i32.const 2
              local.set 6
            end
            local.get 1
            local.get 6
            i32.sub
            local.set 1
            local.get 0
            local.get 6
            i32.const 1
            i32.shl
            i32.add
            local.set 0
            block  ;; label = @5
              local.get 4
              i32.const -4
              i32.and
              i32.const 8204
              i32.eq
              br_if 0 (;@5;)
              local.get 4
              i32.const 8234
              i32.sub
              i32.const 5
              i32.lt_u
              br_if 0 (;@5;)
              local.get 4
              i32.const 8294
              i32.sub
              i32.const 4
              i32.lt_u
              br_if 0 (;@5;)
              local.get 7
              local.get 6
              i32.sub
              local.tee 7
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 5
                i32.const 15
                i32.store
                block  ;; label = @7
                  local.get 1
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    local.get 1
                    i32.const 4
                    i32.lt_u
                    if  ;; label = @9
                      local.get 0
                      local.set 6
                      local.get 1
                      local.set 2
                      br 1 (;@8;)
                    end
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    local.get 7
                    i32x4.replace_lane 0
                    local.set 10
                    local.get 1
                    i32.const 3
                    i32.and
                    local.set 2
                    local.get 0
                    local.get 1
                    i32.const 2147483644
                    i32.and
                    local.tee 5
                    i32.const 1
                    i32.shl
                    i32.add
                    local.set 6
                    i32.const 0
                    local.set 4
                    loop  ;; label = @9
                      local.get 10
                      local.get 0
                      local.get 4
                      i32.const 1
                      i32.shl
                      i32.add
                      v128.load64_zero align=2
                      local.tee 11
                      v128.const i32x4 0xdfd1dfd1 0xdfd1dfd1 0xdfd1dfd1 0xdfd1dfd1
                      i16x8.add
                      v128.const i32x4 0xfffbfffb 0xfffbfffb 0xfffbfffb 0xfffbfffb
                      i16x8.lt_u
                      local.get 11
                      v128.const i32x4 0xdf96df96 0xdf96df96 0xdf96df96 0xdf96df96
                      i16x8.add
                      v128.const i32x4 0xfffcfffc 0xfffcfffc 0xfffcfffc 0xfffcfffc
                      i16x8.lt_u
                      v128.and
                      local.get 11
                      v128.const i32x4 0xfffcfffc 0xfffcfffc 0xfffcfffc 0xfffcfffc
                      v128.and
                      v128.const i32x4 0x200c200c 0x200c200c 0x200c200c 0x200c200c
                      i16x8.ne
                      v128.and
                      i32x4.extend_low_i16x8_s
                      i32x4.add
                      local.set 10
                      local.get 4
                      i32.const 4
                      i32.add
                      local.tee 4
                      local.get 5
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 10
                    local.get 10
                    local.get 11
                    i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                    i32x4.add
                    local.tee 10
                    local.get 10
                    local.get 10
                    i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                    i32x4.add
                    i32x4.extract_lane 0
                    local.set 7
                    local.get 1
                    local.get 5
                    i32.eq
                    br_if 1 (;@7;)
                  end
                  local.get 7
                  local.get 6
                  i32.load16_u
                  local.tee 0
                  i32.const 8239
                  i32.sub
                  i32.const 65535
                  i32.and
                  i32.const 65531
                  i32.lt_u
                  local.get 0
                  i32.const 8298
                  i32.sub
                  i32.const 65535
                  i32.and
                  i32.const 65532
                  i32.lt_u
                  i32.and
                  local.get 0
                  i32.const 65532
                  i32.and
                  i32.const 8204
                  i32.ne
                  i32.and
                  i32.sub
                  local.set 7
                  local.get 2
                  i32.const 2
                  i32.lt_u
                  br_if 0 (;@7;)
                  local.get 7
                  local.get 6
                  i32.load16_u offset=2
                  local.tee 0
                  i32.const 8239
                  i32.sub
                  i32.const 65535
                  i32.and
                  i32.const 65531
                  i32.lt_u
                  local.get 0
                  i32.const 8298
                  i32.sub
                  i32.const 65535
                  i32.and
                  i32.const 65532
                  i32.lt_u
                  i32.and
                  local.get 0
                  i32.const 65532
                  i32.and
                  i32.const 8204
                  i32.ne
                  i32.and
                  i32.sub
                  local.set 7
                  local.get 2
                  i32.const 3
                  i32.sub
                  i32.const -3
                  i32.gt_u
                  br_if 0 (;@7;)
                  local.get 7
                  local.get 6
                  i32.load16_u offset=4
                  local.tee 0
                  i32.const 8239
                  i32.sub
                  i32.const 65535
                  i32.and
                  i32.const 65531
                  i32.lt_u
                  local.get 0
                  i32.const 8298
                  i32.sub
                  i32.const 65535
                  i32.and
                  i32.const 65532
                  i32.lt_u
                  i32.and
                  local.get 0
                  i32.const 65532
                  i32.and
                  i32.const 8204
                  i32.ne
                  i32.and
                  i32.sub
                  local.set 7
                end
                local.get 3
                local.get 7
                i32.sub
                return
              end
              local.get 4
              call $fn_3192
              local.tee 4
              i32.const 65535
              i32.le_u
              if  ;; label = @6
                local.get 2
                local.get 8
                i32.const 1
                i32.shl
                i32.add
                local.get 4
                i32.store16
                local.get 8
                i32.const 1
                i32.add
                local.set 8
                br 1 (;@5;)
              end
              local.get 2
              local.get 8
              i32.const 1
              i32.shl
              i32.add
              local.tee 6
              local.get 4
              i32.const 10
              i32.shr_u
              i32.const 10304
              i32.sub
              i32.store16
              local.get 6
              local.get 4
              i32.const 1023
              i32.and
              i32.const 56320
              i32.or
              i32.store16 offset=2
              local.get 8
              i32.const 2
              i32.add
              local.set 8
            end
            local.get 1
            i32.const 0
            i32.gt_s
            br_if 0 (;@4;)
          end
          local.get 8
          return
        end
        local.get 5
        i32.const 15
        i32.store
        local.get 1
        return
      end
      local.get 2
      local.set 4
      local.get 1
      local.set 8
      local.get 0
      local.set 6
    end
    loop  ;; label = @1
      local.get 4
      local.get 6
      i32.load16_u
      i32.store16
      local.get 4
      i32.const 2
      i32.add
      local.set 4
      local.get 6
      i32.const 2
      i32.add
      local.set 6
      local.get 8
      i32.const 1
      i32.gt_s
      local.get 8
      i32.const 1
      i32.sub
      local.set 8
      br_if 0 (;@1;)
    end
    local.get 1)
  ;; Function 2405
  (func $fn_2405 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 4
                i32.const 11
                i32.and
                br_table 0 (;@6;) 1 (;@5;) 2 (;@4;)
              end
              local.get 1
              local.get 3
              i32.gt_s
              br_if 2 (;@3;)
              local.get 0
              i32.const 4
              i32.sub
              local.set 10
              local.get 1
              local.set 7
              loop  ;; label = @6
                local.get 7
                i32.const 1
                i32.sub
                local.set 5
                block  ;; label = @7
                  local.get 7
                  i32.const 2
                  i32.lt_s
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 5
                  i32.const 1
                  i32.shl
                  i32.add
                  i32.load16_u
                  i32.const -1024
                  i32.and
                  i32.const 56320
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 7
                  i32.const 2
                  i32.sub
                  local.get 5
                  local.get 10
                  local.get 7
                  i32.const 1
                  i32.shl
                  i32.add
                  i32.load16_u
                  i32.const 64512
                  i32.and
                  i32.const 55296
                  i32.eq
                  select
                  local.set 5
                end
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 7
                    local.get 5
                    i32.const 1
                    i32.add
                    local.tee 3
                    local.get 3
                    local.get 7
                    i32.lt_s
                    select
                    local.get 5
                    i32.sub
                    local.tee 9
                    i32.const 8
                    i32.lt_u
                    if  ;; label = @9
                      local.get 5
                      local.set 6
                      br 1 (;@8;)
                    end
                    local.get 2
                    local.get 5
                    i32.const 1
                    i32.shl
                    local.get 0
                    i32.add
                    local.tee 12
                    i32.sub
                    i32.const 16
                    i32.lt_u
                    if  ;; label = @9
                      local.get 5
                      local.set 6
                      br 1 (;@8;)
                    end
                    local.get 5
                    local.get 9
                    i32.const -8
                    i32.and
                    local.tee 4
                    i32.add
                    local.set 6
                    local.get 2
                    local.get 4
                    i32.const 1
                    i32.shl
                    i32.add
                    i32.const 0
                    local.set 8
                    loop  ;; label = @9
                      local.get 2
                      local.get 8
                      i32.const 1
                      i32.shl
                      local.tee 11
                      i32.add
                      local.get 11
                      local.get 12
                      i32.add
                      v128.load align=2
                      v128.store align=2
                      local.get 8
                      i32.const 8
                      i32.add
                      local.tee 8
                      local.get 4
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.set 2
                    local.get 4
                    local.get 9
                    i32.eq
                    br_if 1 (;@7;)
                  end
                  loop  ;; label = @8
                    local.get 2
                    local.get 0
                    local.get 6
                    i32.const 1
                    i32.shl
                    i32.add
                    i32.load16_u
                    i32.store16
                    local.get 2
                    i32.const 2
                    i32.add
                    local.set 2
                    local.get 6
                    i32.const 1
                    i32.add
                    local.tee 6
                    local.get 7
                    i32.lt_s
                    br_if 0 (;@8;)
                  end
                end
                local.get 5
                local.tee 7
                i32.const 0
                i32.gt_s
                br_if 0 (;@6;)
              end
              br 4 (;@1;)
            end
            local.get 1
            local.get 3
            i32.gt_s
            br_if 1 (;@3;)
            local.get 0
            i32.const 4
            i32.sub
            local.set 12
            local.get 1
            local.set 7
            loop  ;; label = @5
              local.get 7
              local.set 3
              block  ;; label = @6
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    local.get 7
                    i32.const 1
                    i32.sub
                    local.tee 8
                    i32.const 1
                    i32.shl
                    i32.add
                    i32.load16_u
                    local.set 6
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 7
                        i32.const 2
                        i32.lt_s
                        br_if 0 (;@10;)
                        local.get 6
                        i32.const 64512
                        i32.and
                        i32.const 56320
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 12
                        local.get 7
                        i32.const 1
                        i32.shl
                        i32.add
                        i32.load16_u
                        local.tee 4
                        i32.const 64512
                        i32.and
                        i32.const 55296
                        i32.ne
                        br_if 1 (;@9;)
                        local.get 7
                        i32.const 2
                        i32.sub
                        local.set 8
                        local.get 6
                        local.get 4
                        i32.const 10
                        i32.shl
                        i32.add
                        i32.const 56613888
                        i32.sub
                        local.set 6
                      end
                      local.get 8
                      i32.const 0
                      i32.le_s
                      br_if 1 (;@8;)
                    end
                    local.get 8
                    local.set 7
                    i32.const 1
                    local.set 9
                    i32.const 1
                    local.get 6
                    call $fn_1717
                    i32.shl
                    i32.const 448
                    i32.and
                    br_if 1 (;@7;)
                    br 2 (;@6;)
                  end
                end
                i32.const 0
                local.set 9
                local.get 8
                local.set 7
              end
              block  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  local.get 7
                  i32.const 1
                  i32.add
                  local.tee 4
                  local.get 3
                  local.get 4
                  i32.gt_s
                  select
                  local.get 7
                  i32.sub
                  local.tee 10
                  i32.const 8
                  i32.lt_u
                  if  ;; label = @8
                    local.get 7
                    local.set 6
                    br 1 (;@7;)
                  end
                  local.get 2
                  local.get 7
                  i32.const 1
                  i32.shl
                  local.get 0
                  i32.add
                  local.tee 11
                  i32.sub
                  i32.const 16
                  i32.lt_u
                  if  ;; label = @8
                    local.get 7
                    local.set 6
                    br 1 (;@7;)
                  end
                  local.get 7
                  local.get 10
                  i32.const -8
                  i32.and
                  local.tee 5
                  i32.add
                  local.set 6
                  local.get 2
                  local.get 5
                  i32.const 1
                  i32.shl
                  i32.add
                  i32.const 0
                  local.set 8
                  loop  ;; label = @8
                    local.get 2
                    local.get 8
                    i32.const 1
                    i32.shl
                    local.tee 13
                    i32.add
                    local.get 11
                    local.get 13
                    i32.add
                    v128.load align=2
                    v128.store align=2
                    local.get 8
                    i32.const 8
                    i32.add
                    local.tee 8
                    local.get 5
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  local.set 2
                  local.get 5
                  local.get 10
                  i32.eq
                  br_if 1 (;@6;)
                end
                loop  ;; label = @7
                  local.get 2
                  local.get 0
                  local.get 6
                  i32.const 1
                  i32.shl
                  i32.add
                  i32.load16_u
                  i32.store16
                  local.get 2
                  i32.const 2
                  i32.add
                  local.set 2
                  local.get 6
                  i32.const 1
                  i32.add
                  local.tee 6
                  local.get 3
                  i32.lt_s
                  br_if 0 (;@7;)
                end
              end
              local.get 9
              br_if 0 (;@5;)
            end
            br 3 (;@1;)
          end
          block  ;; label = @4
            local.get 4
            i32.const 8
            i32.and
            local.tee 12
            i32.eqz
            if  ;; label = @5
              local.get 1
              local.set 9
              br 1 (;@4;)
            end
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.const 4
                i32.lt_s
                if  ;; label = @7
                  local.get 1
                  local.set 7
                  local.get 0
                  local.set 6
                  br 1 (;@6;)
                end
                local.get 1
                i32.const 1
                local.get 1
                local.get 1
                i32.const 1
                i32.le_s
                select
                local.tee 11
                i32.const 2147483644
                i32.and
                local.tee 10
                i32.sub
                local.set 7
                local.get 0
                local.get 10
                i32.const 1
                i32.shl
                i32.add
                local.set 6
                loop  ;; label = @7
                  local.get 19
                  local.get 0
                  local.get 8
                  i32.const 1
                  i32.shl
                  i32.add
                  v128.load64_zero align=2
                  local.tee 20
                  v128.const i32x4 0xdfd1dfd1 0xdfd1dfd1 0xdfd1dfd1 0xdfd1dfd1
                  i16x8.add
                  v128.const i32x4 0xfffbfffb 0xfffbfffb 0xfffbfffb 0xfffbfffb
                  i16x8.lt_u
                  local.get 20
                  v128.const i32x4 0xdf96df96 0xdf96df96 0xdf96df96 0xdf96df96
                  i16x8.add
                  v128.const i32x4 0xfffcfffc 0xfffcfffc 0xfffcfffc 0xfffcfffc
                  i16x8.lt_u
                  v128.and
                  local.get 20
                  v128.const i32x4 0xfffcfffc 0xfffcfffc 0xfffcfffc 0xfffcfffc
                  v128.and
                  v128.const i32x4 0x200c200c 0x200c200c 0x200c200c 0x200c200c
                  i16x8.ne
                  v128.and
                  i32x4.extend_low_i16x8_s
                  i32x4.sub
                  local.set 19
                  local.get 8
                  i32.const 4
                  i32.add
                  local.tee 8
                  local.get 10
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 19
                local.get 19
                local.get 20
                i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                i32x4.add
                local.tee 19
                local.get 19
                local.get 19
                i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                i32x4.add
                i32x4.extract_lane 0
                local.set 9
                local.get 10
                local.get 11
                i32.eq
                br_if 1 (;@5;)
              end
              loop  ;; label = @6
                local.get 9
                local.get 6
                i32.load16_u
                local.tee 0
                i32.const 8239
                i32.sub
                i32.const 65535
                i32.and
                i32.const 65531
                i32.lt_u
                local.get 0
                i32.const 8298
                i32.sub
                i32.const 65535
                i32.and
                i32.const 65532
                i32.lt_u
                i32.and
                local.get 0
                i32.const 65532
                i32.and
                i32.const 8204
                i32.ne
                i32.and
                i32.add
                local.set 9
                local.get 6
                i32.const 2
                i32.add
                local.set 6
                local.get 7
                i32.const 1
                i32.gt_s
                local.get 7
                i32.const 1
                i32.sub
                local.set 7
                br_if 0 (;@6;)
              end
            end
            local.get 6
            local.get 1
            i32.const 1
            i32.shl
            i32.sub
            local.set 0
          end
          local.get 3
          local.get 9
          i32.ge_s
          br_if 1 (;@2;)
          local.get 9
          local.set 1
        end
        local.get 5
        i32.const 15
        i32.store
        local.get 1
        return
      end
      local.get 0
      i32.const 6
      i32.add
      local.set 11
      local.get 0
      i32.const 4
      i32.add
      local.set 13
      local.get 0
      i32.const 2
      i32.add
      local.set 14
      local.get 4
      i32.const 2
      i32.and
      local.set 15
      local.get 4
      i32.const 1
      i32.and
      local.set 16
      local.get 0
      i32.const 4
      i32.sub
      local.set 10
      loop  ;; label = @2
        local.get 0
        local.get 1
        local.tee 4
        i32.const 1
        i32.sub
        local.tee 6
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
        local.set 7
        block  ;; label = @3
          local.get 1
          i32.const 2
          i32.lt_s
          br_if 0 (;@3;)
          local.get 7
          i32.const 64512
          i32.and
          i32.const 56320
          i32.ne
          br_if 0 (;@3;)
          local.get 10
          local.get 1
          i32.const 1
          i32.shl
          i32.add
          i32.load16_u
          local.tee 1
          i32.const 64512
          i32.and
          i32.const 55296
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          i32.const 2
          i32.sub
          local.set 6
          local.get 7
          local.get 1
          i32.const 10
          i32.shl
          i32.add
          i32.const 56613888
          i32.sub
          local.set 7
        end
        block  ;; label = @3
          local.get 16
          i32.eqz
          if  ;; label = @4
            local.get 6
            local.set 1
            br 1 (;@3;)
          end
          local.get 6
          local.set 1
          local.get 6
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          loop  ;; label = @4
            i32.const 1
            local.get 7
            call $fn_1717
            i32.shl
            i32.const 448
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 6
              local.set 1
              br 2 (;@3;)
            end
            block (result i32)  ;; label = @5
              local.get 0
              local.get 6
              i32.const 1
              i32.sub
              local.tee 1
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u
              local.tee 7
              i32.const 64512
              i32.and
              i32.const 56320
              i32.ne
              if  ;; label = @6
                local.get 1
                br 1 (;@5;)
              end
              local.get 6
              i32.const 2
              i32.lt_s
              if  ;; label = @6
                i32.const 0
                local.set 1
                br 3 (;@3;)
              end
              local.get 1
              local.get 10
              local.get 6
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u
              local.tee 3
              i32.const 64512
              i32.and
              i32.const 55296
              i32.ne
              br_if 0 (;@5;)
              drop
              local.get 7
              local.get 3
              i32.const 10
              i32.shl
              i32.add
              i32.const 56613888
              i32.sub
              local.set 7
              local.get 6
              i32.const 2
              i32.sub
            end
            local.set 6
            i32.const 0
            local.set 1
            local.get 6
            i32.const 0
            i32.gt_s
            br_if 0 (;@4;)
          end
        end
        block  ;; label = @3
          local.get 12
          if  ;; label = @4
            local.get 7
            i32.const -4
            i32.and
            i32.const 8204
            i32.eq
            br_if 1 (;@3;)
            local.get 7
            i32.const 8234
            i32.sub
            i32.const 5
            i32.lt_u
            br_if 1 (;@3;)
            local.get 7
            i32.const 8294
            i32.sub
            i32.const 4
            i32.lt_u
            br_if 1 (;@3;)
          end
          local.get 4
          block (result i32)  ;; label = @4
            local.get 15
            i32.eqz
            if  ;; label = @5
              local.get 2
              local.set 8
              local.get 1
              br 1 (;@4;)
            end
            local.get 7
            call $fn_3192
            local.tee 6
            i32.const 65535
            i32.le_u
            if (result i32)  ;; label = @5
              i32.const 1
            else
              local.get 2
              local.get 6
              i32.const 1023
              i32.and
              i32.const 56320
              i32.or
              i32.store16 offset=2
              local.get 6
              i32.const 10
              i32.shr_u
              i32.const 10304
              i32.sub
              local.set 6
              i32.const 2
            end
            local.set 7
            local.get 2
            local.get 6
            i32.store16
            local.get 2
            local.get 7
            i32.const 1
            i32.shl
            i32.add
            local.set 8
            local.get 1
            local.get 7
            i32.add
          end
          local.tee 3
          i32.le_s
          if  ;; label = @4
            local.get 8
            local.set 2
            br 1 (;@3;)
          end
          block  ;; label = @4
            local.get 4
            local.get 3
            i32.sub
            local.tee 7
            i32.const 8
            i32.lt_u
            if  ;; label = @5
              local.get 8
              local.set 2
              br 1 (;@4;)
            end
            local.get 8
            local.get 3
            i32.const 1
            i32.shl
            local.get 0
            i32.add
            local.tee 17
            i32.sub
            i32.const 16
            i32.lt_u
            if  ;; label = @5
              local.get 8
              local.set 2
              br 1 (;@4;)
            end
            local.get 3
            local.get 7
            i32.const -8
            i32.and
            local.tee 5
            i32.add
            local.set 3
            local.get 8
            local.get 5
            i32.const 1
            i32.shl
            i32.add
            local.set 2
            i32.const 0
            local.set 6
            loop  ;; label = @5
              local.get 8
              local.get 6
              i32.const 1
              i32.shl
              local.tee 18
              i32.add
              local.get 17
              local.get 18
              i32.add
              v128.load align=2
              v128.store align=2
              local.get 6
              i32.const 8
              i32.add
              local.tee 6
              local.get 5
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 5
            local.get 7
            i32.eq
            br_if 1 (;@3;)
          end
          i32.const 0
          local.set 7
          local.get 4
          local.get 3
          local.tee 6
          i32.sub
          i32.const 3
          i32.and
          local.tee 5
          if  ;; label = @4
            loop  ;; label = @5
              local.get 2
              local.get 0
              local.get 6
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u
              i32.store16
              local.get 2
              i32.const 2
              i32.add
              local.set 2
              local.get 6
              i32.const 1
              i32.add
              local.set 6
              local.get 7
              i32.const 1
              i32.add
              local.tee 7
              local.get 5
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 3
          local.get 4
          i32.sub
          i32.const -4
          i32.gt_u
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 2
            local.get 0
            local.get 6
            i32.const 1
            i32.shl
            local.tee 3
            i32.add
            i32.load16_u
            i32.store16
            local.get 2
            local.get 3
            local.get 14
            i32.add
            i32.load16_u
            i32.store16 offset=2
            local.get 2
            local.get 3
            local.get 13
            i32.add
            i32.load16_u
            i32.store16 offset=4
            local.get 2
            local.get 3
            local.get 11
            i32.add
            i32.load16_u
            i32.store16 offset=6
            local.get 2
            i32.const 8
            i32.add
            local.set 2
            local.get 6
            i32.const 4
            i32.add
            local.tee 6
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 1
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
      end
      local.get 9
      local.set 1
    end
    local.get 1)
  ;; Function 2406
  (func $fn_2406 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      local.tee 4
      i32.ne
      if  ;; label = @2
        local.get 4
        i32.eqz
        br_if 1 (;@1;)
        local.get 4
        i32.load
        local.get 4
        i32.ne
        br_if 1 (;@1;)
      end
      local.get 0
      call $fn_2407
      local.get 1
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=220
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=224
      local.tee 0
      local.get 1
      i32.const 12
      i32.mul
      i32.add
      local.tee 5
      i32.load
      local.set 4
      local.get 2
      if  ;; label = @2
        local.get 2
        local.get 4
        i32.const 2147483647
        i32.and
        i32.store
      end
      local.get 3
      if  ;; label = @2
        local.get 3
        block (result i32)  ;; label = @3
          local.get 1
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.const 12
            i32.mul
            i32.add
            i32.load offset=4
            local.get 5
            i32.const 8
            i32.sub
            i32.load
            i32.sub
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=4
        end
        i32.store
      end
      local.get 4
      i32.const 31
      i32.shr_u
      local.set 5
    end
    local.get 5)
  ;; Function 2407
  (func $fn_2407 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 12
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=220
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=116
            i32.const 2
            i32.ne
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.store offset=220
              local.get 0
              i32.const 0
              i32.store offset=236
              local.get 0
              local.get 0
              i32.const 228
              i32.add
              i32.store offset=224
              local.get 0
              local.get 0
              i32.load offset=12
              i32.store offset=232
              local.get 0
              local.get 0
              i32.load8_u offset=93
              i32.const 31
              i32.shl
              i32.store offset=228
              br 1 (;@4;)
            end
            local.get 0
            i32.load offset=76
            local.set 9
            local.get 0
            i32.load offset=12
            local.set 6
            block  ;; label = @5
              local.get 0
              i32.load offset=128
              local.tee 3
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              block  ;; label = @6
                local.get 3
                i32.const 4
                i32.lt_u
                if (result i32)  ;; label = @7
                  i32.const 254
                else
                  local.get 3
                  i32.const 2147483644
                  i32.and
                  local.set 2
                  v128.const i32x4 0xfefefefe 0xfefefefe 0xfefefefe 0xfefefefe
                  local.set 18
                  loop  ;; label = @8
                    local.get 19
                    local.get 1
                    local.get 9
                    i32.add
                    v128.load32_zero align=1
                    local.tee 17
                    local.get 18
                    local.get 17
                    i8x16.shuffle 3 16 17 18 0 0 0 0 0 0 0 0 0 0 0 0
                    i8x16.ne
                    local.get 17
                    i8x16.shuffle 0 0 0 0 1 0 0 0 2 0 0 0 3 0 0 0
                    v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
                    v128.and
                    i32x4.add
                    local.set 19
                    local.get 17
                    local.set 18
                    local.get 1
                    i32.const 4
                    i32.add
                    local.tee 1
                    local.get 2
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  local.get 19
                  local.get 19
                  local.get 17
                  i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                  i32x4.add
                  local.tee 17
                  local.get 17
                  local.get 18
                  i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                  i32x4.add
                  i32x4.extract_lane 0
                  local.set 1
                  local.get 2
                  local.get 3
                  i32.eq
                  br_if 1 (;@6;)
                  local.get 18
                  i8x16.extract_lane_u 3
                end
                local.set 4
                loop  ;; label = @7
                  local.get 1
                  local.get 4
                  i32.const 255
                  i32.and
                  local.get 2
                  local.get 9
                  i32.add
                  i32.load8_u
                  local.tee 4
                  i32.ne
                  i32.add
                  local.set 1
                  local.get 2
                  i32.const 1
                  i32.add
                  local.tee 2
                  local.get 3
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 1
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 3
              local.get 6
              i32.ne
              br_if 0 (;@5;)
              local.get 9
              i32.load8_u
              local.set 1
              local.get 0
              i32.const 0
              i32.store offset=236
              local.get 0
              local.get 6
              i32.store offset=232
              local.get 0
              i32.const 1
              i32.store offset=220
              local.get 0
              local.get 0
              i32.const 228
              i32.add
              i32.store offset=224
              local.get 0
              local.get 1
              i32.const 31
              i32.shl
              i32.store offset=228
              br 1 (;@4;)
            end
            local.get 0
            i32.const 60
            i32.add
            local.get 0
            i32.const 36
            i32.add
            local.get 0
            i32.load8_s offset=69
            local.get 1
            local.get 3
            local.get 6
            i32.lt_s
            i32.add
            local.tee 11
            i32.const 12
            i32.mul
            call $fn_1967
            i32.eqz
            br_if 1 (;@3;)
            local.get 0
            i32.load offset=60
            local.set 7
            i32.const 126
            local.set 5
            i32.const 0
            local.set 4
            i32.const 0
            local.set 1
            i32.const 0
            local.set 2
            loop  ;; label = @5
              local.get 1
              local.get 9
              i32.add
              i32.load8_u
              local.tee 10
              local.get 8
              i32.const 255
              i32.and
              local.tee 8
              local.get 8
              local.get 10
              i32.lt_u
              select
              local.set 8
              local.get 10
              local.get 5
              i32.const 255
              i32.and
              local.tee 5
              local.get 5
              local.get 10
              i32.gt_u
              select
              local.set 5
              block  ;; label = @6
                loop  ;; label = @7
                  local.get 2
                  i32.const 1
                  i32.add
                  local.tee 2
                  local.get 3
                  i32.ge_s
                  br_if 1 (;@6;)
                  local.get 2
                  local.get 9
                  i32.add
                  i32.load8_u
                  local.get 10
                  i32.eq
                  br_if 0 (;@7;)
                end
                local.get 7
                local.get 4
                i32.const 12
                i32.mul
                i32.add
                local.tee 10
                i32.const 0
                i32.store offset=8
                local.get 10
                local.get 2
                local.get 1
                i32.sub
                i32.store offset=4
                local.get 10
                local.get 1
                i32.store
                local.get 4
                i32.const 1
                i32.add
                local.set 4
                local.get 2
                local.set 1
                br 1 (;@5;)
              end
            end
            local.get 7
            local.get 4
            i32.const 12
            i32.mul
            i32.add
            local.tee 2
            i32.const 0
            i32.store offset=8
            local.get 2
            local.get 1
            i32.store
            local.get 2
            local.get 3
            local.get 1
            i32.const 1
            i32.add
            local.tee 2
            local.get 2
            local.get 3
            i32.lt_s
            select
            local.get 1
            i32.sub
            i32.store offset=4
            local.get 4
            i32.const 1
            i32.add
            local.set 10
            local.get 3
            local.get 6
            i32.lt_s
            if  ;; label = @5
              local.get 7
              local.get 10
              i32.const 12
              i32.mul
              i32.add
              local.tee 1
              local.get 6
              local.get 3
              i32.sub
              i32.store offset=4
              local.get 1
              local.get 3
              i32.store
              local.get 0
              i32.load8_u offset=93
              local.tee 1
              local.get 5
              local.get 1
              local.get 5
              i32.lt_u
              select
              local.set 5
            end
            local.get 0
            local.get 11
            i32.store offset=220
            local.get 0
            local.get 7
            i32.store offset=224
            block  ;; label = @5
              local.get 8
              local.get 5
              i32.const 1
              i32.or
              i32.le_u
              br_if 0 (;@5;)
              local.get 11
              local.get 0
              i32.load offset=128
              local.get 0
              i32.load offset=12
              i32.lt_s
              i32.sub
              local.set 6
              block  ;; label = @6
                local.get 8
                i32.const 1
                i32.sub
                local.tee 8
                i32.const 255
                i32.and
                local.get 5
                i32.le_u
                br_if 0 (;@6;)
                local.get 6
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=76
                local.set 15
                loop  ;; label = @7
                  i32.const 0
                  local.set 2
                  local.get 8
                  i32.const 255
                  i32.and
                  local.set 16
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      local.set 3
                      block  ;; label = @10
                        local.get 16
                        local.get 15
                        local.get 7
                        local.get 2
                        i32.const 12
                        i32.mul
                        i32.add
                        i32.load
                        i32.add
                        i32.load8_u
                        i32.le_u
                        if  ;; label = @11
                          loop  ;; label = @12
                            local.get 6
                            local.get 3
                            local.tee 1
                            i32.const 1
                            i32.add
                            local.tee 3
                            i32.gt_s
                            if  ;; label = @13
                              local.get 15
                              local.get 7
                              local.get 3
                              i32.const 12
                              i32.mul
                              i32.add
                              i32.load
                              i32.add
                              i32.load8_u
                              local.get 16
                              i32.ge_u
                              br_if 1 (;@12;)
                            end
                          end
                          local.get 1
                          local.tee 4
                          local.get 2
                          i32.le_s
                          br_if 1 (;@10;)
                          loop  ;; label = @12
                            local.get 12
                            local.get 7
                            local.get 2
                            i32.const 12
                            i32.mul
                            i32.add
                            local.tee 13
                            i32.load offset=8
                            i32.store offset=8
                            local.get 12
                            local.get 13
                            i64.load align=4
                            i64.store
                            local.get 13
                            local.get 7
                            local.get 4
                            i32.const 12
                            i32.mul
                            i32.add
                            local.tee 14
                            i32.load offset=8
                            i32.store offset=8
                            local.get 13
                            local.get 14
                            i64.load align=4
                            i64.store align=4
                            local.get 14
                            local.get 12
                            i32.load offset=8
                            i32.store offset=8
                            local.get 14
                            local.get 12
                            i64.load
                            i64.store align=4
                            local.get 2
                            i32.const 1
                            i32.add
                            local.tee 2
                            local.get 4
                            i32.const 1
                            i32.sub
                            local.tee 4
                            i32.lt_s
                            br_if 0 (;@12;)
                          end
                          br 1 (;@10;)
                        end
                        local.get 2
                        i32.const 1
                        i32.add
                        local.tee 2
                        local.get 6
                        i32.lt_s
                        br_if 2 (;@8;)
                        br 1 (;@9;)
                      end
                      local.get 3
                      local.get 6
                      i32.eq
                      br_if 0 (;@9;)
                      local.get 1
                      i32.const 2
                      i32.add
                      local.tee 2
                      local.get 6
                      i32.lt_s
                      br_if 1 (;@8;)
                    end
                  end
                  local.get 8
                  i32.const 1
                  i32.sub
                  local.tee 8
                  i32.const 255
                  i32.and
                  local.get 5
                  i32.gt_u
                  br_if 0 (;@7;)
                end
              end
              local.get 5
              i32.const 1
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 6
              local.get 0
              i32.load offset=128
              local.get 0
              i32.load offset=12
              i32.eq
              i32.sub
              local.tee 2
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              i32.const 0
              local.set 3
              loop  ;; label = @6
                local.get 12
                local.get 7
                local.get 3
                i32.const 12
                i32.mul
                i32.add
                local.tee 1
                i32.load offset=8
                i32.store offset=8
                local.get 12
                local.get 1
                i64.load align=4
                i64.store
                local.get 1
                local.get 7
                local.get 2
                i32.const 12
                i32.mul
                i32.add
                local.tee 4
                i32.load offset=8
                i32.store offset=8
                local.get 1
                local.get 4
                i64.load align=4
                i64.store align=4
                local.get 4
                local.get 12
                i32.load offset=8
                i32.store offset=8
                local.get 4
                local.get 12
                i64.load
                i64.store align=4
                local.get 3
                i32.const 1
                i32.add
                local.tee 3
                local.get 2
                i32.const 1
                i32.sub
                local.tee 2
                i32.lt_s
                br_if 0 (;@6;)
              end
            end
            block  ;; label = @5
              local.get 11
              i32.eqz
              br_if 0 (;@5;)
              i32.const 0
              local.set 4
              i32.const 0
              local.set 3
              local.get 11
              i32.const 1
              i32.ne
              if  ;; label = @6
                local.get 11
                i32.const -2
                i32.and
                local.set 5
                i32.const 0
                local.set 1
                loop  ;; label = @7
                  local.get 9
                  local.get 7
                  local.get 3
                  i32.const 12
                  i32.mul
                  i32.add
                  local.tee 2
                  i32.load
                  local.tee 8
                  i32.add
                  i32.load8_u
                  local.set 6
                  local.get 2
                  local.get 2
                  i32.load offset=4
                  local.get 4
                  i32.add
                  local.tee 4
                  i32.store offset=4
                  local.get 2
                  local.get 8
                  local.get 6
                  i32.const 31
                  i32.shl
                  i32.or
                  i32.store
                  local.get 9
                  local.get 2
                  i32.load offset=12
                  local.tee 8
                  i32.add
                  i32.load8_u
                  local.set 6
                  local.get 2
                  local.get 2
                  i32.load offset=16
                  local.get 4
                  i32.add
                  local.tee 4
                  i32.store offset=16
                  local.get 2
                  local.get 8
                  local.get 6
                  i32.const 31
                  i32.shl
                  i32.or
                  i32.store offset=12
                  local.get 3
                  i32.const 2
                  i32.add
                  local.set 3
                  local.get 1
                  i32.const 2
                  i32.add
                  local.tee 1
                  local.get 5
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 11
              i32.const 1
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 9
              local.get 7
              local.get 3
              i32.const 12
              i32.mul
              i32.add
              local.tee 1
              i32.load
              local.tee 3
              i32.add
              i32.load8_u
              local.set 2
              local.get 1
              local.get 1
              i32.load offset=4
              local.get 4
              i32.add
              i32.store offset=4
              local.get 1
              local.get 3
              local.get 2
              i32.const 31
              i32.shl
              i32.or
              i32.store
            end
            local.get 10
            local.get 11
            i32.ge_u
            br_if 0 (;@4;)
            local.get 7
            i32.const 0
            local.get 10
            local.get 0
            i32.load8_u offset=93
            local.tee 1
            i32.const 1
            i32.and
            select
            i32.const 12
            i32.mul
            i32.add
            local.tee 3
            local.get 3
            i32.load
            local.get 1
            i32.const 31
            i32.shl
            i32.or
            i32.store
          end
          local.get 0
          i32.load offset=332
          local.tee 1
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            local.get 0
            i32.load offset=220
            local.tee 9
            i32.const 0
            i32.le_s
            br_if 3 (;@1;)
            local.get 0
            i32.load offset=344
            local.tee 3
            local.get 1
            i32.const 3
            i32.shl
            i32.add
            local.set 11
            local.get 0
            i32.load offset=224
            local.set 8
            loop  ;; label = @5
              local.get 3
              i32.load
              local.set 5
              i32.const 0
              local.set 1
              i32.const 0
              local.set 2
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 8
                  local.get 2
                  i32.const 12
                  i32.mul
                  i32.add
                  local.tee 7
                  i32.load offset=4
                  local.set 4
                  local.get 7
                  i32.load
                  i32.const 2147483647
                  i32.and
                  local.tee 6
                  local.get 5
                  i32.le_s
                  local.get 5
                  local.get 4
                  local.get 1
                  i32.sub
                  local.get 6
                  i32.add
                  i32.lt_s
                  i32.and
                  br_if 0 (;@7;)
                  local.get 4
                  local.set 1
                  local.get 2
                  i32.const 1
                  i32.add
                  local.tee 2
                  local.get 9
                  i32.ne
                  br_if 1 (;@6;)
                  br 6 (;@1;)
                end
              end
              local.get 7
              local.get 7
              i32.load offset=8
              local.get 3
              i32.load offset=4
              i32.or
              i32.store offset=8
              local.get 3
              i32.const 8
              i32.add
              local.tee 3
              local.get 11
              i32.lt_u
              br_if 0 (;@5;)
            end
          end
          local.get 0
          i32.load offset=348
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=12
          local.tee 1
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=4
          local.tee 4
          local.get 1
          i32.const 1
          i32.shl
          i32.add
          local.set 11
          local.get 4
          local.set 3
          loop  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 3
                i32.load16_u
                local.tee 1
                i32.const 65532
                i32.and
                i32.const 8204
                i32.eq
                br_if 0 (;@6;)
                local.get 1
                i32.const 8234
                i32.sub
                br_table 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 1 (;@5;)
              end
              local.get 0
              i32.load offset=220
              local.tee 8
              i32.const 0
              i32.le_s
              br_if 4 (;@1;)
              local.get 3
              local.get 4
              i32.sub
              i32.const 1
              i32.shr_s
              local.set 9
              local.get 0
              i32.load offset=224
              local.set 6
              i32.const 0
              local.set 1
              i32.const 0
              local.set 2
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 6
                  local.get 2
                  i32.const 12
                  i32.mul
                  i32.add
                  local.tee 5
                  i32.load offset=4
                  local.set 7
                  local.get 5
                  i32.load
                  i32.const 2147483647
                  i32.and
                  local.tee 10
                  local.get 9
                  i32.le_s
                  local.get 9
                  local.get 7
                  local.get 1
                  i32.sub
                  local.get 10
                  i32.add
                  i32.lt_s
                  i32.and
                  br_if 0 (;@7;)
                  local.get 7
                  local.set 1
                  local.get 8
                  local.get 2
                  i32.const 1
                  i32.add
                  local.tee 2
                  i32.ne
                  br_if 1 (;@6;)
                  br 6 (;@1;)
                end
              end
              local.get 5
              local.get 5
              i32.load offset=8
              i32.const 1
              i32.sub
              i32.store offset=8
            end
            local.get 3
            i32.const 2
            i32.add
            local.tee 3
            local.get 11
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
      end
      local.get 12
      i32.const 16
      i32.add
      global.set 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 2408
  ;; Public source: icu::BreakIterator::~BreakIterator() | third_party/externals/icu/source/common/brkiter.cpp | match: exact
  ;; Initial table slot: 4356
  (func $fn_2408 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 1824000
    i32.store
    local.get 0
    i32.const 76
    i32.add
    call $fn_539
    drop
    local.get 0
    i32.const 40
    i32.add
    call $fn_539
    drop
    local.get 0
    i32.const 4
    i32.add
    call $fn_539
    drop
    local.get 0)
  ;; Function 2409
  ;; Public source: icu::SimpleFilteredSentenceBreakIterator::breakExceptionAt(int) | third_party/externals/icu/source/common/filteredbrk.cpp | match: close
  (func $fn_2409 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load offset=120
    local.get 1
    i64.extend_i32_s
    call $fn_297
    local.get 0
    i32.load offset=120
    call $fn_956
    i32.const 32
    i32.ne
    if  ;; label = @1
      local.get 0
      i32.load offset=120
      call $fn_401
      drop
    end
    local.get 0
    i32.load offset=112
    i32.load offset=8
    local.set 1
    local.get 3
    i32.const 0
    i32.store
    local.get 3
    local.get 1
    i32.load offset=4
    i32.store offset=4
    local.get 3
    local.get 1
    i32.load offset=8
    i32.store offset=8
    local.get 3
    local.get 1
    i32.load offset=12
    i32.store offset=12
    i64.const -1
    local.set 6
    i32.const -1
    local.set 2
    loop  ;; label = @1
      local.get 0
      i32.load offset=120
      call $fn_956
      local.tee 1
      i32.const -1
      i32.ne
      if  ;; label = @2
        block  ;; label = @3
          local.get 3
          local.get 1
          call $fn_4957
          local.tee 5
          i32.const 2
          i32.lt_s
          br_if 0 (;@3;)
          block (result i64)  ;; label = @4
            local.get 0
            i32.load offset=120
            local.tee 1
            i32.load offset=40
            local.tee 2
            local.get 1
            i32.load offset=28
            i32.le_s
            if  ;; label = @5
              local.get 1
              i64.load offset=32
              local.get 2
              i64.extend_i32_s
              i64.add
              br 1 (;@4;)
            end
            local.get 1
            local.get 1
            i32.load offset=52
            i32.load offset=40
            call_indirect (type 16)
          end
          local.set 6
          local.get 3
          i32.load offset=8
          local.tee 1
          i32.load16_s
          local.tee 2
          i32.const 65535
          i32.and
          local.set 4
          local.get 2
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 4
            i32.const 32767
            i32.and
            local.tee 2
            i32.const 16384
            i32.lt_u
            br_if 1 (;@3;)
            local.get 2
            i32.const 32767
            i32.ne
            if  ;; label = @5
              local.get 1
              i32.load16_u offset=2
              local.get 2
              i32.const 16
              i32.shl
              i32.or
              i32.const 1073741824
              i32.sub
              local.set 2
              br 2 (;@3;)
            end
            local.get 1
            i32.load16_u offset=4
            local.get 1
            i32.load16_u offset=2
            i32.const 16
            i32.shl
            i32.or
            local.set 2
            br 1 (;@3;)
          end
          local.get 2
          i32.const 16447
          i32.le_u
          if  ;; label = @4
            local.get 4
            i32.const 6
            i32.shr_u
            i32.const 1
            i32.sub
            local.set 2
            br 1 (;@3;)
          end
          local.get 2
          i32.const 32703
          i32.le_u
          if  ;; label = @4
            local.get 1
            i32.load16_u offset=2
            local.get 4
            i32.const 10
            i32.shl
            i32.const 33488896
            i32.and
            i32.or
            i32.const 16842752
            i32.sub
            local.set 2
            br 1 (;@3;)
          end
          local.get 1
          i32.load16_u offset=4
          local.get 1
          i32.load16_u offset=2
          i32.const 16
          i32.shl
          i32.or
          local.set 2
        end
        local.get 5
        i32.const 1
        i32.and
        br_if 1 (;@1;)
      end
    end
    local.get 3
    call $fn_818
    drop
    i32.const 0
    local.set 1
    block  ;; label = @1
      local.get 6
      i64.const 0
      i64.lt_s
      br_if 0 (;@1;)
      i32.const 1
      local.set 1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.const 1
          i32.sub
          br_table 0 (;@3;) 2 (;@1;) 1 (;@2;)
        end
        local.get 0
        i32.load offset=112
        i32.load offset=4
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=120
        local.get 6
        call $fn_297
        local.get 0
        i32.load offset=112
        i32.load offset=4
        local.set 1
        local.get 3
        i32.const 0
        i32.store
        local.get 3
        local.get 1
        i32.load offset=4
        i32.store offset=4
        local.get 3
        local.get 1
        i32.load offset=8
        i32.store offset=8
        local.get 3
        local.get 1
        i32.load offset=12
        i32.store offset=12
        block  ;; label = @3
          local.get 0
          i32.load offset=120
          call $fn_401
          local.tee 1
          i32.const -1
          i32.eq
          if  ;; label = @4
            i32.const 3
            local.set 2
            br 1 (;@3;)
          end
          loop  ;; label = @4
            local.get 3
            local.get 1
            call $fn_4957
            local.tee 2
            i32.const 1
            i32.and
            i32.eqz
            br_if 1 (;@3;)
            local.get 0
            i32.load offset=120
            call $fn_401
            local.tee 1
            i32.const -1
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 2
        i32.const 0
        i32.ne
        local.set 1
        local.get 3
        call $fn_818
        drop
        br 1 (;@1;)
      end
      i32.const 0
      local.set 1
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 2410
  ;; Public source: icu::StringTrieBuilder::writeNode(int, int, int) | third_party/externals/icu/source/common/stringtriebuilder.cpp | match: exact
  (func $fn_2410 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      local.get 1
      local.get 0
      i32.load
      i32.load offset=12
      call_indirect (type 3)
      local.get 3
      i32.ne
      if  ;; label = @2
        br 1 (;@1;)
      end
      i32.const 1
      local.set 8
      local.get 0
      local.get 1
      local.get 0
      i32.load
      i32.load offset=20
      call_indirect (type 3)
      local.set 6
      local.get 1
      i32.const 1
      i32.add
      local.tee 1
      local.get 2
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 6
      i32.const 1
      local.get 0
      i32.load
      i32.load offset=68
      call_indirect (type 5)
      return
    end
    local.get 0
    local.get 1
    local.get 3
    local.get 0
    i32.load
    i32.load offset=16
    call_indirect (type 5)
    local.set 5
    local.get 0
    local.get 2
    i32.const 1
    i32.sub
    local.tee 7
    local.get 3
    local.get 0
    i32.load
    i32.load offset=16
    call_indirect (type 5)
    local.set 9
    local.get 0
    i32.load
    local.set 4
    local.get 0
    local.get 8
    local.get 6
    block (result i32)  ;; label = @1
      local.get 5
      local.get 9
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        local.get 0
        local.get 1
        local.get 7
        local.get 3
        local.get 4
        i32.load offset=24
        call_indirect (type 8)
        local.tee 5
        call $fn_2410
        drop
        local.get 5
        local.get 3
        i32.sub
        local.tee 2
        local.get 0
        local.get 0
        i32.load
        i32.load offset=52
        call_indirect (type 1)
        local.tee 4
        i32.gt_s
        if  ;; label = @3
          local.get 4
          i32.const 1
          i32.sub
          local.set 7
          loop  ;; label = @4
            local.get 0
            local.get 1
            local.get 5
            local.get 4
            i32.sub
            local.tee 5
            local.get 4
            local.get 0
            i32.load
            i32.load offset=64
            call_indirect (type 8)
            drop
            local.get 0
            local.get 0
            local.get 0
            i32.load
            i32.load offset=48
            call_indirect (type 1)
            local.get 7
            i32.add
            local.get 0
            i32.load
            i32.load offset=60
            call_indirect (type 3)
            drop
            local.get 2
            local.get 4
            i32.sub
            local.tee 2
            local.get 4
            i32.gt_s
            br_if 0 (;@4;)
          end
        end
        local.get 0
        local.get 1
        local.get 3
        local.get 2
        local.get 0
        i32.load
        i32.load offset=64
        call_indirect (type 8)
        drop
        local.get 0
        local.get 0
        i32.load
        i32.load offset=48
        call_indirect (type 1)
        local.get 2
        i32.add
        i32.const 1
        i32.sub
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      i32.load offset=28
      call_indirect (type 8)
      local.tee 2
      call $fn_4894
      drop
      local.get 2
      i32.const 1
      i32.sub
      local.tee 1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=48
      call_indirect (type 1)
      local.get 2
      i32.ge_s
      br_if 0 (;@1;)
      drop
      local.get 0
      local.get 1
      local.get 0
      i32.load
      i32.load offset=60
      call_indirect (type 3)
      drop
      i32.const 0
    end
    local.get 0
    i32.load
    i32.load offset=72
    call_indirect (type 8))
  ;; Function 2411
  ;; Public source: icu::compute(int, icu::ReadArray2D const&, icu::ReadArray2D const&, icu::ReadArray1D const&, icu::ReadArray1D const&, icu::Array1D&, icu::Array1D&, icu::Array1D&) | third_party/externals/icu/source/common/lstmbe.cpp | match: exact
  (func $fn_2411 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 f32 f32 v128)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 8
    global.set 0
    local.get 7
    local.get 7
    i32.load
    i32.load offset=8
    call_indirect (type 1)
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        local.get 3
        local.get 9
        local.get 3
        i32.load
        i32.load offset=12
        call_indirect (type 32)
        local.set 11
        local.get 7
        i32.load offset=8
        local.get 9
        i32.const 2
        i32.shl
        i32.add
        local.get 11
        f32.store
        local.get 7
        local.get 7
        i32.load
        i32.load offset=8
        call_indirect (type 1)
        local.get 9
        i32.const 1
        i32.add
        local.tee 9
        i32.gt_s
        br_if 0 (;@2;)
      end
    end
    local.get 7
    local.get 7
    i32.load
    i32.load offset=8
    call_indirect (type 1)
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      i32.const 0
      local.set 3
      loop  ;; label = @2
        i32.const 0
        local.set 9
        local.get 4
        local.get 4
        i32.load
        i32.load offset=8
        call_indirect (type 1)
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          loop  ;; label = @4
            local.get 4
            local.get 9
            local.get 4
            i32.load
            i32.load offset=12
            call_indirect (type 32)
            local.set 11
            local.get 1
            local.get 9
            local.get 3
            local.get 1
            i32.load
            i32.load offset=16
            call_indirect (type 49)
            local.set 12
            local.get 7
            i32.load offset=8
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            local.tee 10
            local.get 11
            local.get 12
            f32.mul
            local.get 10
            f32.load
            f32.add
            f32.store
            local.get 4
            local.get 4
            i32.load
            i32.load offset=8
            call_indirect (type 1)
            local.get 9
            i32.const 1
            i32.add
            local.tee 9
            i32.gt_s
            br_if 0 (;@4;)
          end
        end
        local.get 7
        local.get 7
        i32.load
        i32.load offset=8
        call_indirect (type 1)
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        i32.gt_s
        br_if 0 (;@2;)
      end
    end
    local.get 7
    local.get 7
    i32.load
    i32.load offset=8
    call_indirect (type 1)
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      i32.const 0
      local.set 9
      loop  ;; label = @2
        i32.const 0
        local.set 4
        local.get 5
        local.get 5
        i32.load
        i32.load offset=8
        call_indirect (type 1)
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          loop  ;; label = @4
            local.get 5
            local.get 4
            local.get 5
            i32.load
            i32.load offset=12
            call_indirect (type 32)
            local.set 11
            local.get 2
            local.get 4
            local.get 9
            local.get 2
            i32.load
            i32.load offset=16
            call_indirect (type 49)
            local.set 12
            local.get 7
            i32.load offset=8
            local.get 9
            i32.const 2
            i32.shl
            i32.add
            local.tee 1
            local.get 11
            local.get 12
            f32.mul
            local.get 1
            f32.load
            f32.add
            f32.store
            local.get 5
            local.get 5
            i32.load
            i32.load offset=8
            call_indirect (type 1)
            local.get 4
            i32.const 1
            i32.add
            local.tee 4
            i32.gt_s
            br_if 0 (;@4;)
          end
        end
        local.get 7
        local.get 7
        i32.load
        i32.load offset=8
        call_indirect (type 1)
        local.get 9
        i32.const 1
        i32.add
        local.tee 9
        i32.gt_s
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 0
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 7
        i32.load offset=8
        local.set 1
        i32.const 0
        local.set 4
        block  ;; label = @3
          local.get 0
          i32.const 4
          i32.ge_u
          if  ;; label = @4
            local.get 0
            i32.const 2147483644
            i32.and
            local.set 4
            i32.const 0
            local.set 9
            loop  ;; label = @5
              local.get 1
              local.get 9
              i32.const 2
              i32.shl
              i32.add
              local.tee 2
              v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
              v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
              local.get 2
              v128.load align=4
              f32x4.neg
              local.tee 13
              f32x4.extract_lane 0
              call $via_image_encode_to_bytes_404
              f32x4.splat
              local.get 13
              f32x4.extract_lane 1
              call $via_image_encode_to_bytes_404
              f32x4.replace_lane 1
              local.get 13
              f32x4.extract_lane 2
              call $via_image_encode_to_bytes_404
              f32x4.replace_lane 2
              local.get 13
              f32x4.extract_lane 3
              call $via_image_encode_to_bytes_404
              f32x4.replace_lane 3
              f32x4.add
              f32x4.div
              v128.store align=4
              local.get 9
              i32.const 4
              i32.add
              local.tee 9
              local.get 4
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 0
            local.get 4
            i32.eq
            br_if 1 (;@3;)
          end
          loop  ;; label = @4
            local.get 1
            local.get 4
            i32.const 2
            i32.shl
            i32.add
            local.tee 2
            f32.const 0x1p+0 (;=1;)
            local.get 2
            f32.load
            f32.neg
            call $via_image_encode_to_bytes_404
            f32.const 0x1p+0 (;=1;)
            f32.add
            f32.div
            f32.store
            local.get 4
            i32.const 1
            i32.add
            local.tee 4
            local.get 0
            i32.ne
            br_if 0 (;@4;)
          end
        end
        i32.const 0
        local.set 4
        i32.const 0
        call $fn_214
        local.get 7
        i32.load offset=8
        local.get 0
        i32.const 2
        i32.shl
        i32.add
        local.set 1
        local.get 0
        i32.const 4
        i32.ge_u
        if  ;; label = @3
          local.get 0
          i32.const 2147483644
          i32.and
          local.set 4
          i32.const 0
          local.set 9
          loop  ;; label = @4
            local.get 1
            local.get 9
            i32.const 2
            i32.shl
            i32.add
            local.tee 2
            v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
            v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
            local.get 2
            v128.load align=4
            f32x4.neg
            local.tee 13
            f32x4.extract_lane 0
            call $via_image_encode_to_bytes_404
            f32x4.splat
            local.get 13
            f32x4.extract_lane 1
            call $via_image_encode_to_bytes_404
            f32x4.replace_lane 1
            local.get 13
            f32x4.extract_lane 2
            call $via_image_encode_to_bytes_404
            f32x4.replace_lane 2
            local.get 13
            f32x4.extract_lane 3
            call $via_image_encode_to_bytes_404
            f32x4.replace_lane 3
            f32x4.add
            f32x4.div
            v128.store align=4
            local.get 9
            i32.const 4
            i32.add
            local.tee 9
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 0
          local.get 4
          i32.eq
          br_if 2 (;@1;)
        end
        loop  ;; label = @3
          local.get 1
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          local.tee 2
          f32.const 0x1p+0 (;=1;)
          local.get 2
          f32.load
          f32.neg
          call $via_image_encode_to_bytes_404
          f32.const 0x1p+0 (;=1;)
          f32.add
          f32.div
          f32.store
          local.get 4
          i32.const 1
          i32.add
          local.tee 4
          local.get 0
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      i32.const 0
      call $fn_214
    end
    i32.const 0
    local.set 4
    i32.const 0
    call $fn_214
    local.get 7
    i32.load offset=8
    local.set 1
    local.get 8
    i32.const 0
    i32.store offset=36
    local.get 8
    i32.const 1821244
    i32.store offset=32
    local.get 8
    local.get 0
    i32.store offset=44
    local.get 8
    local.get 1
    local.get 0
    i32.const 3
    i32.shl
    i32.add
    i32.store offset=40
    local.get 0
    i32.const 0
    i32.le_s
    local.tee 2
    i32.eqz
    if  ;; label = @1
      loop  ;; label = @2
        local.get 8
        i32.const 32
        i32.add
        local.get 4
        local.get 8
        i32.load offset=32
        i32.load offset=12
        call_indirect (type 32)
        local.set 11
        local.get 8
        i32.load offset=40
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        local.get 11
        call $fn_5997
        f32.store
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 8
        i32.load offset=44
        i32.lt_s
        br_if 0 (;@2;)
      end
      local.get 8
      i32.load offset=36
      local.set 4
    end
    local.get 8
    i32.const 1821244
    i32.store offset=32
    local.get 4
    call $fn_214
    local.get 0
    i32.const 3
    i32.mul
    local.set 1
    block  ;; label = @1
      local.get 2
      br_if 0 (;@1;)
      local.get 7
      i32.load offset=8
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.set 2
      i32.const 0
      local.set 4
      local.get 0
      i32.const 4
      i32.ge_u
      if  ;; label = @2
        local.get 0
        i32.const 2147483644
        i32.and
        local.set 4
        i32.const 0
        local.set 9
        loop  ;; label = @3
          local.get 2
          local.get 9
          i32.const 2
          i32.shl
          i32.add
          local.tee 3
          v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
          v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
          local.get 3
          v128.load align=4
          f32x4.neg
          local.tee 13
          f32x4.extract_lane 0
          call $via_image_encode_to_bytes_404
          f32x4.splat
          local.get 13
          f32x4.extract_lane 1
          call $via_image_encode_to_bytes_404
          f32x4.replace_lane 1
          local.get 13
          f32x4.extract_lane 2
          call $via_image_encode_to_bytes_404
          f32x4.replace_lane 2
          local.get 13
          f32x4.extract_lane 3
          call $via_image_encode_to_bytes_404
          f32x4.replace_lane 3
          f32x4.add
          f32x4.div
          v128.store align=4
          local.get 9
          i32.const 4
          i32.add
          local.tee 9
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 0
        local.get 4
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 2
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        local.tee 3
        f32.const 0x1p+0 (;=1;)
        local.get 3
        f32.load
        f32.neg
        call $via_image_encode_to_bytes_404
        f32.const 0x1p+0 (;=1;)
        f32.add
        f32.div
        f32.store
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 0
        i32.ne
        br_if 0 (;@2;)
      end
    end
    i32.const 0
    local.set 3
    i32.const 0
    call $fn_214
    local.get 7
    i32.load offset=8
    local.set 2
    local.get 8
    i32.const 0
    i32.store offset=36
    local.get 8
    i32.const 1821244
    i32.store offset=32
    local.get 8
    local.get 0
    i32.store offset=44
    local.get 8
    local.get 2
    local.get 0
    i32.const 2
    i32.shl
    i32.add
    i32.store offset=40
    local.get 6
    local.get 6
    i32.load
    i32.load offset=8
    call_indirect (type 1)
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      i32.const 0
      local.set 4
      loop  ;; label = @2
        local.get 8
        i32.const 32
        i32.add
        local.get 4
        local.get 8
        i32.load offset=32
        i32.load offset=12
        call_indirect (type 32)
        local.set 11
        local.get 6
        i32.load offset=8
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        local.tee 2
        local.get 11
        local.get 2
        f32.load
        f32.mul
        f32.store
        local.get 6
        local.get 6
        i32.load
        i32.load offset=8
        call_indirect (type 1)
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        i32.gt_s
        br_if 0 (;@2;)
      end
    end
    local.get 7
    i32.load offset=8
    local.set 2
    local.get 8
    local.get 0
    i32.store offset=28
    local.get 8
    local.get 2
    i32.store offset=24
    local.get 8
    i32.const 0
    i32.store offset=20
    local.get 8
    i32.const 1821244
    i32.store offset=16
    local.get 8
    local.get 0
    i32.store offset=12
    local.get 8
    local.get 2
    local.get 0
    i32.const 3
    i32.shl
    i32.add
    i32.store offset=8
    local.get 8
    i32.const 0
    i32.store offset=4
    local.get 8
    i32.const 1821244
    i32.store
    local.get 6
    local.get 6
    i32.load
    i32.load offset=8
    call_indirect (type 1)
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      i32.const 0
      local.set 4
      loop  ;; label = @2
        local.get 8
        i32.const 16
        i32.add
        local.get 4
        local.get 8
        i32.load offset=16
        i32.load offset=12
        call_indirect (type 32)
        local.set 11
        local.get 8
        local.get 4
        local.get 8
        i32.load
        i32.load offset=12
        call_indirect (type 32)
        local.set 12
        local.get 6
        i32.load offset=8
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        local.tee 2
        local.get 11
        local.get 12
        f32.mul
        local.get 2
        f32.load
        f32.add
        f32.store
        local.get 6
        local.get 6
        i32.load
        i32.load offset=8
        call_indirect (type 1)
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        i32.gt_s
        br_if 0 (;@2;)
      end
      local.get 8
      i32.load offset=4
      local.set 3
    end
    local.get 8
    i32.const 1821244
    i32.store
    local.get 3
    call $fn_214
    local.get 8
    i32.const 1821244
    i32.store offset=16
    local.get 8
    i32.load offset=20
    call $fn_214
    local.get 8
    i32.const 1821244
    i32.store offset=32
    local.get 8
    i32.load offset=36
    call $fn_214
    local.get 5
    i32.load offset=12
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      i32.const 0
      local.set 4
      loop  ;; label = @2
        local.get 6
        local.get 4
        local.get 6
        i32.load
        i32.load offset=12
        call_indirect (type 32)
        local.set 11
        local.get 5
        i32.load offset=8
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        local.get 11
        call $fn_5997
        f32.store
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 5
        i32.load offset=12
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 7
    i32.load offset=8
    local.set 2
    local.get 8
    local.get 0
    i32.store offset=44
    i32.const 0
    local.set 4
    local.get 8
    i32.const 0
    i32.store offset=36
    local.get 8
    local.get 2
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    i32.store offset=40
    local.get 8
    i32.const 1821244
    i32.store offset=32
    local.get 5
    local.get 5
    i32.load
    i32.load offset=8
    call_indirect (type 1)
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        local.get 8
        i32.const 32
        i32.add
        local.get 4
        local.get 8
        i32.load offset=32
        i32.load offset=12
        call_indirect (type 32)
        local.set 11
        local.get 5
        i32.load offset=8
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        local.tee 0
        local.get 11
        local.get 0
        f32.load
        f32.mul
        f32.store
        local.get 5
        local.get 5
        i32.load
        i32.load offset=8
        call_indirect (type 1)
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        i32.gt_s
        br_if 0 (;@2;)
      end
      local.get 8
      i32.load offset=36
      local.set 4
    end
    local.get 8
    i32.const 1821244
    i32.store offset=32
    local.get 4
    call $fn_214
    local.get 8
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 2412
  ;; Public source: u_getIntPropertyValue | third_party/externals/icu/source/common/uprops.cpp | match: likely
  ;; Initial table slot: 4396
  (func $fn_2412 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 1
    i32.const 4095
    i32.le_s
    if  ;; label = @1
      local.get 1
      i32.const 75
      i32.gt_u
      if  ;; label = @2
        i32.const 0
        return
      end
      local.get 1
      i32.const 12
      i32.mul
      i32.const 1819248
      i32.add
      local.tee 2
      local.get 0
      local.get 1
      local.get 2
      i32.load offset=8
      call_indirect (type 5)
      return
    end
    local.get 1
    i32.const 4122
    i32.le_u
    if  ;; label = @1
      local.get 1
      i32.const 20
      i32.mul
      i32.const 1738240
      i32.add
      local.tee 2
      local.get 0
      local.get 1
      local.get 2
      i32.load offset=12
      call_indirect (type 5)
      return
    end
    local.get 1
    i32.const 8192
    i32.ne
    if  ;; label = @1
      i32.const 0
      return
    end
    i32.const 1
    local.get 0
    call $fn_1717
    i32.shl)
  ;; Function 2413
  ;; Public source: icu::Norm2AllModes::createNFCInstance(UErrorCode&) | third_party/externals/icu/source/common/normalizer2.cpp | match: exact
  (func $fn_2413 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load
    i32.const 0
    i32.le_s
    if  ;; label = @1
      i32.const 56
      call $fn_228
      local.tee 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 7
        i32.store
        i32.const 0
        return
      end
      local.get 1
      i64.const 0
      i64.store offset=44 align=4
      local.get 1
      i32.const 0
      i32.store offset=32
      local.get 1
      i32.const 1818552
      i32.store
      local.get 1
      i32.const 0
      i32.store offset=52
      local.get 1
      i32.const 600624
      i32.const 1818576
      i32.const 600720
      i32.const 616560
      call $fn_2419
      local.get 0
      i32.load
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=4
        call_indirect (type 0)
        i32.const 0
        return
      end
      i32.const 44
      call $fn_228
      local.tee 2
      if  ;; label = @2
        local.get 2
        local.get 1
        i32.store offset=8
        local.get 2
        local.get 1
        i32.store
        local.get 2
        local.get 1
        i32.store offset=20
        local.get 2
        i32.const 0
        i32.store8 offset=12
        local.get 2
        local.get 1
        i32.store offset=28
        local.get 2
        local.get 1
        i32.store offset=36
        local.get 2
        i32.const 1
        i32.store8 offset=40
        local.get 2
        i32.const 1818756
        i32.store offset=4
        local.get 2
        i32.const 1818648
        i32.store offset=16
        local.get 2
        i32.const 1818864
        i32.store offset=24
        local.get 2
        i32.const 1818756
        i32.store offset=32
        local.get 2
        return
      end
      local.get 0
      i32.const 7
      i32.store
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    i32.const 0)
  ;; Function 2414
  ;; Public source: GrGLSLUniformHandler::addInputSampler(skgpu::Swizzle const&, char const*) | src/gpu/ganesh/GrSPIRVUniformHandler.cpp (shared by several files) | match: exact
  ;; Initial table slot: 4009, 8827, 9333, 9337
  (func $fn_2414 (type 5) (param i32 i32 i32) (result i32)
    i32.const -1)
  ;; Function 2415
  ;; Public source: icu::Normalizer2Impl::makeFCD(char16_t const*, char16_t const*, icu::ReorderingBuffer*, UErrorCode&) const | third_party/externals/icu/source/common/normalizer2impl.cpp | match: likely
  (func $fn_2415 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        if  ;; label = @3
          local.get 1
          local.set 7
          br 1 (;@2;)
        end
        local.get 0
        i32.load16_u offset=8
        local.set 5
        local.get 1
        local.set 6
        loop  ;; label = @3
          local.get 6
          local.tee 7
          i32.load16_u
          local.tee 2
          if  ;; label = @4
            local.get 6
            i32.const 2
            i32.add
            local.set 6
            local.get 2
            local.get 5
            i32.lt_u
            br_if 1 (;@3;)
          end
        end
        block  ;; label = @3
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          local.get 7
          i32.eq
          br_if 0 (;@3;)
          local.get 3
          local.get 1
          local.get 7
          local.get 4
          call $fn_682
          drop
        end
        local.get 4
        i32.load
        i32.const 0
        i32.gt_s
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 1
          local.get 7
          i32.ge_u
          br_if 0 (;@3;)
          local.get 7
          i32.const 2
          i32.sub
          local.tee 6
          i32.load16_u
          local.tee 5
          local.get 0
          i32.load16_u offset=4
          i32.lt_u
          if  ;; label = @4
            local.get 7
            local.set 1
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=40
          local.get 5
          i32.const 8
          i32.shr_u
          i32.add
          i32.load8_u
          local.tee 2
          i32.eqz
          if  ;; label = @4
            local.get 7
            local.set 1
            br 1 (;@3;)
          end
          local.get 7
          local.set 1
          i32.const 1
          local.get 5
          i32.const 5
          i32.shr_u
          i32.const 7
          i32.and
          i32.shl
          local.get 2
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          local.get 7
          local.get 0
          local.get 5
          call $fn_1101
          local.tee 8
          i32.const 1
          i32.gt_u
          select
          local.set 1
        end
        local.get 7
        i32.const 0
        call $fn_1108
        local.set 2
      end
      local.get 2
      local.get 7
      i32.eq
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 7
        local.set 6
        block  ;; label = @3
          loop  ;; label = @4
            block (result i32)  ;; label = @5
              local.get 6
              i32.load16_u
              local.tee 9
              local.get 0
              i32.load16_u offset=8
              i32.lt_u
              if  ;; label = @6
                local.get 9
                i32.const -1
                i32.xor
                local.set 8
                local.get 6
                i32.const 2
                i32.add
                br 1 (;@5;)
              end
              block  ;; label = @6
                local.get 0
                i32.load offset=40
                local.get 9
                i32.const 8
                i32.shr_u
                i32.add
                i32.load8_u
                local.tee 5
                if  ;; label = @7
                  i32.const 1
                  local.get 9
                  i32.const 5
                  i32.shr_u
                  i32.const 7
                  i32.and
                  i32.shl
                  local.get 5
                  i32.and
                  br_if 1 (;@6;)
                end
                i32.const 0
                local.set 8
                local.get 6
                i32.const 2
                i32.add
                br 1 (;@5;)
              end
              block  ;; label = @6
                local.get 9
                i32.const 64512
                i32.and
                i32.const 55296
                i32.ne
                br_if 0 (;@6;)
                local.get 6
                i32.const 2
                i32.add
                local.get 2
                i32.eq
                br_if 0 (;@6;)
                local.get 6
                i32.load16_u offset=2
                local.tee 5
                i32.const 64512
                i32.and
                i32.const 56320
                i32.ne
                br_if 0 (;@6;)
                local.get 9
                i32.const 10
                i32.shl
                local.get 5
                i32.add
                i32.const 56613888
                i32.sub
                local.set 9
              end
              local.get 0
              local.get 9
              call $fn_1101
              local.tee 5
              i32.const 255
              i32.gt_u
              br_if 2 (;@3;)
              local.get 5
              local.set 8
              local.get 6
              i32.const 2
              i32.const 4
              local.get 9
              i32.const 65536
              i32.lt_u
              select
              i32.add
            end
            local.tee 6
            local.get 2
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          i32.eqz
          if  ;; label = @4
            local.get 6
            return
          end
          local.get 6
          local.get 7
          i32.eq
          if  ;; label = @4
            local.get 6
            return
          end
          local.get 3
          local.get 7
          local.get 6
          local.get 4
          call $fn_682
          drop
          local.get 6
          return
        end
        block (result i32)  ;; label = @3
          local.get 7
          local.get 6
          local.get 7
          i32.eq
          br_if 0 (;@3;)
          drop
          block  ;; label = @4
            local.get 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            local.get 7
            local.get 6
            local.get 4
            call $fn_682
            br_if 0 (;@4;)
            local.get 6
            return
          end
          block (result i32)  ;; label = @4
            local.get 8
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 8
              i32.const -1
              i32.xor
              local.set 7
              i32.const 0
              local.set 8
              local.get 6
              local.tee 1
              local.get 7
              local.get 0
              i32.load16_u offset=4
              i32.lt_u
              br_if 2 (;@3;)
              drop
              local.get 6
              i32.const -2
              i32.const 0
              local.get 0
              local.get 7
              call $fn_1101
              local.tee 8
              i32.const 1
              i32.gt_u
              select
              i32.add
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 6
              i32.const 2
              i32.sub
              local.tee 1
              i32.load16_u
              local.tee 11
              i32.const 64512
              i32.and
              i32.const 56320
              i32.ne
              br_if 0 (;@5;)
              local.get 1
              local.get 7
              i32.le_u
              br_if 0 (;@5;)
              local.get 6
              i32.const 4
              i32.sub
              local.tee 7
              i32.load16_u
              local.tee 10
              i32.const 64512
              i32.and
              i32.const 55296
              i32.ne
              br_if 0 (;@5;)
              local.get 0
              local.get 11
              local.get 10
              i32.const 10
              i32.shl
              i32.add
              i32.const 56613888
              i32.sub
              call $fn_1101
              local.set 8
              local.get 7
              local.set 1
            end
            local.get 1
            local.get 6
            local.get 8
            i32.const 1
            i32.gt_u
            select
          end
          local.set 1
          local.get 6
        end
        local.set 10
        local.get 6
        i32.const 2
        i32.const 4
        local.get 9
        i32.const 65536
        i32.lt_u
        select
        i32.add
        local.set 7
        block  ;; label = @3
          local.get 8
          i32.const 255
          i32.and
          local.get 5
          i32.const 8
          i32.shr_u
          i32.le_u
          if  ;; label = @4
            local.get 1
            local.get 7
            local.get 5
            i32.const 254
            i32.and
            select
            local.set 1
            local.get 3
            i32.eqz
            if  ;; label = @5
              local.get 5
              local.set 8
              br 2 (;@3;)
            end
            local.get 5
            local.set 8
            block (result i32)  ;; label = @5
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 5
              i32.const 1
              i32.const 2
              local.get 9
              local.tee 6
              i32.const 65536
              i32.lt_u
              select
              local.tee 12
              i32.lt_s
              if (result i32)  ;; label = @6
                local.get 3
                i32.load offset=12
                local.set 14
                local.get 3
                i32.load offset=4
                local.get 3
                i32.load offset=16
                local.get 3
                i32.load offset=8
                local.tee 11
                i32.sub
                local.tee 10
                i32.const 1
                i32.shr_s
                local.tee 13
                call $fn_820
                local.get 3
                local.get 3
                i32.load offset=4
                local.tee 5
                i32.const 256
                local.get 12
                local.get 13
                i32.add
                local.tee 9
                i32.const 58
                local.get 5
                i32.load offset=12
                i32.const 1
                i32.shl
                local.get 5
                i32.load16_u offset=4
                i32.const 2
                i32.and
                select
                local.tee 5
                local.get 5
                local.get 9
                i32.lt_s
                select
                local.tee 5
                local.get 5
                i32.const 256
                i32.le_s
                select
                call $fn_958
                local.tee 5
                i32.store offset=8
                local.get 5
                i32.eqz
                if  ;; label = @7
                  local.get 4
                  i32.const 7
                  i32.store
                  i32.const 0
                  br 2 (;@5;)
                end
                local.get 3
                local.get 5
                local.get 10
                i32.add
                i32.store offset=16
                local.get 3
                local.get 5
                local.get 14
                local.get 11
                i32.sub
                i32.add
                i32.store offset=12
                i32.const 29
                local.get 3
                i32.load offset=4
                local.tee 5
                i32.load offset=12
                local.get 5
                i32.load8_u offset=4
                i32.const 2
                i32.and
                select
                local.get 13
                i32.sub
              else
                local.get 5
              end
              local.get 12
              i32.sub
              i32.store offset=20
              block  ;; label = @6
                local.get 6
                i32.const 65535
                i32.le_u
                if  ;; label = @7
                  local.get 3
                  local.get 3
                  i32.load offset=16
                  local.tee 5
                  i32.const 2
                  i32.add
                  local.tee 9
                  i32.store offset=16
                  local.get 5
                  local.get 6
                  i32.store16
                  br 1 (;@6;)
                end
                local.get 3
                i32.load offset=16
                local.tee 5
                local.get 6
                i32.const 1023
                i32.and
                i32.const 56320
                i32.or
                i32.store16 offset=2
                local.get 5
                local.get 6
                i32.const 10
                i32.shr_u
                i32.const 10304
                i32.sub
                i32.store16
                local.get 3
                local.get 5
                i32.const 4
                i32.add
                local.tee 9
                i32.store offset=16
              end
              local.get 3
              local.get 9
              i32.store offset=12
              local.get 3
              i32.const 0
              i32.store8 offset=24
              i32.const 1
            end
            i32.eqz
            br_if 3 (;@1;)
            br 1 (;@3;)
          end
          local.get 3
          i32.eqz
          if  ;; label = @4
            local.get 1
            return
          end
          block (result i32)  ;; label = @4
            local.get 10
            local.get 1
            i32.sub
            local.tee 8
            local.get 3
            i32.load offset=16
            local.tee 5
            local.get 3
            i32.load offset=8
            local.tee 6
            i32.sub
            i32.lt_s
            if  ;; label = @5
              local.get 3
              local.get 5
              local.get 8
              i32.sub
              local.tee 6
              i32.store offset=16
              local.get 3
              i32.load offset=20
              local.get 8
              i32.const 1
              i32.shr_s
              i32.add
              br 1 (;@4;)
            end
            local.get 3
            local.get 6
            i32.store offset=16
            i32.const 29
            local.get 3
            i32.load offset=4
            local.tee 5
            i32.load offset=12
            local.get 5
            i32.load8_u offset=4
            i32.const 2
            i32.and
            select
          end
          local.set 5
          i32.const 0
          local.set 8
          local.get 3
          i32.const 0
          i32.store8 offset=24
          local.get 3
          local.get 5
          i32.store offset=20
          local.get 3
          local.get 6
          i32.store offset=12
          local.get 0
          local.get 1
          local.get 0
          local.get 7
          local.get 2
          call $fn_4944
          local.tee 1
          i32.const 0
          i32.const 0
          local.get 3
          local.get 4
          call $fn_3196
          drop
          local.get 1
          local.set 7
          local.get 4
          i32.load
          i32.const 0
          i32.gt_s
          br_if 2 (;@1;)
        end
        local.get 2
        local.get 7
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 7)
  ;; Function 2416
  ;; Public source: icu::Normalizer2Impl::hasCompBoundaryBefore(unsigned char const*, unsigned char const*) const | third_party/externals/icu/source/common/normalizer2impl.cpp | match: exact
  (func $fn_2416 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    i32.const 1
    local.set 5
    block  ;; label = @1
      local.get 1
      local.get 2
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      i32.load8_s
      local.tee 4
      i32.const 255
      i32.and
      local.set 3
      block  ;; label = @2
        local.get 4
        i32.const 0
        i32.ge_s
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 1
          i32.const 1
          i32.add
          local.get 2
          i32.eq
          br_if 0 (;@3;)
          local.get 4
          i32.const -32
          i32.ge_u
          if  ;; label = @4
            local.get 4
            i32.const -17
            i32.le_u
            if  ;; label = @5
              local.get 3
              i32.const 15
              i32.and
              local.tee 3
              i32.const 106686
              i32.add
              i32.load8_u
              local.get 1
              i32.load8_u offset=1
              local.tee 4
              i32.const 5
              i32.shr_u
              i32.shr_u
              i32.const 1
              i32.and
              i32.eqz
              br_if 2 (;@3;)
              local.get 1
              i32.const 2
              i32.add
              local.get 2
              i32.eq
              br_if 2 (;@3;)
              local.get 1
              i32.load8_u offset=2
              i32.const -128
              i32.xor
              i32.const 255
              i32.and
              local.tee 1
              i32.const 63
              i32.gt_u
              br_if 2 (;@3;)
              local.get 0
              i32.load offset=32
              i32.load
              local.get 3
              i32.const 7
              i32.shl
              i32.add
              local.get 4
              i32.const 63
              i32.and
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u
              local.get 1
              i32.add
              local.set 3
              br 3 (;@2;)
            end
            local.get 4
            i32.const -12
            i32.gt_u
            br_if 1 (;@3;)
            local.get 1
            i32.load8_u offset=1
            local.tee 4
            i32.const 4
            i32.shr_u
            i32.const 600572
            i32.add
            i32.load8_s
            local.get 3
            i32.const 240
            i32.sub
            local.tee 3
            i32.shr_u
            i32.const 1
            i32.and
            i32.eqz
            br_if 1 (;@3;)
            local.get 1
            i32.const 2
            i32.add
            local.get 2
            i32.eq
            br_if 1 (;@3;)
            local.get 1
            i32.load8_u offset=2
            i32.const -128
            i32.xor
            local.tee 6
            i32.const 255
            i32.and
            i32.const 63
            i32.gt_u
            br_if 1 (;@3;)
            local.get 1
            i32.const 3
            i32.add
            local.get 2
            i32.eq
            br_if 1 (;@3;)
            local.get 1
            i32.load8_u offset=3
            i32.const -128
            i32.xor
            local.tee 2
            i32.const 255
            i32.and
            i32.const 63
            i32.gt_u
            br_if 1 (;@3;)
            local.get 4
            i32.const 63
            i32.and
            local.get 3
            i32.const 6
            i32.shl
            i32.or
            local.tee 3
            local.get 0
            i32.load offset=32
            local.tee 1
            i32.load16_u offset=20
            i32.ge_u
            if  ;; label = @5
              local.get 1
              i32.load offset=12
              i32.const 2
              i32.sub
              local.set 3
              br 3 (;@2;)
            end
            local.get 1
            local.get 3
            local.get 6
            i32.const 255
            i32.and
            local.get 2
            i32.const 255
            i32.and
            call $fn_2004
            local.set 3
            br 2 (;@2;)
          end
          local.get 4
          i32.const -62
          i32.lt_u
          br_if 0 (;@3;)
          local.get 1
          i32.load8_u offset=1
          i32.const -128
          i32.xor
          i32.const 255
          i32.and
          local.tee 1
          i32.const 63
          i32.gt_u
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=32
          i32.load
          local.get 3
          i32.const 31
          i32.and
          i32.const 1
          i32.shl
          i32.add
          i32.load16_u
          local.get 1
          i32.add
          local.set 3
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=32
        i32.load offset=12
        i32.const 1
        i32.sub
        local.set 3
      end
      local.get 0
      i32.load offset=32
      i32.load offset=4
      local.get 3
      i32.const 1
      i32.shl
      i32.add
      i32.load16_u
      local.tee 1
      local.get 0
      i32.load16_u offset=18
      i32.lt_u
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load16_u offset=26
      i32.lt_u
      local.get 0
      i32.load16_u offset=22
      local.get 1
      i32.le_u
      i32.and
      local.set 5
    end
    local.get 5)
  ;; Function 2417
  ;; Public source: icu::Normalizer2Impl::decomposeShort(unsigned char const*, unsigned char const*, icu::Normalizer2Impl::StopAt, signed char, icu::ReorderingBuffer&, UErrorCode&) const | third_party/externals/icu/source/common/normalizer2impl.cpp | match: close
  (func $fn_2417 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 13
    global.set 0
    block  ;; label = @1
      local.get 6
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.ge_u
      if  ;; label = @2
        local.get 1
        local.set 8
        br 1 (;@1;)
      end
      local.get 13
      i32.const 14
      i32.add
      local.set 14
      local.get 13
      i32.const 16
      i32.add
      local.set 15
      local.get 1
      local.set 8
      loop  ;; label = @2
        local.get 8
        i32.const 1
        i32.add
        local.set 11
        local.get 8
        i32.load8_s
        local.tee 1
        i32.const 255
        i32.and
        local.set 7
        block  ;; label = @3
          local.get 1
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            local.get 11
            local.set 9
            br 1 (;@3;)
          end
          block  ;; label = @4
            local.get 11
            local.tee 9
            local.get 2
            i32.eq
            br_if 0 (;@4;)
            local.get 1
            i32.const -32
            i32.ge_u
            if  ;; label = @5
              local.get 1
              i32.const -17
              i32.le_u
              if  ;; label = @6
                local.get 7
                i32.const 15
                i32.and
                local.tee 1
                i32.const 106686
                i32.add
                i32.load8_u
                local.get 9
                i32.load8_u
                local.tee 7
                i32.const 5
                i32.shr_u
                i32.shr_u
                i32.const 1
                i32.and
                i32.eqz
                br_if 2 (;@4;)
                local.get 8
                i32.const 2
                i32.add
                local.tee 9
                local.get 2
                i32.eq
                br_if 2 (;@4;)
                local.get 9
                i32.load8_u
                i32.const -128
                i32.xor
                i32.const 255
                i32.and
                local.tee 10
                i32.const 63
                i32.gt_u
                br_if 2 (;@4;)
                local.get 0
                i32.load offset=32
                i32.load
                local.get 1
                i32.const 7
                i32.shl
                i32.add
                local.get 7
                i32.const 63
                i32.and
                i32.const 1
                i32.shl
                i32.add
                i32.load16_u
                local.get 10
                i32.add
                local.set 7
                local.get 9
                i32.const 1
                i32.add
                local.set 9
                br 3 (;@3;)
              end
              local.get 1
              i32.const -12
              i32.gt_u
              br_if 1 (;@4;)
              local.get 9
              i32.load8_u
              local.tee 1
              i32.const 4
              i32.shr_u
              i32.const 600572
              i32.add
              i32.load8_s
              local.get 7
              i32.const 240
              i32.sub
              local.tee 7
              i32.shr_u
              i32.const 1
              i32.and
              i32.eqz
              br_if 1 (;@4;)
              local.get 8
              i32.const 2
              i32.add
              local.tee 9
              local.get 2
              i32.eq
              br_if 1 (;@4;)
              local.get 9
              i32.load8_u
              i32.const -128
              i32.xor
              i32.const 255
              i32.and
              local.tee 10
              i32.const 63
              i32.gt_u
              br_if 1 (;@4;)
              local.get 8
              i32.const 3
              i32.add
              local.tee 9
              local.get 2
              i32.eq
              br_if 1 (;@4;)
              local.get 9
              i32.load8_u
              i32.const -128
              i32.xor
              i32.const 255
              i32.and
              local.tee 12
              i32.const 63
              i32.gt_u
              br_if 1 (;@4;)
              local.get 1
              i32.const 63
              i32.and
              local.get 7
              i32.const 6
              i32.shl
              i32.or
              local.tee 7
              local.get 0
              i32.load offset=32
              local.tee 1
              i32.load16_u offset=20
              i32.ge_u
              if  ;; label = @6
                local.get 1
                i32.load offset=12
                i32.const 2
                i32.sub
                local.set 7
                local.get 9
                i32.const 1
                i32.add
                local.set 9
                br 3 (;@3;)
              end
              local.get 1
              local.get 7
              local.get 10
              local.get 12
              call $fn_2004
              local.set 7
              local.get 9
              i32.const 1
              i32.add
              local.set 9
              br 2 (;@3;)
            end
            local.get 1
            i32.const -62
            i32.lt_u
            br_if 0 (;@4;)
            local.get 9
            i32.load8_u
            i32.const -128
            i32.xor
            i32.const 255
            i32.and
            local.tee 1
            i32.const 63
            i32.gt_u
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=32
            i32.load
            local.get 7
            i32.const 31
            i32.and
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            local.get 1
            i32.add
            local.set 7
            local.get 9
            i32.const 1
            i32.add
            local.set 9
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=32
          i32.load offset=12
          i32.const 1
          i32.sub
          local.set 7
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 0
                      i32.load offset=32
                      local.tee 10
                      i32.load offset=4
                      local.tee 12
                      local.get 7
                      i32.const 1
                      i32.shl
                      i32.add
                      i32.load16_u
                      local.tee 1
                      local.get 0
                      i32.load16_u offset=22
                      i32.ge_u
                      if  ;; label = @10
                        local.get 0
                        i32.load16_u offset=30
                        local.get 1
                        i32.le_u
                        if  ;; label = @11
                          local.get 3
                          i32.const 1
                          i32.ne
                          local.tee 10
                          local.get 1
                          i32.const 1
                          i32.shr_u
                          i32.const 0
                          local.get 1
                          i32.const 64511
                          i32.gt_u
                          select
                          local.tee 7
                          i32.const 255
                          i32.and
                          i32.or
                          i32.eqz
                          br_if 10 (;@1;)
                          local.get 8
                          i32.load8_u
                          local.set 1
                          block (result i32)  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      local.get 8
                                      i32.const -1
                                      i32.xor
                                      local.get 9
                                      i32.add
                                      br_table 3 (;@14;) 0 (;@17;) 1 (;@16;) 2 (;@15;) 9 (;@8;)
                                    end
                                    local.get 11
                                    i32.load8_u
                                    i32.const 63
                                    i32.and
                                    local.get 1
                                    i32.const 31
                                    i32.and
                                    i32.const 6
                                    i32.shl
                                    i32.or
                                    local.set 1
                                    br 2 (;@14;)
                                  end
                                  local.get 8
                                  i32.load8_u offset=2
                                  i32.const 63
                                  i32.and
                                  local.get 1
                                  i32.const 12
                                  i32.shl
                                  i32.const 61440
                                  i32.and
                                  local.get 8
                                  i32.load8_u offset=1
                                  i32.const 63
                                  i32.and
                                  i32.const 6
                                  i32.shl
                                  i32.or
                                  i32.or
                                  local.set 1
                                  br 1 (;@14;)
                                end
                                local.get 8
                                i32.load8_u offset=1
                                i32.const 63
                                i32.and
                                i32.const 12
                                i32.shl
                                local.get 1
                                i32.const 7
                                i32.and
                                i32.const 18
                                i32.shl
                                i32.or
                                local.tee 11
                                local.get 8
                                i32.load8_u offset=3
                                i32.const 63
                                i32.and
                                local.get 8
                                i32.load8_u offset=2
                                i32.const 63
                                i32.and
                                i32.const 6
                                i32.shl
                                i32.or
                                i32.or
                                local.set 1
                                local.get 11
                                i32.const 65535
                                i32.gt_u
                                br_if 1 (;@13;)
                              end
                              local.get 5
                              local.get 1
                              local.get 7
                              i32.const 255
                              i32.and
                              local.get 6
                              call $fn_1102
                              br 1 (;@12;)
                            end
                            local.get 5
                            local.get 1
                            local.get 7
                            i32.const 255
                            i32.and
                            local.get 6
                            call $fn_1704
                          end
                          i32.eqz
                          if  ;; label = @12
                            i32.const 0
                            local.set 8
                            br 11 (;@1;)
                          end
                          local.get 10
                          br_if 8 (;@3;)
                          local.get 5
                          i32.load8_u offset=24
                          i32.const 2
                          i32.ge_u
                          br_if 8 (;@3;)
                          local.get 9
                          local.set 8
                          br 10 (;@1;)
                        end
                        i32.const -1
                        local.set 7
                        local.get 1
                        local.get 0
                        i32.load16_u offset=26
                        i32.ge_u
                        br_if 1 (;@9;)
                        local.get 3
                        br_if 9 (;@1;)
                        local.get 8
                        i32.load8_u
                        local.set 7
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 8
                                i32.const -1
                                i32.xor
                                local.get 9
                                i32.add
                                br_table 3 (;@11;) 2 (;@12;) 0 (;@14;) 1 (;@13;) 6 (;@8;)
                              end
                              local.get 8
                              i32.load8_u offset=2
                              i32.const 63
                              i32.and
                              local.get 7
                              i32.const 12
                              i32.shl
                              i32.const 61440
                              i32.and
                              local.get 8
                              i32.load8_u offset=1
                              i32.const 63
                              i32.and
                              i32.const 6
                              i32.shl
                              i32.or
                              i32.or
                              local.set 7
                              br 2 (;@11;)
                            end
                            local.get 8
                            i32.load8_u offset=3
                            i32.const 63
                            i32.and
                            local.get 8
                            i32.load8_u offset=1
                            i32.const 63
                            i32.and
                            i32.const 12
                            i32.shl
                            local.get 7
                            i32.const 7
                            i32.and
                            i32.const 18
                            i32.shl
                            i32.or
                            local.get 8
                            i32.load8_u offset=2
                            i32.const 63
                            i32.and
                            i32.const 6
                            i32.shl
                            i32.or
                            i32.or
                            local.set 7
                            br 1 (;@11;)
                          end
                          local.get 11
                          i32.load8_u
                          i32.const 63
                          i32.and
                          local.get 7
                          i32.const 31
                          i32.and
                          i32.const 6
                          i32.shl
                          i32.or
                          local.set 7
                        end
                        local.get 12
                        block (result i32)  ;; label = @11
                          local.get 7
                          local.get 1
                          i32.const 3
                          i32.shr_u
                          i32.add
                          local.get 0
                          i32.load16_u offset=24
                          i32.sub
                          local.tee 7
                          i32.const 65535
                          i32.le_u
                          if  ;; label = @12
                            local.get 10
                            i32.load
                            local.get 7
                            i32.const 5
                            i32.shr_u
                            i32.const 134217726
                            i32.and
                            i32.add
                            i32.load16_u
                            local.get 7
                            i32.const 63
                            i32.and
                            i32.add
                            br 1 (;@11;)
                          end
                          local.get 7
                          i32.const 1114111
                          i32.le_u
                          if  ;; label = @12
                            local.get 10
                            i32.load offset=16
                            local.get 7
                            i32.le_s
                            if  ;; label = @13
                              local.get 10
                              i32.load offset=12
                              i32.const 2
                              i32.sub
                              br 2 (;@11;)
                            end
                            local.get 10
                            local.get 7
                            call $fn_359
                            br 1 (;@11;)
                          end
                          local.get 10
                          i32.load offset=12
                          i32.const 1
                          i32.sub
                        end
                        i32.const 1
                        i32.shl
                        i32.add
                        i32.load16_u
                        local.set 1
                        br 1 (;@9;)
                      end
                      i32.const -1
                      local.set 7
                      local.get 3
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 1
                      local.get 0
                      i32.load16_u offset=18
                      i32.lt_u
                      br_if 8 (;@1;)
                    end
                    local.get 1
                    i32.const 65535
                    i32.and
                    local.tee 10
                    local.get 0
                    i32.load16_u offset=10
                    local.tee 12
                    i32.lt_u
                    if  ;; label = @9
                      block (result i32)  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 7
                            i32.const 0
                            i32.lt_s
                            if  ;; label = @13
                              local.get 8
                              i32.load8_u
                              local.set 7
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    local.get 8
                                    i32.const -1
                                    i32.xor
                                    local.get 9
                                    i32.add
                                    br_table 4 (;@12;) 0 (;@16;) 1 (;@15;) 2 (;@14;) 8 (;@8;)
                                  end
                                  local.get 5
                                  local.get 11
                                  i32.load8_u
                                  i32.const 63
                                  i32.and
                                  local.get 7
                                  i32.const 31
                                  i32.and
                                  i32.const 6
                                  i32.shl
                                  i32.or
                                  i32.const 0
                                  local.get 6
                                  call $fn_1102
                                  br 5 (;@10;)
                                end
                                local.get 5
                                local.get 8
                                i32.load8_u offset=2
                                i32.const 63
                                i32.and
                                local.get 7
                                i32.const 12
                                i32.shl
                                i32.const 61440
                                i32.and
                                local.get 8
                                i32.load8_u offset=1
                                i32.const 63
                                i32.and
                                i32.const 6
                                i32.shl
                                i32.or
                                i32.or
                                i32.const 0
                                local.get 6
                                call $fn_1102
                                br 4 (;@10;)
                              end
                              local.get 8
                              i32.load8_u offset=3
                              i32.const 63
                              i32.and
                              local.get 8
                              i32.load8_u offset=1
                              i32.const 63
                              i32.and
                              i32.const 12
                              i32.shl
                              local.get 7
                              i32.const 7
                              i32.and
                              i32.const 18
                              i32.shl
                              i32.or
                              local.get 8
                              i32.load8_u offset=2
                              i32.const 63
                              i32.and
                              i32.const 6
                              i32.shl
                              i32.or
                              i32.or
                              local.set 7
                            end
                            local.get 7
                            i32.const 65535
                            i32.gt_u
                            br_if 1 (;@11;)
                          end
                          local.get 5
                          local.get 7
                          i32.const 0
                          local.get 6
                          call $fn_1102
                          br 1 (;@10;)
                        end
                        local.get 5
                        local.get 7
                        i32.const 0
                        local.get 6
                        call $fn_1704
                      end
                      br_if 5 (;@4;)
                      i32.const 0
                      local.set 8
                      br 8 (;@1;)
                    end
                    local.get 10
                    local.get 12
                    i32.ne
                    if  ;; label = @9
                      local.get 10
                      local.get 0
                      i32.load16_u offset=12
                      i32.const 1
                      i32.or
                      i32.ne
                      br_if 4 (;@5;)
                    end
                    local.get 7
                    i32.const 0
                    i32.ge_s
                    br_if 2 (;@6;)
                    local.get 8
                    i32.load8_u
                    local.set 7
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 8
                        i32.const -1
                        i32.xor
                        local.get 9
                        i32.add
                        br_table 4 (;@6;) 3 (;@7;) 0 (;@10;) 1 (;@9;) 2 (;@8;)
                      end
                      local.get 8
                      i32.load8_u offset=2
                      i32.const 63
                      i32.and
                      local.get 7
                      i32.const 12
                      i32.shl
                      i32.const 61440
                      i32.and
                      local.get 8
                      i32.load8_u offset=1
                      i32.const 63
                      i32.and
                      i32.const 6
                      i32.shl
                      i32.or
                      i32.or
                      local.set 7
                      br 3 (;@6;)
                    end
                    local.get 8
                    i32.load8_u offset=3
                    i32.const 63
                    i32.and
                    local.get 8
                    i32.load8_u offset=1
                    i32.const 63
                    i32.and
                    i32.const 12
                    i32.shl
                    local.get 7
                    i32.const 7
                    i32.and
                    i32.const 18
                    i32.shl
                    i32.or
                    local.get 8
                    i32.load8_u offset=2
                    i32.const 63
                    i32.and
                    i32.const 6
                    i32.shl
                    i32.or
                    i32.or
                    local.set 7
                    br 2 (;@6;)
                  end
                  call $fn_225
                  unreachable
                end
                local.get 11
                i32.load8_u
                i32.const 63
                i32.and
                local.get 7
                i32.const 31
                i32.and
                i32.const 6
                i32.shl
                i32.or
                local.set 7
              end
              local.get 13
              local.get 7
              i32.const 44032
              i32.sub
              local.tee 8
              i32.const 588
              i32.div_s
              i32.const 4352
              i32.add
              i32.store16 offset=10
              local.get 13
              local.get 8
              i32.const 28
              i32.div_s
              local.tee 11
              i32.const 21
              i32.rem_s
              i32.const 4449
              i32.add
              i32.store16 offset=12
              local.get 14
              local.set 7
              local.get 5
              local.get 13
              i32.const 10
              i32.add
              local.get 8
              local.get 11
              i32.const 28
              i32.mul
              i32.sub
              local.tee 8
              if (result i32)  ;; label = @6
                local.get 13
                local.get 8
                i32.const 4519
                i32.add
                i32.store16 offset=14
                local.get 15
              else
                local.get 7
              end
              local.get 6
              call $fn_682
              br_if 1 (;@4;)
              i32.const 0
              local.set 8
              br 4 (;@1;)
            end
            i32.const 0
            local.set 7
            local.get 0
            i32.load offset=36
            local.get 1
            local.get 0
            i32.load16_u offset=22
            local.get 1
            local.get 0
            i32.load16_u offset=26
            local.tee 11
            i32.sub
            i32.add
            local.get 10
            local.get 11
            i32.lt_u
            select
            i32.const 65534
            i32.and
            i32.add
            local.tee 11
            i32.load16_u
            local.tee 12
            i32.const 128
            i32.and
            if (result i32)  ;; label = @5
              local.get 11
              i32.const 1
              i32.sub
              i32.load8_u
            else
              i32.const 0
            end
            i32.const 255
            i32.and
            local.tee 7
            i32.eqz
            local.get 3
            i32.const 1
            i32.eq
            i32.and
            br_if 3 (;@1;)
            local.get 5
            local.get 11
            i32.const 2
            i32.add
            local.get 12
            i32.const 31
            i32.and
            i32.const 1
            local.get 7
            local.get 12
            i32.const 8
            i32.shr_u
            local.get 6
            call $fn_3200
            br_if 0 (;@4;)
            i32.const 0
            local.set 8
            br 3 (;@1;)
          end
          block  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.const 1
              i32.sub
              br_table 1 (;@4;) 0 (;@5;) 2 (;@3;)
            end
            local.get 1
            i32.const 1
            i32.and
            i32.eqz
            br_if 1 (;@3;)
            local.get 4
            i32.eqz
            if  ;; label = @5
              local.get 9
              local.set 8
              br 4 (;@1;)
            end
            local.get 10
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 9
              local.set 8
              br 4 (;@1;)
            end
            block  ;; label = @5
              local.get 0
              i32.load16_u offset=22
              local.get 10
              i32.gt_u
              br_if 0 (;@5;)
              local.get 10
              local.get 0
              i32.load16_u offset=26
              i32.ge_u
              br_if 0 (;@5;)
              local.get 1
              i32.const 6
              i32.and
              i32.const 3
              i32.lt_u
              if  ;; label = @6
                local.get 9
                local.set 8
                br 5 (;@1;)
              end
              local.get 9
              local.tee 8
              local.get 2
              i32.lt_u
              br_if 3 (;@2;)
              br 4 (;@1;)
            end
            local.get 0
            i32.load offset=36
            local.get 1
            i32.const 65534
            i32.and
            i32.add
            i32.load16_u
            i32.const 512
            i32.lt_u
            if  ;; label = @5
              local.get 9
              local.set 8
              br 4 (;@1;)
            end
            local.get 9
            local.tee 8
            local.get 2
            i32.lt_u
            br_if 2 (;@2;)
            br 3 (;@1;)
          end
          local.get 5
          i32.load8_u offset=24
          i32.const 2
          i32.lt_u
          if  ;; label = @4
            local.get 9
            local.set 8
            br 3 (;@1;)
          end
          local.get 9
          local.tee 8
          local.get 2
          i32.lt_u
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 9
        local.tee 8
        local.get 2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 13
    i32.const 16
    i32.add
    global.set 0
    local.get 8)
  ;; Function 2418
  (func $fn_2418 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 0
    i32.load offset=32
    i32.const 0
    i32.const 1
    i32.const 1
    i32.const 0
    local.get 6
    i32.const 12
    i32.add
    call $fn_1022
    local.tee 5
    i32.const 0
    i32.ge_s
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        i32.load
        local.get 2
        local.get 1
        i32.load offset=4
        call_indirect (type 2)
        block  ;; label = @3
          local.get 2
          local.get 5
          i32.eq
          br_if 0 (;@3;)
          local.get 6
          i32.load offset=12
          local.tee 4
          i32.const 65535
          i32.and
          local.tee 3
          local.get 0
          i32.load16_u offset=22
          i32.lt_u
          br_if 0 (;@3;)
          local.get 0
          i32.load16_u offset=26
          local.get 3
          i32.le_u
          br_if 0 (;@3;)
          local.get 4
          i32.const 6
          i32.and
          i32.const 3
          i32.lt_u
          br_if 0 (;@3;)
          i32.const 0
          local.set 4
          block  ;; label = @4
            local.get 2
            local.get 0
            i32.load16_u offset=4
            i32.lt_s
            br_if 0 (;@4;)
            local.get 2
            i32.const 65535
            i32.le_u
            if  ;; label = @5
              local.get 0
              i32.load offset=40
              local.get 2
              i32.const 8
              i32.shr_u
              i32.add
              i32.load8_u
              local.tee 3
              i32.eqz
              br_if 1 (;@4;)
              i32.const 1
              local.get 2
              i32.const 5
              i32.shr_u
              i32.const 7
              i32.and
              i32.shl
              local.get 3
              i32.and
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 0
            local.get 2
            call $fn_1101
            local.set 4
          end
          local.get 2
          local.get 5
          i32.ge_s
          br_if 0 (;@3;)
          loop  ;; label = @4
            i32.const 0
            local.set 3
            block  ;; label = @5
              local.get 2
              i32.const 1
              i32.add
              local.tee 2
              local.get 0
              i32.load16_u offset=4
              i32.lt_s
              br_if 0 (;@5;)
              local.get 2
              i32.const 65535
              i32.le_u
              if  ;; label = @6
                local.get 0
                i32.load offset=40
                local.get 2
                i32.const 8
                i32.shr_u
                i32.add
                i32.load8_u
                local.tee 7
                i32.eqz
                br_if 1 (;@5;)
                i32.const 1
                local.get 2
                i32.const 5
                i32.shr_u
                i32.const 7
                i32.and
                i32.shl
                local.get 7
                i32.and
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 0
              local.get 2
              call $fn_1101
              local.set 3
            end
            local.get 4
            i32.const 65535
            i32.and
            local.get 3
            i32.ne
            if  ;; label = @5
              local.get 1
              i32.load
              local.get 2
              local.get 1
              i32.load offset=4
              call_indirect (type 2)
              local.get 3
              local.set 4
            end
            local.get 2
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.load offset=32
        local.get 5
        i32.const 1
        i32.add
        local.tee 2
        i32.const 1
        i32.const 1
        i32.const 0
        local.get 6
        i32.const 12
        i32.add
        call $fn_1022
        local.tee 5
        i32.const 0
        i32.ge_s
        br_if 0 (;@2;)
      end
    end
    i32.const 44032
    local.set 2
    loop  ;; label = @1
      local.get 1
      i32.load
      local.get 2
      local.get 1
      i32.load offset=4
      call_indirect (type 2)
      local.get 1
      i32.load
      local.get 2
      i32.const 1
      i32.or
      local.get 1
      i32.load offset=4
      call_indirect (type 2)
      local.get 2
      i32.const 55175
      i32.le_u
      if  ;; label = @2
        local.get 1
        i32.load
        local.get 2
        i32.const 28
        i32.add
        local.get 1
        i32.load offset=4
        call_indirect (type 2)
        local.get 1
        i32.load
        local.get 2
        i32.const 29
        i32.add
        local.get 1
        i32.load offset=4
        call_indirect (type 2)
        local.get 2
        i32.const 56
        i32.add
        local.set 2
        br 1 (;@1;)
      end
    end
    local.get 1
    i32.load
    i32.const 55204
    local.get 1
    i32.load offset=4
    call_indirect (type 2)
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2419
  ;; Public source: icu::Normalizer2Impl::init(int const*, UCPTrie const*, unsigned short const*, unsigned char const*) | third_party/externals/icu/source/common/normalizer2impl.cpp | match: exact
  (func $fn_2419 (type 9) (param i32 i32 i32 i32 i32)
    (local i32)
    local.get 0
    local.get 1
    i32.load offset=32
    i32.store16 offset=4
    local.get 0
    local.get 1
    i32.load offset=36
    i32.store16 offset=6
    local.get 0
    local.get 1
    i32.load offset=72
    i32.store16 offset=8
    local.get 0
    local.get 1
    i32.load offset=40
    i32.store16 offset=10
    local.get 0
    local.get 1
    i32.load offset=56
    i32.store16 offset=12
    local.get 0
    local.get 1
    i32.load offset=44
    i32.store16 offset=14
    local.get 0
    local.get 1
    i32.load offset=60
    i32.store16 offset=16
    local.get 0
    local.get 1
    i32.load offset=64
    i32.store16 offset=18
    local.get 0
    local.get 1
    i32.load offset=68
    i32.store16 offset=20
    local.get 0
    local.get 1
    i32.load offset=48
    i32.store16 offset=22
    local.get 0
    local.get 1
    i32.load16_u offset=80
    local.tee 5
    i32.store16 offset=26
    local.get 0
    local.get 1
    i32.load offset=84
    i32.store16 offset=28
    local.get 1
    i32.load offset=52
    local.set 1
    local.get 0
    local.get 4
    i32.store offset=40
    local.get 0
    local.get 3
    i32.store offset=36
    local.get 0
    local.get 2
    i32.store offset=32
    local.get 0
    local.get 5
    i32.const 3
    i32.shr_u
    i32.const 65
    i32.sub
    i32.store16 offset=24
    local.get 0
    local.get 1
    i32.store16 offset=30)
  ;; Function 2420
  ;; Public source: icu::ReorderingBuffer::init(int, UErrorCode&) | third_party/externals/icu/source/common/normalizer2impl.cpp | match: exact
  (func $fn_2420 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 4
    i32.load offset=8
    local.set 5
    local.get 4
    i32.load16_s offset=4
    local.set 3
    local.get 0
    local.get 4
    local.get 1
    call $fn_958
    local.tee 1
    i32.store offset=8
    local.get 1
    i32.eqz
    if  ;; label = @1
      local.get 2
      i32.const 7
      i32.store
      i32.const 0
      return
    end
    local.get 0
    local.get 1
    local.get 5
    local.get 3
    i32.const 5
    i32.shr_s
    local.get 3
    i32.const 0
    i32.lt_s
    select
    local.tee 2
    i32.const 1
    i32.shl
    i32.add
    local.tee 4
    i32.store offset=16
    local.get 0
    i32.load offset=4
    local.tee 3
    i32.load offset=12
    local.set 5
    local.get 3
    i32.load16_u offset=4
    local.set 3
    local.get 0
    local.get 1
    i32.store offset=12
    local.get 0
    i32.const 29
    local.get 5
    local.get 3
    i32.const 2
    i32.and
    select
    local.get 2
    i32.sub
    i32.store offset=20
    local.get 2
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store8 offset=24
      i32.const 1
      return
    end
    local.get 0
    local.get 4
    i32.store offset=28
    local.get 0
    local.get 0
    call $fn_1984
    local.tee 1
    i32.store8 offset=24
    local.get 1
    i32.const 2
    i32.ge_u
    if  ;; label = @1
      loop  ;; label = @2
        local.get 0
        call $fn_1984
        i32.const 1
        i32.gt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 0
    i32.load offset=32
    i32.store offset=12
    i32.const 1)
  ;; Function 2421
  ;; Public source: void icu::(anonymous namespace)::MixedBlocks::extend<unsigned int>(unsigned int const*, int, int, int) | third_party/externals/icu/source/common/umutablecptrie.cpp | match: exact
  (func $fn_2421 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    i32.const -1
    local.get 2
    local.get 0
    i32.load offset=20
    local.tee 5
    i32.sub
    local.tee 2
    local.get 2
    i32.const 0
    i32.lt_s
    select
    i32.const 1
    i32.add
    local.tee 7
    local.get 3
    local.get 5
    i32.sub
    local.tee 14
    i32.le_s
    if  ;; label = @1
      local.get 1
      i32.const 4
      i32.sub
      local.set 15
      local.get 0
      i32.load
      local.set 6
      loop  ;; label = @2
        local.get 0
        i32.load offset=20
        local.tee 8
        local.get 7
        local.tee 9
        i32.add
        local.set 5
        local.get 1
        local.get 9
        i32.const 2
        i32.shl
        i32.add
        local.tee 16
        i32.load
        local.set 3
        local.get 9
        i32.const 1
        i32.add
        local.tee 7
        local.set 2
        loop  ;; label = @3
          local.get 1
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.get 3
          i32.const 37
          i32.mul
          i32.add
          local.set 3
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          local.get 5
          i32.lt_s
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 0
        i32.load offset=12
        i32.shl
        local.set 10
        block  ;; label = @3
          block  ;; label = @4
            local.get 6
            local.get 3
            local.get 0
            i32.load offset=8
            local.tee 11
            i32.const 1
            i32.sub
            i32.rem_u
            i32.const 1
            i32.add
            local.tee 5
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.tee 2
            i32.eqz
            if  ;; label = @5
              local.get 5
              local.set 4
              br 1 (;@4;)
            end
            local.get 0
            i32.load offset=16
            local.tee 17
            i32.const -1
            i32.xor
            local.set 13
            local.get 8
            i32.const 0
            i32.gt_s
            if  ;; label = @5
              local.get 5
              local.set 4
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  local.get 13
                  i32.and
                  local.get 10
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 15
                  local.get 2
                  local.get 17
                  i32.and
                  i32.const 2
                  i32.shl
                  i32.add
                  local.set 2
                  local.get 8
                  local.set 12
                  local.get 16
                  local.set 3
                  loop  ;; label = @8
                    local.get 2
                    i32.load
                    local.get 3
                    i32.load
                    i32.ne
                    br_if 1 (;@7;)
                    local.get 3
                    i32.const 4
                    i32.add
                    local.set 3
                    local.get 2
                    i32.const 4
                    i32.add
                    local.set 2
                    local.get 12
                    i32.const 1
                    i32.gt_s
                    local.get 12
                    i32.const 1
                    i32.sub
                    local.set 12
                    br_if 0 (;@8;)
                  end
                  br 4 (;@3;)
                end
                local.get 6
                local.get 4
                local.get 5
                i32.add
                local.get 11
                i32.rem_s
                local.tee 4
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.tee 2
                br_if 0 (;@6;)
              end
              br 1 (;@4;)
            end
            local.get 5
            local.set 4
            local.get 8
            i32.eqz
            if  ;; label = @5
              loop  ;; label = @6
                local.get 2
                local.get 13
                i32.and
                local.get 10
                i32.eq
                br_if 3 (;@3;)
                local.get 6
                local.get 4
                local.get 5
                i32.add
                local.get 11
                i32.rem_s
                local.tee 4
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.tee 2
                br_if 0 (;@6;)
                br 2 (;@4;)
              end
              unreachable
            end
            loop  ;; label = @5
              local.get 6
              local.get 4
              local.get 5
              i32.add
              local.get 11
              i32.rem_s
              local.tee 4
              i32.const 2
              i32.shl
              i32.add
              i32.load
              br_if 0 (;@5;)
            end
          end
          local.get 4
          i32.const -1
          i32.xor
          local.set 4
        end
        local.get 4
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 6
          local.get 4
          i32.const -1
          i32.xor
          i32.const 2
          i32.shl
          i32.add
          local.get 7
          local.get 10
          i32.or
          i32.store
        end
        local.get 9
        local.get 14
        i32.lt_s
        br_if 0 (;@2;)
      end
    end)
  ;; Function 2422
  (func $fn_2422 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 3
    i32.load
    i32.const 0
    i32.le_s
    local.tee 4
    if  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const 1114112
        i32.ge_u
        if  ;; label = @3
          local.get 3
          i32.const 1
          i32.store
          br 1 (;@2;)
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=40
            local.tee 4
            local.get 1
            i32.le_s
            if  ;; label = @5
              local.get 4
              i32.const 4
              i32.shr_s
              local.set 4
              local.get 1
              i32.const 512
              i32.add
              i32.const 4193792
              i32.and
              local.tee 7
              i32.const 4
              i32.shr_u
              local.tee 8
              local.get 0
              i32.load offset=4
              i32.gt_s
              if  ;; label = @6
                i32.const 278528
                call $fn_228
                local.tee 5
                i32.eqz
                br_if 2 (;@4;)
                local.get 0
                i32.load
                local.set 6
                local.get 4
                i32.const 2
                i32.shl
                local.tee 9
                if  ;; label = @7
                  local.get 5
                  local.get 6
                  local.get 9
                  memory.copy
                end
                local.get 6
                call $fn_214
                local.get 0
                i32.const 69632
                i32.store offset=4
                local.get 0
                local.get 5
                i32.store
              end
              local.get 0
              i32.const 52
              i32.add
              local.set 5
              loop  ;; label = @6
                local.get 4
                local.get 5
                i32.add
                i32.const 0
                i32.store8
                local.get 0
                i32.load
                local.get 4
                i32.const 2
                i32.shl
                i32.add
                local.get 0
                i32.load offset=32
                i32.store
                local.get 4
                i32.const 1
                i32.add
                local.tee 4
                local.get 8
                i32.lt_s
                br_if 0 (;@6;)
              end
              local.get 0
              local.get 7
              i32.store offset=40
            end
            local.get 0
            local.get 1
            i32.const 4
            i32.shr_u
            call $fn_4954
            local.tee 4
            i32.const 0
            i32.ge_s
            br_if 1 (;@3;)
          end
          local.get 3
          i32.const 7
          i32.store
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=12
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        local.get 1
        i32.const 15
        i32.and
        i32.const 2
        i32.shl
        i32.add
        local.get 2
        i32.store
      end
    end)
  ;; Function 2423
  ;; Public source: umutablecptrie_close | third_party/externals/icu/source/common/umutablecptrie.cpp | match: exact
  (func $fn_2423 (type 0) (param i32)
    local.get 0
    if  ;; label = @1
      local.get 0
      i32.load
      call $fn_214
      local.get 0
      i32.load offset=12
      call $fn_214
      local.get 0
      i32.load offset=48
      call $fn_214
      local.get 0
      call $fn_222
    end)
  ;; Function 2424
  (func $fn_2424 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=24
      local.get 0
      i32.load offset=48
      i32.or
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=20
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          call $fn_640
          local.tee 2
          i32.load offset=44
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=4
          i32.eqz
          br_if 0 (;@3;)
          i32.const 320
          call $fn_228
          local.tee 1
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.const 0
            i32.store offset=48
            block  ;; label = @5
              local.get 0
              i32.load offset=24
              br_if 0 (;@5;)
              local.get 2
              i32.load offset=8
              i32.const 1114112
              i32.store
              local.get 2
              i32.const 1
              i32.store offset=16
              local.get 2
              i32.load offset=36
              local.tee 1
              if  ;; label = @6
                local.get 1
                call $fn_214
                local.get 2
                i64.const 0
                i64.store offset=36 align=4
              end
              local.get 2
              i32.load offset=44
              local.tee 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              call $fn_780
            end
            local.get 0
            i32.const 1
            i32.store8 offset=20
            return
          end
          local.get 0
          local.get 1
          local.get 2
          local.get 2
          i32.load offset=44
          i32.const 63
          call $fn_1989
          local.tee 1
          i32.store offset=48
          local.get 1
          i32.load offset=180
          br_if 2 (;@1;)
          local.get 1
          call $fn_1103
          call $fn_222
          local.get 0
          i32.const 0
          i32.store offset=48
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=48
        br_if 1 (;@1;)
      end
      i32.const 856
      call $fn_228
      local.tee 1
      if  ;; label = @2
        local.get 0
        local.get 2
        i32.load offset=8
        local.set 5
        i32.const 0
        local.set 0
        local.get 1
        local.get 2
        i32.load offset=16
        local.tee 2
        i32.store offset=852
        local.get 1
        local.get 5
        i32.store offset=848
        local.get 1
        i32.const 1818388
        i32.store
        local.get 1
        i32.const 4
        i32.add
        i32.const 0
        i32.const 256
        memory.fill
        local.get 1
        i32.const 264
        i32.add
        i32.const 0
        i32.const 512
        memory.fill
        block  ;; label = @3
          local.get 5
          i32.load
          i32.const 2048
          i32.gt_s
          br_if 0 (;@3;)
          local.get 2
          i32.const 1
          i32.sub
          local.set 0
          local.get 2
          i32.const 2
          i32.lt_s
          br_if 0 (;@3;)
          local.get 2
          i32.const 2
          i32.eq
          br_if 0 (;@3;)
          local.get 5
          local.get 0
          i32.const 2
          i32.shl
          i32.add
          i32.const 4
          i32.sub
          i32.load
          i32.const 2049
          i32.lt_s
          br_if 0 (;@3;)
          local.get 0
          i32.const 1
          i32.shr_u
          local.set 2
          loop  ;; label = @4
            local.get 3
            local.get 2
            local.get 5
            local.get 2
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.const 2048
            i32.gt_s
            local.tee 4
            select
            local.tee 3
            local.get 3
            local.get 2
            local.get 0
            local.get 4
            select
            local.tee 0
            i32.add
            i32.const 1
            i32.shr_s
            local.tee 2
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 1
        local.get 0
        i32.store offset=776
        local.get 5
        i32.const 4
        i32.sub
        local.set 7
        local.get 1
        i32.const 776
        i32.add
        local.set 8
        i32.const 1
        local.set 4
        loop  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.const 12
            i32.shl
            local.tee 6
            local.get 5
            local.get 0
            local.tee 2
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.lt_s
            br_if 0 (;@4;)
            local.get 2
            local.get 1
            i32.load offset=852
            i32.const 1
            i32.sub
            local.tee 0
            i32.ge_s
            br_if 0 (;@4;)
            local.get 6
            local.get 7
            local.get 0
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.ge_s
            br_if 0 (;@4;)
            local.get 0
            local.get 2
            i32.add
            i32.const 1
            i32.shr_s
            local.tee 3
            local.get 2
            i32.eq
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 2
              local.get 3
              local.get 6
              local.get 5
              local.get 3
              i32.const 2
              i32.shl
              i32.add
              i32.load
              i32.lt_s
              local.tee 9
              select
              local.tee 2
              local.get 2
              local.get 3
              local.get 0
              local.get 9
              select
              local.tee 0
              i32.add
              i32.const 1
              i32.shr_s
              local.tee 3
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 8
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          local.get 0
          i32.store
          local.get 4
          i32.const 1
          i32.add
          local.tee 4
          i32.const 17
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 1
        local.get 1
        i32.load offset=852
        i32.const 1
        i32.sub
        i32.store offset=844
        block  ;; label = @3
          local.get 5
          local.get 1
          i32.load offset=836
          local.tee 2
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.const 65533
          i32.gt_s
          if  ;; label = @4
            local.get 2
            local.set 0
            br 1 (;@3;)
          end
          local.get 2
          local.get 1
          i32.load offset=840
          local.tee 0
          i32.ge_s
          br_if 0 (;@3;)
          local.get 5
          local.get 0
          i32.const 2
          i32.shl
          i32.add
          i32.const 4
          i32.sub
          i32.load
          i32.const 65534
          i32.lt_s
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          i32.add
          i32.const 1
          i32.shr_s
          local.tee 3
          local.get 2
          i32.eq
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 2
            local.get 3
            local.get 5
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.const 65533
            i32.gt_s
            local.tee 4
            select
            local.tee 2
            local.get 2
            local.get 3
            local.get 0
            local.get 4
            select
            local.tee 0
            i32.add
            i32.const 1
            i32.shr_s
            local.tee 3
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 1
        local.get 0
        i32.const 1
        i32.and
        i32.store8 offset=260
        i32.const 0
        local.set 2
        local.get 1
        i32.const 4
        i32.add
        local.set 7
        block  ;; label = @3
          loop  ;; label = @4
            local.get 1
            i32.load offset=848
            local.tee 5
            local.get 2
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.set 0
            i32.const 1114112
            local.set 4
            block (result i32)  ;; label = @5
              local.get 2
              i32.const 1
              i32.add
              local.tee 3
              local.get 1
              i32.load offset=852
              local.tee 6
              i32.ge_s
              if  ;; label = @6
                local.get 3
                br 1 (;@5;)
              end
              local.get 5
              local.get 3
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.set 4
              local.get 2
              i32.const 2
              i32.add
            end
            local.set 2
            local.get 0
            i32.const 255
            i32.gt_s
            br_if 1 (;@3;)
            local.get 0
            i32.const -1
            i32.xor
            local.get 4
            local.get 0
            i32.const 1
            i32.add
            local.tee 3
            local.get 3
            local.get 4
            i32.lt_s
            select
            i32.add
            local.tee 3
            i32.const 255
            local.get 0
            i32.sub
            local.tee 5
            local.get 3
            local.get 5
            i32.lt_u
            select
            i32.const 1
            i32.add
            local.tee 3
            if  ;; label = @5
              local.get 0
              local.get 7
              i32.add
              i32.const 1
              local.get 3
              memory.fill
            end
            local.get 4
            i32.const 257
            i32.lt_s
            br_if 0 (;@4;)
          end
          local.get 1
          i32.load offset=852
          local.set 6
          local.get 1
          i32.load offset=848
          local.set 5
        end
        i32.const 0
        local.set 0
        loop  ;; label = @3
          block  ;; label = @4
            local.get 6
            local.get 0
            local.tee 2
            i32.const 1
            i32.or
            local.tee 3
            i32.le_s
            if  ;; label = @5
              i32.const 1114112
              local.set 4
              local.get 3
              local.set 0
              br 1 (;@4;)
            end
            local.get 2
            i32.const 2
            i32.add
            local.set 0
            local.get 5
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.tee 4
            i32.const 129
            i32.lt_s
            br_if 1 (;@3;)
          end
        end
        i32.const 128
        local.get 5
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 3
        local.get 3
        i32.const 128
        i32.le_s
        select
        local.set 2
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.const 2047
            i32.le_s
            if  ;; label = @5
              local.get 1
              i32.const 264
              i32.add
              local.set 5
              loop  ;; label = @6
                local.get 5
                local.get 2
                i32.const 2048
                local.get 4
                local.get 4
                i32.const 2048
                i32.ge_s
                select
                call $fn_4972
                local.get 4
                i32.const 2048
                i32.gt_s
                if  ;; label = @7
                  i32.const 2048
                  local.set 2
                  br 3 (;@4;)
                end
                local.get 1
                i32.load offset=848
                local.tee 6
                local.get 0
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.set 2
                i32.const 1114112
                local.set 4
                block (result i32)  ;; label = @7
                  local.get 0
                  i32.const 1
                  i32.add
                  local.tee 3
                  local.get 1
                  i32.load offset=852
                  i32.ge_s
                  if  ;; label = @8
                    local.get 3
                    br 1 (;@7;)
                  end
                  local.get 6
                  local.get 3
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.set 4
                  local.get 0
                  i32.const 2
                  i32.add
                end
                local.set 0
                local.get 2
                i32.const 2048
                i32.lt_s
                br_if 0 (;@6;)
              end
            end
            local.get 2
            i32.const 65535
            i32.gt_u
            br_if 1 (;@3;)
          end
          local.get 1
          i32.const 520
          i32.add
          local.set 3
          i32.const 2048
          local.set 5
          loop  ;; label = @4
            block  ;; label = @5
              local.get 2
              local.get 5
              local.get 2
              local.get 5
              i32.gt_s
              select
              local.tee 2
              i32.const 65536
              local.get 4
              local.get 4
              i32.const 65536
              i32.ge_s
              select
              local.tee 4
              i32.ge_s
              br_if 0 (;@5;)
              local.get 2
              i32.const 63
              i32.and
              if  ;; label = @6
                local.get 3
                local.get 2
                i32.const 4
                i32.shr_u
                i32.const 252
                i32.and
                i32.add
                local.tee 5
                local.get 5
                i32.load
                i32.const 65537
                local.get 2
                i32.const 12
                i32.shr_s
                i32.shl
                i32.or
                i32.store
                local.get 2
                i32.const -64
                i32.and
                i32.const -64
                i32.sub
                local.tee 2
                local.set 5
              end
              local.get 2
              local.get 4
              i32.ge_s
              br_if 0 (;@5;)
              local.get 4
              i32.const -64
              i32.and
              local.tee 6
              local.get 2
              i32.gt_s
              if  ;; label = @6
                local.get 3
                local.get 2
                i32.const 6
                i32.shr_s
                local.get 4
                i32.const 6
                i32.shr_s
                call $fn_4972
              end
              local.get 4
              i32.const 63
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              local.get 4
              i32.const 4
              i32.shr_u
              i32.const 252
              i32.and
              i32.add
              local.tee 2
              local.get 2
              i32.load
              i32.const 65537
              local.get 4
              i32.const 12
              i32.shr_s
              i32.shl
              i32.or
              i32.store
              local.get 6
              i32.const -64
              i32.sub
              local.tee 4
              local.set 5
            end
            local.get 4
            i32.const 65536
            i32.eq
            br_if 1 (;@3;)
            local.get 1
            i32.load offset=848
            local.tee 7
            local.get 0
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.set 2
            i32.const 1114112
            local.set 4
            block (result i32)  ;; label = @5
              local.get 0
              i32.const 1
              i32.add
              local.tee 6
              local.get 1
              i32.load offset=852
              i32.ge_s
              if  ;; label = @6
                local.get 6
                br 1 (;@5;)
              end
              local.get 7
              local.get 6
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.set 4
              local.get 0
              i32.const 2
              i32.add
            end
            local.set 0
            local.get 2
            i32.const 65536
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        block  ;; label = @3
          local.get 1
          i32.load8_u offset=260
          if  ;; label = @4
            local.get 1
            local.get 1
            v128.load offset=264 align=4
            v128.const i32x4 0x00000003 0x00000003 0x00000003 0x00000003
            v128.or
            v128.store offset=264 align=4
            local.get 1
            local.get 1
            v128.load offset=280 align=4
            v128.const i32x4 0x00000003 0x00000003 0x00000003 0x00000003
            v128.or
            v128.store offset=280 align=4
            local.get 1
            local.get 1
            v128.load offset=296 align=4
            v128.const i32x4 0x00000003 0x00000003 0x00000003 0x00000003
            v128.or
            v128.store offset=296 align=4
            local.get 1
            local.get 1
            v128.load offset=312 align=4
            v128.const i32x4 0x00000003 0x00000003 0x00000003 0x00000003
            v128.or
            v128.store offset=312 align=4
            local.get 1
            local.get 1
            v128.load offset=328 align=4
            v128.const i32x4 0x00000003 0x00000003 0x00000003 0x00000003
            v128.or
            v128.store offset=328 align=4
            local.get 1
            local.get 1
            v128.load offset=344 align=4
            v128.const i32x4 0x00000003 0x00000003 0x00000003 0x00000003
            v128.or
            v128.store offset=344 align=4
            local.get 1
            local.get 1
            v128.load offset=360 align=4
            v128.const i32x4 0x00000003 0x00000003 0x00000003 0x00000003
            v128.or
            v128.store offset=360 align=4
            local.get 1
            local.get 1
            v128.load offset=376 align=4
            v128.const i32x4 0x00000003 0x00000003 0x00000003 0x00000003
            v128.or
            v128.store offset=376 align=4
            local.get 1
            local.get 1
            v128.load offset=392 align=4
            v128.const i32x4 0x00000003 0x00000003 0x00000003 0x00000003
            v128.or
            v128.store offset=392 align=4
            local.get 1
            local.get 1
            v128.load offset=408 align=4
            v128.const i32x4 0x00000003 0x00000003 0x00000003 0x00000003
            v128.or
            v128.store offset=408 align=4
            local.get 1
            local.get 1
            v128.load offset=424 align=4
            v128.const i32x4 0x00000003 0x00000003 0x00000003 0x00000003
            v128.or
            v128.store offset=424 align=4
            local.get 1
            local.get 1
            v128.load offset=440 align=4
            v128.const i32x4 0x00000003 0x00000003 0x00000003 0x00000003
            v128.or
            v128.store offset=440 align=4
            local.get 1
            local.get 1
            v128.load offset=456 align=4
            v128.const i32x4 0x00000003 0x00000003 0x00000003 0x00000003
            v128.or
            v128.store offset=456 align=4
            local.get 1
            local.get 1
            v128.load offset=472 align=4
            v128.const i32x4 0x00000003 0x00000003 0x00000003 0x00000003
            v128.or
            v128.store offset=472 align=4
            local.get 1
            local.get 1
            v128.load offset=488 align=4
            v128.const i32x4 0x00000003 0x00000003 0x00000003 0x00000003
            v128.or
            v128.store offset=488 align=4
            local.get 1
            local.get 1
            v128.load offset=504 align=4
            v128.const i32x4 0x00000003 0x00000003 0x00000003 0x00000003
            v128.or
            v128.store offset=504 align=4
            local.get 1
            local.get 1
            v128.load offset=520 align=4
            v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
            v128.or
            v128.store offset=520 align=4
            local.get 1
            local.get 1
            v128.load offset=536 align=4
            v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
            v128.or
            v128.store offset=536 align=4
            local.get 1
            local.get 1
            v128.load offset=552 align=4
            v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
            v128.or
            v128.store offset=552 align=4
            local.get 1
            local.get 1
            v128.load offset=568 align=4
            v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
            v128.or
            v128.store offset=568 align=4
            local.get 1
            local.get 1
            v128.load offset=584 align=4
            v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
            v128.or
            v128.store offset=584 align=4
            local.get 1
            local.get 1
            v128.load offset=600 align=4
            v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
            v128.or
            v128.store offset=600 align=4
            local.get 1
            local.get 1
            v128.load offset=616 align=4
            v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
            v128.or
            v128.store offset=616 align=4
            local.get 1
            local.get 1
            v128.load offset=632 align=4
            v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
            v128.or
            v128.store offset=632 align=4
            local.get 1
            local.get 1
            v128.load offset=648 align=4
            v128.const i32x4 0xdfffdfff 0xdfffdfff 0xdfffdfff 0xdfffdfff
            v128.and
            v128.const i32x4 0x00002000 0x00002000 0x00002000 0x00002000
            v128.or
            v128.store offset=648 align=4
            local.get 1
            local.get 1
            v128.load offset=664 align=4
            v128.const i32x4 0xdfffdfff 0xdfffdfff 0xdfffdfff 0xdfffdfff
            v128.and
            v128.const i32x4 0x00002000 0x00002000 0x00002000 0x00002000
            v128.or
            v128.store offset=664 align=4
            local.get 1
            local.get 1
            v128.load offset=680 align=4
            v128.const i32x4 0xdfffdfff 0xdfffdfff 0xdfffdfff 0xdfffdfff
            v128.and
            v128.const i32x4 0x00002000 0x00002000 0x00002000 0x00002000
            v128.or
            v128.store offset=680 align=4
            local.get 1
            local.get 1
            v128.load offset=696 align=4
            v128.const i32x4 0xdfffdfff 0xdfffdfff 0xdfffdfff 0xdfffdfff
            v128.and
            v128.const i32x4 0x00002000 0x00002000 0x00002000 0x00002000
            v128.or
            v128.store offset=696 align=4
            local.get 1
            local.get 1
            v128.load offset=712 align=4
            v128.const i32x4 0xdfffdfff 0xdfffdfff 0xdfffdfff 0xdfffdfff
            v128.and
            v128.const i32x4 0x00002000 0x00002000 0x00002000 0x00002000
            v128.or
            v128.store offset=712 align=4
            local.get 1
            local.get 1
            v128.load offset=728 align=4
            v128.const i32x4 0xdfffdfff 0xdfffdfff 0xdfffdfff 0xdfffdfff
            v128.and
            v128.const i32x4 0x00002000 0x00002000 0x00002000 0x00002000
            v128.or
            v128.store offset=728 align=4
            local.get 1
            local.get 1
            v128.load offset=744 align=4
            v128.const i32x4 0xdfffdfff 0xdfffdfff 0xdfffdfff 0xdfffdfff
            v128.and
            v128.const i32x4 0x00002000 0x00002000 0x00002000 0x00002000
            v128.or
            v128.store offset=744 align=4
            local.get 1
            local.get 1
            v128.load offset=760 align=4
            v128.const i32x4 0xdfffdfff 0xdfffdfff 0xdfffdfff 0xdfffdfff
            v128.and
            v128.const i32x4 0x00002000 0x00002000 0x00002000 0x00002000
            v128.or
            v128.store offset=760 align=4
            br 1 (;@3;)
          end
          local.get 1
          local.get 1
          v128.load offset=648 align=4
          v128.const i32x4 0xdfffdfff 0xdfffdfff 0xdfffdfff 0xdfffdfff
          v128.and
          v128.store offset=648 align=4
          local.get 1
          local.get 1
          v128.load offset=664 align=4
          v128.const i32x4 0xdfffdfff 0xdfffdfff 0xdfffdfff 0xdfffdfff
          v128.and
          v128.store offset=664 align=4
          local.get 1
          local.get 1
          v128.load offset=680 align=4
          v128.const i32x4 0xdfffdfff 0xdfffdfff 0xdfffdfff 0xdfffdfff
          v128.and
          v128.store offset=680 align=4
          local.get 1
          local.get 1
          v128.load offset=696 align=4
          v128.const i32x4 0xdfffdfff 0xdfffdfff 0xdfffdfff 0xdfffdfff
          v128.and
          v128.store offset=696 align=4
          local.get 1
          local.get 1
          v128.load offset=712 align=4
          v128.const i32x4 0xdfffdfff 0xdfffdfff 0xdfffdfff 0xdfffdfff
          v128.and
          v128.store offset=712 align=4
          local.get 1
          local.get 1
          v128.load offset=728 align=4
          v128.const i32x4 0xdfffdfff 0xdfffdfff 0xdfffdfff 0xdfffdfff
          v128.and
          v128.store offset=728 align=4
          local.get 1
          local.get 1
          v128.load offset=744 align=4
          v128.const i32x4 0xdfffdfff 0xdfffdfff 0xdfffdfff 0xdfffdfff
          v128.and
          v128.store offset=744 align=4
          local.get 1
          local.get 1
          v128.load offset=760 align=4
          v128.const i32x4 0xdfffdfff 0xdfffdfff 0xdfffdfff 0xdfffdfff
          v128.and
          v128.store offset=760 align=4
        end
        local.get 1
        i32.store offset=24
        return
      end
      local.get 0
      i32.const 0
      i32.store offset=24
      local.get 2
      call $fn_1708
    end)
  ;; Function 2425
  ;; Public source: icu::UnicodeSet::_toPattern(icu::UnicodeString&, signed char) const | third_party/externals/icu/source/common/uniset.cpp | match: close
  (func $fn_2425 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=36
      if  ;; label = @2
        local.get 0
        i32.load offset=40
        local.tee 5
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        loop  ;; label = @3
          block (result i32)  ;; label = @4
            local.get 7
            i32.const 1
            i32.add
            local.tee 3
            local.get 0
            i32.load offset=36
            local.tee 8
            local.get 7
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            local.tee 4
            i32.const 64512
            i32.and
            i32.const 55296
            i32.ne
            br_if 0 (;@4;)
            drop
            local.get 3
            local.get 3
            local.get 5
            i32.eq
            br_if 0 (;@4;)
            drop
            local.get 3
            local.get 8
            local.get 3
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            local.tee 3
            i32.const 64512
            i32.and
            i32.const 56320
            i32.ne
            br_if 0 (;@4;)
            drop
            local.get 4
            i32.const 10
            i32.shl
            local.get 3
            i32.add
            i32.const 56613888
            i32.sub
            local.set 4
            local.get 7
            i32.const 2
            i32.add
          end
          local.set 7
          block (result i32)  ;; label = @4
            local.get 2
            if (result i32)  ;; label = @5
              local.get 4
              i32.const 127
              i32.sub
              i32.const -95
              i32.lt_u
            else
              local.get 4
              call $fn_5049
            end
            if  ;; label = @5
              block  ;; label = @6
                local.get 6
                i32.const -2147483647
                i32.and
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 1
                i32.load offset=8
                local.get 1
                i32.load16_u offset=4
                local.tee 8
                i32.extend16_s
                local.tee 3
                i32.const 5
                i32.shr_s
                local.get 3
                i32.const 0
                i32.lt_s
                select
                local.tee 6
                i32.const 1
                i32.sub
                local.set 5
                block  ;; label = @7
                  local.get 8
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 5
                  br_if 0 (;@7;)
                  local.get 1
                  i32.load8_u offset=4
                  i32.const 1
                  i32.and
                  if  ;; label = @8
                    local.get 1
                    i32.const 2
                    i32.store16 offset=4
                  end
                  br 1 (;@6;)
                end
                local.get 6
                i32.eqz
                br_if 0 (;@6;)
                local.get 6
                i32.const 1024
                i32.le_s
                if  ;; label = @7
                  local.get 1
                  local.get 3
                  i32.const 31
                  i32.and
                  local.get 5
                  i32.const 5
                  i32.shl
                  i32.or
                  i32.store16 offset=4
                  br 1 (;@6;)
                end
                local.get 1
                local.get 5
                i32.store offset=8
                local.get 1
                local.get 3
                i32.const 65504
                i32.or
                i32.store16 offset=4
              end
              local.get 1
              local.get 4
              call $fn_5048
              i32.const 0
              br 1 (;@4;)
            end
            local.get 1
            local.get 4
            call $fn_2007
            local.get 6
            i32.const 1
            i32.add
            i32.const 0
            local.get 4
            i32.const 92
            i32.eq
            select
          end
          local.set 6
          local.get 7
          local.get 0
          i32.load offset=40
          local.tee 5
          i32.lt_s
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      local.get 2
      call $fn_4959
      local.set 1
    end
    local.get 1)
  ;; Function 2426
  ;; Public source: icu::UnicodeSet::complement() | third_party/externals/icu/source/common/uniset.cpp | match: exact
  (func $fn_2426 (type 1) (param i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=24
      local.get 0
      i32.load offset=48
      i32.or
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=20
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load offset=8
        local.tee 1
        i32.load
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load offset=16
          i32.const 2
          i32.shl
          i32.const 4
          i32.sub
          local.tee 2
          if  ;; label = @4
            local.get 1
            local.get 1
            i32.const 4
            i32.add
            local.get 2
            memory.copy
          end
          local.get 0
          local.get 0
          i32.load offset=16
          i32.const 1
          i32.sub
          i32.store offset=16
          br 1 (;@2;)
        end
        local.get 0
        local.get 0
        i32.load offset=16
        i32.const 1
        i32.add
        call $fn_1475
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=16
        i32.const 2
        i32.shl
        local.tee 1
        if  ;; label = @3
          local.get 0
          i32.load offset=8
          local.tee 2
          i32.const 4
          i32.add
          local.get 2
          local.get 1
          memory.copy
        end
        local.get 0
        i32.load offset=8
        i32.const 0
        i32.store
        local.get 0
        local.get 0
        i32.load offset=16
        i32.const 1
        i32.add
        i32.store offset=16
      end
      local.get 0
      i32.load offset=36
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      call $fn_214
      local.get 0
      i64.const 0
      i64.store offset=36 align=4
    end
    local.get 0)
  ;; Function 2427
  (func $fn_2427 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=24
      local.get 0
      i32.load offset=48
      i32.or
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=44
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=4
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      call $fn_780
      local.get 0
      i32.load offset=36
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      call $fn_214
      local.get 0
      i64.const 0
      i64.store offset=36 align=4
    end)
  ;; Function 2428
  ;; Public source: icu::UnicodeSet::retain(int const*, int, signed char) | third_party/externals/icu/source/common/uniset.cpp | match: exact
  (func $fn_2428 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=24
      local.get 0
      i32.load offset=48
      i32.or
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=20
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load offset=16
      local.get 2
      i32.add
      call $fn_3204
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=28
      local.set 9
      local.get 1
      i32.load
      local.set 7
      local.get 0
      i32.load offset=8
      local.tee 8
      i32.load
      local.set 2
      i32.const 1
      local.set 4
      i32.const 1
      local.set 5
      loop  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  i32.const 255
                  i32.and
                  br_table 0 (;@7;) 2 (;@5;) 3 (;@4;) 1 (;@6;) 5 (;@2;)
                end
                local.get 2
                local.get 7
                i32.lt_s
                if  ;; label = @7
                  i32.const 1
                  local.set 3
                  local.get 8
                  local.get 4
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.set 2
                  local.get 4
                  i32.const 1
                  i32.add
                  local.set 4
                  br 5 (;@2;)
                end
                local.get 2
                local.get 7
                i32.gt_s
                if  ;; label = @7
                  i32.const 2
                  local.set 3
                  local.get 1
                  local.get 5
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.set 7
                  local.get 5
                  i32.const 1
                  i32.add
                  local.set 5
                  br 5 (;@2;)
                end
                local.get 2
                i32.const 1114112
                i32.eq
                br_if 3 (;@3;)
                local.get 9
                local.get 6
                i32.const 2
                i32.shl
                i32.add
                local.get 2
                i32.store
                local.get 6
                i32.const 1
                i32.add
                local.set 6
                local.get 1
                local.get 5
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.set 7
                local.get 8
                local.get 4
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.set 2
                i32.const 3
                local.set 3
                local.get 4
                i32.const 1
                i32.add
                local.set 4
                local.get 5
                i32.const 1
                i32.add
                local.set 5
                br 4 (;@2;)
              end
              local.get 2
              local.get 7
              i32.lt_s
              if  ;; label = @6
                i32.const 2
                local.set 3
                local.get 9
                local.get 6
                i32.const 2
                i32.shl
                i32.add
                local.get 2
                i32.store
                local.get 6
                i32.const 1
                i32.add
                local.set 6
                local.get 8
                local.get 4
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.set 2
                local.get 4
                i32.const 1
                i32.add
                local.set 4
                br 4 (;@2;)
              end
              local.get 2
              local.get 7
              i32.gt_s
              if  ;; label = @6
                local.get 9
                local.get 6
                i32.const 2
                i32.shl
                i32.add
                local.get 7
                i32.store
                i32.const 1
                local.set 3
                local.get 6
                i32.const 1
                i32.add
                local.set 6
                local.get 1
                local.get 5
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.set 7
                local.get 5
                i32.const 1
                i32.add
                local.set 5
                br 4 (;@2;)
              end
              local.get 2
              i32.const 1114112
              i32.eq
              br_if 2 (;@3;)
              local.get 9
              local.get 6
              i32.const 2
              i32.shl
              i32.add
              local.get 2
              i32.store
              local.get 6
              i32.const 1
              i32.add
              local.set 6
              local.get 1
              local.get 5
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.set 7
              local.get 8
              local.get 4
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.set 2
              i32.const 0
              local.set 3
              local.get 4
              i32.const 1
              i32.add
              local.set 4
              local.get 5
              i32.const 1
              i32.add
              local.set 5
              br 3 (;@2;)
            end
            local.get 2
            local.get 7
            i32.lt_s
            if  ;; label = @5
              local.get 8
              local.get 4
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.set 2
              i32.const 0
              local.set 3
              local.get 4
              i32.const 1
              i32.add
              local.set 4
              br 3 (;@2;)
            end
            local.get 2
            local.get 7
            i32.gt_s
            if  ;; label = @5
              local.get 9
              local.get 6
              i32.const 2
              i32.shl
              i32.add
              local.get 7
              i32.store
              local.get 6
              i32.const 1
              i32.add
              local.set 6
              local.get 1
              local.get 5
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.set 7
              i32.const 3
              local.set 3
              local.get 5
              i32.const 1
              i32.add
              local.set 5
              br 3 (;@2;)
            end
            local.get 2
            i32.const 1114112
            i32.eq
            br_if 1 (;@3;)
            i32.const 2
            local.set 3
            local.get 1
            local.get 5
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.set 7
            local.get 8
            local.get 4
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.set 2
            local.get 4
            i32.const 1
            i32.add
            local.set 4
            local.get 5
            i32.const 1
            i32.add
            local.set 5
            br 2 (;@2;)
          end
          local.get 2
          local.get 7
          i32.gt_s
          if  ;; label = @4
            local.get 1
            local.get 5
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.set 7
            i32.const 0
            local.set 3
            local.get 5
            i32.const 1
            i32.add
            local.set 5
            br 2 (;@2;)
          end
          local.get 2
          local.get 7
          i32.lt_s
          if  ;; label = @4
            local.get 9
            local.get 6
            i32.const 2
            i32.shl
            i32.add
            local.get 2
            i32.store
            local.get 6
            i32.const 1
            i32.add
            local.set 6
            local.get 8
            local.get 4
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.set 2
            i32.const 3
            local.set 3
            local.get 4
            i32.const 1
            i32.add
            local.set 4
            br 2 (;@2;)
          end
          local.get 2
          i32.const 1114112
          i32.eq
          br_if 0 (;@3;)
          i32.const 1
          local.set 3
          local.get 1
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.set 7
          local.get 8
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.set 2
          local.get 4
          i32.const 1
          i32.add
          local.set 4
          local.get 5
          i32.const 1
          i32.add
          local.set 5
          br 1 (;@2;)
        end
      end
      local.get 9
      local.get 6
      i32.const 2
      i32.shl
      i32.add
      i32.const 1114112
      i32.store
      local.get 0
      local.get 8
      i32.store offset=28
      local.get 0
      local.get 9
      i32.store offset=8
      local.get 0
      local.get 6
      i32.const 1
      i32.add
      i32.store offset=16
      local.get 0
      i32.load offset=12
      local.set 1
      local.get 0
      local.get 0
      i32.load offset=32
      i32.store offset=12
      local.get 0
      local.get 1
      i32.store offset=32
      local.get 0
      i32.load offset=36
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      call $fn_214
      local.get 0
      i64.const 0
      i64.store offset=36 align=4
    end)
  ;; Function 2429
  ;; Public source: icu::UnicodeSet::_add(icu::UnicodeString const&) | third_party/externals/icu/source/common/uniset.cpp | match: close
  (func $fn_2429 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=24
      local.get 0
      i32.load offset=48
      i32.or
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=20
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      local.get 2
      i32.const 0
      i32.store offset=12
      block  ;; label = @2
        local.get 0
        i32.load offset=44
        br_if 0 (;@2;)
        i32.const 24
        call $fn_228
        local.tee 3
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store offset=44
          local.get 2
          i32.const 7
          i32.store offset=12
          local.get 0
          call $fn_1708
          br 2 (;@1;)
        end
        local.get 0
        local.get 3
        i32.const 3850
        i32.const 3849
        i32.const 1
        local.get 2
        i32.const 12
        i32.add
        call $fn_1713
        local.tee 3
        i32.store offset=44
        local.get 2
        i32.load offset=12
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 3
        local.get 3
        i32.load
        i32.load offset=4
        call_indirect (type 0)
        local.get 0
        i32.const 0
        i32.store offset=44
        local.get 0
        call $fn_1708
        br 1 (;@1;)
      end
      i32.const 64
      call $fn_228
      local.tee 3
      i32.eqz
      if  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=24
          local.get 0
          i32.load offset=48
          i32.or
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=8
          i32.const 1114112
          i32.store
          local.get 0
          i32.const 1
          i32.store offset=16
          local.get 0
          i32.load offset=36
          local.tee 1
          if  ;; label = @4
            local.get 1
            call $fn_214
            local.get 0
            i64.const 0
            i64.store offset=36 align=4
          end
          local.get 0
          i32.load offset=44
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          call $fn_780
        end
        local.get 0
        i32.const 1
        i32.store8 offset=20
        br 1 (;@1;)
      end
      local.get 3
      local.get 1
      call $fn_622
      local.set 1
      local.get 0
      i32.load offset=44
      local.get 1
      i32.const 3931
      local.get 2
      i32.const 12
      i32.add
      call $fn_5030
      local.get 2
      i32.load offset=12
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load offset=24
        local.get 0
        i32.load offset=48
        i32.or
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=8
        i32.const 1114112
        i32.store
        local.get 0
        i32.const 1
        i32.store offset=16
        local.get 0
        i32.load offset=36
        local.tee 1
        if  ;; label = @3
          local.get 1
          call $fn_214
          local.get 0
          i64.const 0
          i64.store offset=36 align=4
        end
        local.get 0
        i32.load offset=44
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        call $fn_780
      end
      local.get 0
      i32.const 1
      i32.store8 offset=20
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2430
  ;; Public source: icu::UnicodeSet::copyFrom(icu::UnicodeSet const&, signed char) | third_party/externals/icu/source/common/uniset.cpp | match: likely
  (func $fn_2430 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=24
      local.get 0
      i32.load offset=48
      i32.or
      br_if 0 (;@1;)
      local.get 1
      i32.load8_u offset=20
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        i32.load offset=8
        i32.const 1114112
        i32.store
        local.get 0
        i32.const 1
        i32.store offset=16
        local.get 0
        i32.load offset=36
        local.tee 1
        if  ;; label = @3
          local.get 1
          call $fn_214
          local.get 0
          i64.const 0
          i64.store offset=36 align=4
        end
        local.get 0
        i32.load offset=44
        local.tee 1
        if  ;; label = @3
          local.get 1
          call $fn_780
        end
        local.get 0
        i32.const 1
        i32.store8 offset=20
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      i32.load offset=16
      call $fn_1475
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.load offset=16
      local.tee 3
      i32.store offset=16
      local.get 3
      i32.const 2
      i32.shl
      local.tee 3
      if  ;; label = @2
        local.get 0
        i32.load offset=8
        local.get 1
        i32.load offset=8
        local.get 3
        memory.copy
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=24
            i32.eqz
            br_if 0 (;@4;)
            i32.const 856
            call $fn_228
            local.tee 3
            i32.eqz
            br_if 1 (;@3;)
            local.get 1
            i32.load offset=24
            local.set 4
            local.get 0
            i32.load offset=8
            local.set 5
            local.get 0
            i32.load offset=16
            local.set 7
            local.get 3
            i32.const 1818388
            i32.store
            local.get 4
            i32.load8_u offset=260
            local.set 6
            local.get 3
            local.get 7
            i32.store offset=852
            local.get 3
            local.get 5
            i32.store offset=848
            local.get 3
            local.get 6
            i32.store8 offset=260
            local.get 3
            i32.const 4
            i32.add
            local.get 4
            i32.const 4
            i32.add
            i32.const 256
            memory.copy
            local.get 3
            i32.const 264
            i32.add
            local.get 4
            i32.const 264
            i32.add
            i32.const 256
            memory.copy
            local.get 3
            i32.const 520
            i32.add
            local.get 4
            i32.const 520
            i32.add
            i32.const 256
            memory.copy
            local.get 3
            i32.const 776
            i32.add
            local.get 4
            i32.const 776
            i32.add
            i32.const 72
            memory.copy
            local.get 0
            local.get 3
            i32.store offset=24
          end
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.load offset=44
              local.tee 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.load offset=4
              i32.eqz
              br_if 0 (;@5;)
              local.get 8
              i32.const 0
              i32.store offset=12
              block  ;; label = @6
                local.get 0
                i32.load offset=44
                local.tee 4
                if (result i32)  ;; label = @7
                  local.get 4
                else
                  block (result i32)  ;; label = @8
                    i32.const 0
                    local.get 8
                    i32.const 12
                    i32.add
                    local.tee 3
                    i32.load
                    i32.const 0
                    i32.gt_s
                    br_if 0 (;@8;)
                    drop
                    i32.const 24
                    call $fn_228
                    local.tee 4
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.const 0
                      i32.store offset=44
                      local.get 3
                      i32.const 7
                      i32.store
                      i32.const 0
                      br 1 (;@8;)
                    end
                    local.get 0
                    local.get 4
                    i32.const 3850
                    i32.const 3849
                    i32.const 1
                    local.get 3
                    call $fn_1713
                    local.tee 4
                    i32.store offset=44
                    i32.const 1
                    local.get 3
                    i32.load
                    i32.const 0
                    i32.le_s
                    br_if 0 (;@8;)
                    drop
                    local.get 4
                    local.get 4
                    i32.load
                    i32.load offset=4
                    call_indirect (type 0)
                    local.get 0
                    i32.const 0
                    i32.store offset=44
                    i32.const 0
                  end
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 1
                  i32.load offset=44
                  local.set 3
                  local.get 0
                  i32.load offset=44
                end
                local.get 3
                local.get 8
                i32.const 12
                i32.add
                call $fn_5033
                local.get 8
                i32.load offset=12
                i32.const 0
                i32.le_s
                br_if 2 (;@4;)
              end
              local.get 0
              call $fn_1708
              br 4 (;@1;)
            end
            local.get 0
            i32.load offset=44
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.load offset=4
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            call $fn_780
          end
          block  ;; label = @4
            local.get 2
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=48
            i32.eqz
            br_if 0 (;@4;)
            i32.const 320
            call $fn_228
            local.tee 2
            i32.eqz
            br_if 2 (;@2;)
            local.get 0
            block (result i32)  ;; label = @5
              local.get 1
              i32.load offset=48
              local.set 4
              local.get 0
              i32.load offset=44
              local.set 5
              local.get 2
              i32.const 4
              i32.add
              local.tee 3
              i64.const 0
              i64.store offset=24 align=4
              local.get 3
              i32.const 0
              i32.store8 offset=20
              local.get 3
              i64.const 4294967321
              i64.store offset=12 align=4
              local.get 3
              local.get 3
              i32.const 52
              i32.add
              i32.store offset=8
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=32 align=4
              local.get 3
              i32.const 0
              i32.store offset=48
              local.get 3
              i32.const 1818476
              i32.store offset=4
              local.get 3
              i32.const 1818420
              i32.store
              local.get 3
              local.get 4
              i32.const 4
              i32.add
              local.tee 6
              i32.const 0
              call $fn_2430
              local.set 3
              local.get 2
              i32.const 0
              i32.store offset=172
              local.get 2
              i64.const 0
              i64.store offset=164 align=4
              local.get 2
              local.get 5
              i32.store offset=160
              local.get 2
              i32.const 0
              i32.store offset=156
              local.get 2
              local.get 4
              i32.load offset=176
              local.tee 7
              i32.store offset=176
              local.get 2
              local.get 4
              i32.load offset=180
              i32.store offset=180
              local.get 4
              i32.load offset=184
              local.set 9
              local.get 2
              i32.const 1
              i32.store8 offset=188
              local.get 2
              local.get 9
              i32.store offset=184
              local.get 6
              local.get 4
              i32.load offset=156
              local.tee 9
              i32.ne
              if  ;; label = @6
                local.get 9
                call $fn_4968
                local.set 3
                local.get 2
                i32.load offset=176
                local.set 7
                local.get 2
                i32.load offset=160
                local.set 5
              end
              local.get 2
              local.get 3
              i32.store offset=156
              block  ;; label = @6
                block  ;; label = @7
                  local.get 7
                  local.get 5
                  i32.load offset=4
                  local.tee 6
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 5
                  i32.const 128
                  i32.le_s
                  if  ;; label = @8
                    local.get 2
                    local.get 2
                    i32.const 192
                    i32.add
                    local.tee 3
                    i32.store offset=164
                    br 1 (;@7;)
                  end
                  local.get 2
                  local.get 5
                  call $fn_228
                  local.tee 3
                  i32.store offset=164
                  local.get 3
                  br_if 0 (;@7;)
                  local.get 2
                  i64.const 0
                  i64.store offset=180 align=4
                  br 1 (;@6;)
                end
                local.get 2
                local.get 3
                local.get 6
                i32.const 2
                i32.shl
                local.tee 7
                i32.add
                local.tee 6
                i32.store offset=168
                local.get 2
                local.get 6
                local.get 7
                i32.add
                i32.store offset=172
                local.get 5
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                local.get 4
                i32.load offset=164
                local.get 5
                memory.copy
                local.get 2
                br 1 (;@5;)
              end
              local.get 2
            end
            i32.store offset=48
          end
          local.get 0
          i32.load offset=36
          local.tee 2
          if  ;; label = @4
            local.get 2
            call $fn_214
            local.get 0
            i64.const 0
            i64.store offset=36 align=4
          end
          local.get 1
          i32.load offset=36
          local.tee 2
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          local.get 2
          local.get 1
          i32.load offset=40
          call $fn_4969
          br 2 (;@1;)
        end
        local.get 0
        i32.const 0
        i32.store offset=24
        local.get 0
        call $fn_1708
        br 1 (;@1;)
      end
      local.get 0
      i32.const 0
      i32.store offset=48
      local.get 0
      call $fn_1708
    end
    local.get 8
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 2431
  (func $fn_2431 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=24
      local.get 0
      i32.load offset=48
      i32.or
      br_if 0 (;@1;)
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=20
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load offset=16
      local.get 2
      i32.add
      call $fn_3204
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=28
      local.tee 9
      i32.const 4
      i32.sub
      local.set 10
      local.get 1
      i32.load
      local.set 4
      local.get 0
      i32.load offset=8
      local.tee 8
      i32.load
      local.set 2
      i32.const 1
      local.set 5
      i32.const 1
      local.set 6
      loop  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 7
                  br_table 0 (;@7;) 2 (;@5;) 3 (;@4;) 1 (;@6;) 5 (;@2;)
                end
                local.get 2
                local.get 4
                i32.lt_s
                if  ;; label = @7
                  block (result i32)  ;; label = @8
                    block  ;; label = @9
                      local.get 3
                      i32.const 0
                      i32.le_s
                      br_if 0 (;@9;)
                      local.get 2
                      local.get 10
                      local.get 3
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      local.tee 7
                      i32.gt_s
                      br_if 0 (;@9;)
                      local.get 3
                      i32.const 1
                      i32.sub
                      local.set 3
                      local.get 8
                      local.get 5
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      local.tee 2
                      local.get 7
                      local.get 2
                      local.get 7
                      i32.gt_s
                      select
                      br 1 (;@8;)
                    end
                    local.get 9
                    local.get 3
                    i32.const 2
                    i32.shl
                    i32.add
                    local.get 2
                    i32.store
                    local.get 3
                    i32.const 1
                    i32.add
                    local.set 3
                    local.get 8
                    local.get 5
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                  end
                  local.set 2
                  i32.const 1
                  local.set 7
                  local.get 5
                  i32.const 1
                  i32.add
                  local.set 5
                  br 5 (;@2;)
                end
                local.get 2
                local.get 4
                i32.gt_s
                if  ;; label = @7
                  block (result i32)  ;; label = @8
                    block  ;; label = @9
                      local.get 3
                      i32.const 0
                      i32.le_s
                      br_if 0 (;@9;)
                      local.get 4
                      local.get 10
                      local.get 3
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      local.tee 7
                      i32.gt_s
                      br_if 0 (;@9;)
                      local.get 3
                      i32.const 1
                      i32.sub
                      local.set 3
                      local.get 1
                      local.get 6
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      local.tee 4
                      local.get 7
                      local.get 4
                      local.get 7
                      i32.gt_s
                      select
                      br 1 (;@8;)
                    end
                    local.get 9
                    local.get 3
                    i32.const 2
                    i32.shl
                    i32.add
                    local.get 4
                    i32.store
                    local.get 3
                    i32.const 1
                    i32.add
                    local.set 3
                    local.get 1
                    local.get 6
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                  end
                  local.set 4
                  local.get 6
                  i32.const 1
                  i32.add
                  local.set 6
                  i32.const 2
                  local.set 7
                  br 5 (;@2;)
                end
                local.get 2
                i32.const 1114112
                i32.eq
                br_if 3 (;@3;)
                block (result i32)  ;; label = @7
                  block  ;; label = @8
                    local.get 3
                    i32.const 0
                    i32.le_s
                    br_if 0 (;@8;)
                    local.get 2
                    local.get 10
                    local.get 3
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    local.tee 4
                    i32.gt_s
                    br_if 0 (;@8;)
                    local.get 3
                    i32.const 1
                    i32.sub
                    local.set 3
                    local.get 8
                    local.get 5
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    local.tee 2
                    local.get 4
                    local.get 2
                    local.get 4
                    i32.gt_s
                    select
                    br 1 (;@7;)
                  end
                  local.get 9
                  local.get 3
                  i32.const 2
                  i32.shl
                  i32.add
                  local.get 2
                  i32.store
                  local.get 3
                  i32.const 1
                  i32.add
                  local.set 3
                  local.get 8
                  local.get 5
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                end
                local.set 2
                local.get 5
                i32.const 1
                i32.add
                local.set 5
                local.get 1
                local.get 6
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.set 4
                i32.const 3
                local.set 7
                local.get 6
                i32.const 1
                i32.add
                local.set 6
                br 4 (;@2;)
              end
              block  ;; label = @6
                local.get 2
                local.get 4
                i32.ge_s
                if  ;; label = @7
                  local.get 2
                  i32.const 1114112
                  i32.ne
                  br_if 1 (;@6;)
                  br 4 (;@3;)
                end
                local.get 4
                local.tee 2
                i32.const 1114112
                i32.eq
                br_if 3 (;@3;)
              end
              local.get 9
              local.get 3
              i32.const 2
              i32.shl
              i32.add
              local.get 2
              i32.store
              local.get 3
              i32.const 1
              i32.add
              local.set 3
              local.get 1
              local.get 6
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.set 4
              local.get 8
              local.get 5
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.set 2
              i32.const 0
              local.set 7
              local.get 5
              i32.const 1
              i32.add
              local.set 5
              local.get 6
              i32.const 1
              i32.add
              local.set 6
              br 3 (;@2;)
            end
            local.get 2
            local.get 4
            i32.lt_s
            if  ;; label = @5
              local.get 9
              local.get 3
              i32.const 2
              i32.shl
              i32.add
              local.get 2
              i32.store
              local.get 3
              i32.const 1
              i32.add
              local.set 3
              local.get 8
              local.get 5
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.set 2
              i32.const 0
              local.set 7
              local.get 5
              i32.const 1
              i32.add
              local.set 5
              br 3 (;@2;)
            end
            local.get 2
            local.get 4
            i32.gt_s
            if  ;; label = @5
              local.get 1
              local.get 6
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.set 4
              i32.const 3
              local.set 7
              local.get 6
              i32.const 1
              i32.add
              local.set 6
              br 3 (;@2;)
            end
            local.get 2
            i32.const 1114112
            i32.eq
            br_if 1 (;@3;)
            i32.const 2
            local.set 7
            local.get 1
            local.get 6
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.set 4
            local.get 8
            local.get 5
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.set 2
            local.get 5
            i32.const 1
            i32.add
            local.set 5
            local.get 6
            i32.const 1
            i32.add
            local.set 6
            br 2 (;@2;)
          end
          local.get 2
          local.get 4
          i32.gt_s
          if  ;; label = @4
            local.get 9
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            local.get 4
            i32.store
            local.get 3
            i32.const 1
            i32.add
            local.set 3
            local.get 1
            local.get 6
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.set 4
            i32.const 0
            local.set 7
            local.get 6
            i32.const 1
            i32.add
            local.set 6
            br 2 (;@2;)
          end
          local.get 2
          local.get 4
          i32.lt_s
          if  ;; label = @4
            local.get 8
            local.get 5
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.set 2
            i32.const 3
            local.set 7
            local.get 5
            i32.const 1
            i32.add
            local.set 5
            br 2 (;@2;)
          end
          local.get 2
          i32.const 1114112
          i32.eq
          br_if 0 (;@3;)
          i32.const 1
          local.set 7
          local.get 1
          local.get 6
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.set 4
          local.get 8
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.set 2
          local.get 5
          i32.const 1
          i32.add
          local.set 5
          local.get 6
          i32.const 1
          i32.add
          local.set 6
          br 1 (;@2;)
        end
      end
      local.get 9
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 1114112
      i32.store
      local.get 0
      local.get 8
      i32.store offset=28
      local.get 0
      local.get 9
      i32.store offset=8
      local.get 0
      local.get 3
      i32.const 1
      i32.add
      i32.store offset=16
      local.get 0
      i32.load offset=12
      local.set 1
      local.get 0
      local.get 0
      i32.load offset=32
      i32.store offset=12
      local.get 0
      local.get 1
      i32.store offset=32
      local.get 0
      i32.load offset=36
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      call $fn_214
      local.get 0
      i64.const 0
      i64.store offset=36 align=4
    end)
  ;; Function 2432
  ;; Public source: icu::RuleBasedBreakIterator::BreakCache::populateFollowing() | third_party/externals/icu/source/common/rbbi_cache.cpp | match: exact
  (func $fn_2432 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 536
    i32.add
    local.tee 6
    local.get 0
    i32.load offset=12
    local.tee 9
    i32.const 1
    i32.shl
    i32.add
    i32.load16_u
    local.set 11
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.const 24
          i32.add
          local.tee 7
          local.get 9
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 3
          local.get 0
          i32.load offset=4
          local.tee 4
          i32.load offset=244
          local.tee 2
          i32.load offset=32
          i32.ge_s
          br_if 0 (;@3;)
          local.get 3
          local.get 2
          i32.load offset=28
          i32.lt_s
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=8
          local.set 8
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 2
                i32.load offset=24
                local.tee 1
                i32.const 0
                i32.lt_s
                br_if 0 (;@6;)
                local.get 1
                local.get 8
                i32.ge_s
                br_if 0 (;@6;)
                local.get 3
                local.get 2
                i32.load offset=20
                local.tee 5
                local.get 1
                i32.const 2
                i32.shl
                i32.add
                i32.load
                i32.ne
                if  ;; label = @7
                  local.get 2
                  i32.const 0
                  i32.store offset=24
                  br 2 (;@5;)
                end
                local.get 2
                local.get 1
                i32.const 1
                i32.add
                local.tee 1
                i32.store offset=24
                local.get 1
                local.get 8
                i32.ge_u
                br_if 3 (;@3;)
                local.get 5
                local.get 1
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.set 4
                br 2 (;@4;)
              end
              local.get 2
              i32.const 0
              i32.store offset=24
              local.get 8
              i32.const 0
              i32.le_s
              br_if 3 (;@2;)
              local.get 2
              i32.load offset=20
              local.set 5
            end
            i32.const 0
            local.set 1
            loop  ;; label = @5
              local.get 5
              local.get 1
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.tee 4
              local.get 3
              i32.gt_s
              br_if 1 (;@4;)
              local.get 2
              local.get 1
              i32.const 1
              i32.add
              local.tee 1
              i32.store offset=24
              local.get 1
              local.get 8
              i32.ne
              br_if 0 (;@5;)
            end
            br 2 (;@2;)
          end
          local.get 2
          i32.load offset=40
          local.set 2
          local.get 9
          i32.const 1
          i32.add
          i32.const 127
          i32.and
          local.tee 1
          local.get 0
          i32.load offset=8
          i32.eq
          if  ;; label = @4
            local.get 0
            local.get 9
            i32.const 7
            i32.add
            i32.const 127
            i32.and
            i32.store offset=8
          end
          br 2 (;@1;)
        end
        local.get 2
        i32.const -1
        i32.store offset=24
        local.get 4
        local.get 3
        i32.store offset=232
        local.get 4
        call $fn_954
        local.tee 4
        i32.const -1
        i32.eq
        if  ;; label = @3
          i32.const 0
          return
        end
        local.get 0
        i32.load offset=4
        local.tee 1
        i32.load offset=236
        local.set 10
        local.get 1
        i32.load offset=256
        if  ;; label = @3
          local.get 1
          i32.load offset=244
          local.get 3
          local.get 4
          local.get 11
          local.get 10
          call $fn_4979
          block  ;; label = @4
            local.get 3
            local.get 0
            i32.load offset=4
            local.tee 1
            i32.load offset=244
            local.tee 2
            i32.load offset=32
            i32.ge_s
            br_if 0 (;@4;)
            local.get 3
            local.get 2
            i32.load offset=28
            i32.lt_s
            br_if 0 (;@4;)
            local.get 2
            i32.load offset=8
            local.set 8
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  i32.load offset=24
                  local.tee 9
                  i32.const 0
                  i32.lt_s
                  br_if 0 (;@7;)
                  local.get 8
                  local.get 9
                  i32.le_s
                  br_if 0 (;@7;)
                  local.get 3
                  local.get 2
                  i32.load offset=20
                  local.tee 5
                  local.get 9
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  i32.ne
                  if  ;; label = @8
                    local.get 2
                    i32.const 0
                    i32.store offset=24
                    br 2 (;@6;)
                  end
                  local.get 2
                  local.get 9
                  i32.const 1
                  i32.add
                  local.tee 3
                  i32.store offset=24
                  local.get 3
                  local.get 8
                  i32.ge_u
                  br_if 3 (;@4;)
                  local.get 5
                  local.get 3
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.set 4
                  br 2 (;@5;)
                end
                local.get 2
                i32.const 0
                i32.store offset=24
                local.get 8
                i32.const 0
                i32.le_s
                br_if 4 (;@2;)
                local.get 2
                i32.load offset=20
                local.set 5
              end
              i32.const 0
              local.set 1
              loop  ;; label = @6
                local.get 5
                local.get 1
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.tee 4
                local.get 3
                i32.gt_s
                br_if 1 (;@5;)
                local.get 2
                local.get 1
                i32.const 1
                i32.add
                local.tee 1
                i32.store offset=24
                local.get 1
                local.get 8
                i32.ne
                br_if 0 (;@6;)
              end
              br 3 (;@2;)
            end
            local.get 2
            i32.load offset=40
            local.set 2
            local.get 0
            i32.load offset=12
            local.tee 3
            i32.const 1
            i32.add
            i32.const 127
            i32.and
            local.tee 1
            local.get 0
            i32.load offset=8
            i32.eq
            if  ;; label = @5
              local.get 0
              local.get 3
              i32.const 7
              i32.add
              i32.const 127
              i32.and
              i32.store offset=8
            end
            br 3 (;@1;)
          end
          local.get 2
          i32.const -1
          i32.store offset=24
        end
        local.get 0
        i32.load offset=12
        local.tee 3
        i32.const 1
        i32.add
        i32.const 127
        i32.and
        local.tee 2
        local.get 0
        i32.load offset=8
        i32.eq
        if  ;; label = @3
          local.get 0
          local.get 3
          i32.const 7
          i32.add
          i32.const 127
          i32.and
          i32.store offset=8
        end
        local.get 7
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        local.get 4
        i32.store
        local.get 6
        local.get 2
        i32.const 1
        i32.shl
        i32.add
        local.get 10
        i32.store16
        local.get 0
        local.get 2
        i32.store offset=20
        local.get 0
        local.get 2
        i32.store offset=12
        local.get 0
        local.get 4
        i32.store offset=16
        block  ;; label = @3
          local.get 1
          call $fn_954
          local.tee 3
          i32.const -1
          i32.eq
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=4
          local.tee 2
          i32.load offset=256
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=236
          local.set 5
          local.get 0
          i32.load offset=12
          local.tee 4
          i32.const 1
          i32.add
          i32.const 127
          i32.and
          local.tee 1
          local.get 0
          i32.load offset=8
          i32.eq
          if  ;; label = @4
            local.get 0
            local.get 4
            i32.const 7
            i32.add
            i32.const 127
            i32.and
            i32.store offset=8
          end
          local.get 7
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          local.get 3
          i32.store
          local.get 6
          local.get 1
          i32.const 1
          i32.shl
          i32.add
          local.get 5
          i32.store16
          local.get 0
          local.get 1
          i32.store offset=12
          local.get 2
          call $fn_954
          local.tee 3
          i32.const -1
          i32.eq
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=4
          local.tee 2
          i32.load offset=256
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=236
          local.set 5
          local.get 0
          i32.load offset=12
          local.tee 4
          i32.const 1
          i32.add
          i32.const 127
          i32.and
          local.tee 1
          local.get 0
          i32.load offset=8
          i32.eq
          if  ;; label = @4
            local.get 0
            local.get 4
            i32.const 7
            i32.add
            i32.const 127
            i32.and
            i32.store offset=8
          end
          local.get 7
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          local.get 3
          i32.store
          local.get 6
          local.get 1
          i32.const 1
          i32.shl
          i32.add
          local.get 5
          i32.store16
          local.get 0
          local.get 1
          i32.store offset=12
          local.get 2
          call $fn_954
          local.tee 3
          i32.const -1
          i32.eq
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=4
          local.tee 2
          i32.load offset=256
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=236
          local.set 5
          local.get 0
          i32.load offset=12
          local.tee 4
          i32.const 1
          i32.add
          i32.const 127
          i32.and
          local.tee 1
          local.get 0
          i32.load offset=8
          i32.eq
          if  ;; label = @4
            local.get 0
            local.get 4
            i32.const 7
            i32.add
            i32.const 127
            i32.and
            i32.store offset=8
          end
          local.get 7
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          local.get 3
          i32.store
          local.get 6
          local.get 1
          i32.const 1
          i32.shl
          i32.add
          local.get 5
          i32.store16
          local.get 0
          local.get 1
          i32.store offset=12
          local.get 2
          call $fn_954
          local.tee 3
          i32.const -1
          i32.eq
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=4
          local.tee 2
          i32.load offset=256
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=236
          local.set 5
          local.get 0
          i32.load offset=12
          local.tee 4
          i32.const 1
          i32.add
          i32.const 127
          i32.and
          local.tee 1
          local.get 0
          i32.load offset=8
          i32.eq
          if  ;; label = @4
            local.get 0
            local.get 4
            i32.const 7
            i32.add
            i32.const 127
            i32.and
            i32.store offset=8
          end
          local.get 7
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          local.get 3
          i32.store
          local.get 6
          local.get 1
          i32.const 1
          i32.shl
          i32.add
          local.get 5
          i32.store16
          local.get 0
          local.get 1
          i32.store offset=12
          local.get 2
          call $fn_954
          local.tee 3
          i32.const -1
          i32.eq
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=4
          local.tee 2
          i32.load offset=256
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=236
          local.set 5
          local.get 0
          i32.load offset=12
          local.tee 4
          i32.const 1
          i32.add
          i32.const 127
          i32.and
          local.tee 1
          local.get 0
          i32.load offset=8
          i32.eq
          if  ;; label = @4
            local.get 0
            local.get 4
            i32.const 7
            i32.add
            i32.const 127
            i32.and
            i32.store offset=8
          end
          local.get 7
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          local.get 3
          i32.store
          local.get 6
          local.get 1
          i32.const 1
          i32.shl
          i32.add
          local.get 5
          i32.store16
          local.get 0
          local.get 1
          i32.store offset=12
          local.get 2
          call $fn_954
          local.tee 2
          i32.const -1
          i32.eq
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=4
          local.tee 1
          i32.load offset=256
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=236
          local.set 3
          local.get 0
          i32.load offset=12
          local.tee 5
          i32.const 1
          i32.add
          i32.const 127
          i32.and
          local.tee 1
          local.get 0
          i32.load offset=8
          i32.eq
          if  ;; label = @4
            local.get 0
            local.get 5
            i32.const 7
            i32.add
            i32.const 127
            i32.and
            i32.store offset=8
          end
          local.get 7
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          local.get 2
          i32.store
          local.get 6
          local.get 1
          i32.const 1
          i32.shl
          i32.add
          local.get 3
          i32.store16
          local.get 0
          local.get 1
          i32.store offset=12
        end
        i32.const 1
        return
      end
      call $fn_225
      unreachable
    end
    local.get 7
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    local.get 4
    i32.store
    local.get 6
    local.get 1
    i32.const 1
    i32.shl
    i32.add
    local.get 2
    i32.store16
    local.get 0
    local.get 1
    i32.store offset=20
    local.get 0
    local.get 1
    i32.store offset=12
    local.get 0
    local.get 4
    i32.store offset=16
    i32.const 1)
  ;; Function 2433
  ;; Public source: icu::RuleBasedBreakIterator::BreakCache::populateNear(int, UErrorCode&) | third_party/externals/icu/source/common/rbbi_cache.cpp | match: close
  (func $fn_2433 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.const 24
        i32.add
        local.tee 6
        local.get 0
        i32.load offset=8
        i32.const 2
        i32.shl
        i32.add
        i32.load
        i32.const 15
        i32.sub
        local.get 1
        i32.lt_s
        if  ;; label = @3
          local.get 1
          local.get 6
          local.get 0
          i32.load offset=12
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 3
          i32.const 15
          i32.add
          i32.lt_s
          br_if 1 (;@2;)
        end
        block  ;; label = @3
          local.get 1
          i32.const 16
          i32.lt_s
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=4
          local.get 1
          call $fn_4908
          local.set 7
          local.get 1
          local.get 6
          local.get 0
          i32.load offset=12
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 3
          i32.gt_s
          local.get 3
          local.get 7
          i32.const 15
          i32.sub
          i32.ge_s
          i32.and
          br_if 1 (;@2;)
          local.get 7
          i32.const 15
          i32.ge_s
          if  ;; label = @4
            local.get 0
            i32.load offset=4
            local.tee 3
            local.get 7
            i32.store offset=232
            block  ;; label = @5
              local.get 3
              call $fn_954
              local.tee 4
              i32.const -1
              i32.ne
              if  ;; label = @6
                local.get 4
                local.get 7
                i32.const 4
                i32.add
                i32.gt_s
                br_if 1 (;@5;)
                local.get 0
                i32.load offset=4
                i32.const 112
                i32.add
                local.get 4
                i64.extend_i32_s
                call $fn_297
                local.get 0
                i32.load offset=4
                i32.const 112
                i32.add
                call $fn_5058
                local.get 7
                i64.extend_i32_u
                i64.ne
                br_if 1 (;@5;)
                local.get 0
                i32.load offset=4
                call $fn_954
                local.tee 4
                i32.const -1
                i32.ne
                br_if 1 (;@5;)
              end
              local.get 0
              i32.load offset=4
              i32.const 112
              i32.add
              local.tee 3
              local.get 3
              i32.load offset=52
              i32.load offset=20
              call_indirect (type 16)
              i32.wrap_i64
              local.set 4
            end
            local.get 0
            i32.load offset=4
            i32.load offset=236
            local.set 5
            br 1 (;@3;)
          end
          local.get 6
          local.get 0
          i32.load offset=8
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.get 1
          i32.const 15
          i32.add
          i32.le_s
          br_if 1 (;@2;)
        end
        local.get 0
        local.get 5
        i32.store16 offset=536
        local.get 0
        local.get 4
        i32.store offset=24
        local.get 0
        i32.const 0
        i32.store offset=20
        local.get 0
        local.get 4
        i32.store offset=16
        local.get 0
        i64.const 0
        i64.store offset=8 align=4
        local.get 4
        local.set 3
      end
      local.get 1
      local.get 3
      i32.gt_s
      if  ;; label = @2
        block  ;; label = @3
          loop  ;; label = @4
            local.get 6
            local.get 0
            i32.load offset=12
            local.tee 3
            i32.const 2
            i32.shl
            i32.add
            local.tee 4
            i32.load
            local.get 1
            i32.ge_s
            br_if 1 (;@3;)
            local.get 0
            call $fn_2432
            br_if 0 (;@4;)
          end
          call $fn_225
          unreachable
        end
        local.get 0
        local.get 3
        i32.store offset=20
        local.get 0
        local.get 4
        i32.load
        local.tee 8
        i32.store offset=16
        local.get 1
        local.get 8
        i32.ge_s
        if  ;; label = @3
          i32.const 1
          return
        end
        local.get 0
        i32.const 536
        i32.add
        local.set 7
        local.get 2
        i32.load
        local.set 5
        loop  ;; label = @3
          block  ;; label = @4
            local.get 5
            i32.const 0
            i32.gt_s
            if  ;; label = @5
              local.get 3
              local.set 4
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 0
              i32.load offset=8
              local.get 3
              i32.eq
              if  ;; label = @6
                local.get 0
                local.get 2
                call $fn_1990
                local.get 0
                i32.load offset=16
                local.set 8
                local.get 0
                i32.load offset=20
                local.set 4
                br 1 (;@5;)
              end
              local.get 0
              local.get 3
              i32.const 1
              i32.sub
              i32.const 127
              i32.and
              local.tee 4
              i32.store offset=20
              local.get 0
              local.get 6
              local.get 4
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.tee 8
              i32.store offset=16
            end
            local.get 0
            i32.load offset=4
            local.tee 5
            local.get 8
            i32.store offset=232
            local.get 5
            local.get 3
            local.get 4
            i32.eq
            i32.store8 offset=288
            local.get 5
            local.get 7
            local.get 4
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            i32.store offset=236
          end
          local.get 1
          local.get 8
          i32.lt_s
          if  ;; label = @4
            local.get 2
            i32.load
            local.set 5
            local.get 4
            local.set 3
            br 1 (;@3;)
          end
        end
        i32.const 1
        return
      end
      i32.const 1
      local.set 8
      local.get 6
      local.get 0
      i32.load offset=8
      i32.const 2
      i32.shl
      i32.add
      i32.load
      local.get 1
      i32.le_s
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        local.get 2
        call $fn_1990
        local.get 6
        local.get 0
        i32.load offset=8
        local.tee 3
        i32.const 2
        i32.shl
        i32.add
        local.tee 4
        i32.load
        local.get 1
        i32.gt_s
        br_if 0 (;@2;)
      end
      local.get 0
      local.get 3
      i32.store offset=20
      local.get 0
      local.get 4
      i32.load
      local.tee 4
      i32.store offset=16
      local.get 1
      local.get 4
      i32.gt_s
      if  ;; label = @2
        local.get 0
        i32.const 536
        i32.add
        local.set 7
        loop  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=12
            local.get 3
            i32.eq
            if  ;; label = @5
              local.get 0
              call $fn_2432
              local.set 3
              local.get 0
              i32.load offset=4
              local.tee 5
              local.get 3
              i32.const 1
              i32.xor
              i32.store8 offset=288
              local.get 5
              local.get 0
              i32.load offset=16
              local.tee 4
              i32.store offset=232
              local.get 0
              i32.load offset=20
              local.set 3
              br 1 (;@4;)
            end
            local.get 0
            local.get 3
            i32.const 1
            i32.add
            i32.const 127
            i32.and
            local.tee 3
            i32.store offset=20
            local.get 0
            i32.load offset=4
            local.tee 5
            local.get 6
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.tee 4
            i32.store offset=232
            local.get 0
            local.get 4
            i32.store offset=16
          end
          local.get 5
          local.get 7
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          i32.load16_u
          i32.store offset=236
          local.get 1
          local.get 4
          i32.gt_s
          br_if 0 (;@3;)
        end
      end
      local.get 1
      local.get 4
      i32.ge_s
      br_if 0 (;@1;)
      local.get 2
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load offset=8
        local.get 3
        i32.eq
        if  ;; label = @3
          local.get 0
          local.get 2
          call $fn_1990
          local.get 0
          i32.load offset=16
          local.set 4
          local.get 0
          i32.load offset=20
          local.set 1
          br 1 (;@2;)
        end
        local.get 0
        local.get 3
        i32.const 1
        i32.sub
        i32.const 127
        i32.and
        local.tee 1
        i32.store offset=20
        local.get 0
        local.get 6
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 4
        i32.store offset=16
      end
      local.get 0
      i32.load offset=4
      local.tee 2
      local.get 4
      i32.store offset=232
      local.get 2
      local.get 1
      local.get 3
      i32.eq
      i32.store8 offset=288
      local.get 2
      local.get 0
      local.get 1
      i32.const 1
      i32.shl
      i32.add
      i32.load16_u offset=536
      i32.store offset=236
    end
    local.get 8)
  ;; Function 2434
  ;; Public source: (anonymous namespace)::_canonicalize(std::__2::basic_string_view<char, std::__2::char_traits<char>>, icu::ByteSink&, unsigned int, UErrorCode&) | third_party/externals/icu/source/common/uloc.cpp | match: close
  (func $fn_2434 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 416
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 3
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 4
      i32.const 0
      i32.store offset=412
      local.get 4
      i32.const 40
      i32.store offset=364
      local.get 4
      i32.const 0
      i32.store16 offset=368
      local.get 4
      local.get 4
      i32.const 369
      i32.add
      i32.store offset=360
      local.get 4
      i32.const 0
      i32.store offset=356
      local.get 4
      i32.const 40
      i32.store offset=308
      local.get 4
      local.get 4
      i32.const 313
      i32.add
      i32.store offset=304
      local.get 4
      i32.const 0
      i32.store16 offset=312
      local.get 0
      i32.load
      local.set 8
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        local.tee 7
        i32.eqz
        br_if 0 (;@2;)
        local.get 8
        i32.const 64
        local.get 7
        call $fn_471
        local.set 5
        local.get 7
        i32.const 0
        i32.le_s
        if  ;; label = @3
          local.get 7
          local.set 5
          br 1 (;@2;)
        end
        local.get 5
        i32.eqz
        local.get 5
        local.get 8
        i32.sub
        i32.const -1
        i32.eq
        i32.or
        i32.eqz
        if  ;; label = @3
          local.get 7
          local.set 5
          br 1 (;@2;)
        end
        local.get 7
        i32.const 1
        i32.and
        local.set 12
        block  ;; label = @3
          local.get 7
          i32.const 1
          i32.eq
          if  ;; label = @4
            i32.const 0
            local.set 5
            local.get 7
            local.set 6
            br 1 (;@3;)
          end
          local.get 8
          i32.const 1
          i32.add
          local.set 13
          local.get 7
          i32.const 2147483646
          i32.and
          local.set 15
          i32.const 1
          local.set 11
          i32.const 0
          local.set 5
          local.get 7
          local.set 6
          loop  ;; label = @4
            block (result i32)  ;; label = @5
              block  ;; label = @6
                local.get 8
                local.get 9
                i32.add
                i32.load8_u
                local.tee 14
                i32.const 45
                i32.eq
                br_if 0 (;@6;)
                local.get 14
                i32.const 95
                i32.eq
                br_if 0 (;@6;)
                i32.const 1
                local.get 5
                i32.const 1
                i32.add
                local.get 11
                select
                local.set 5
                i32.const 0
                br 1 (;@5;)
              end
              local.get 5
              local.get 6
              local.get 5
              local.get 6
              i32.lt_s
              select
              local.get 6
              local.get 5
              select
              local.set 6
              i32.const 1
            end
            local.set 11
            block (result i32)  ;; label = @5
              local.get 9
              local.get 13
              i32.add
              i32.load8_u
              local.tee 14
              i32.const 95
              i32.ne
              local.get 14
              i32.const 45
              i32.ne
              i32.and
              i32.eqz
              if  ;; label = @6
                local.get 5
                local.get 6
                local.get 5
                local.get 6
                i32.lt_s
                select
                local.get 6
                local.get 5
                select
                local.set 6
                i32.const 1
                br 1 (;@5;)
              end
              i32.const 1
              local.get 5
              i32.const 1
              i32.add
              local.get 11
              select
              local.set 5
              i32.const 0
            end
            local.set 11
            local.get 9
            i32.const 2
            i32.add
            local.set 9
            local.get 10
            i32.const 2
            i32.add
            local.tee 10
            local.get 15
            i32.ne
            br_if 0 (;@4;)
          end
        end
        block  ;; label = @3
          local.get 12
          i32.eqz
          br_if 0 (;@3;)
          local.get 8
          local.get 9
          i32.add
          i32.load8_u
          local.tee 9
          i32.const 95
          i32.ne
          local.get 9
          i32.const 45
          i32.ne
          i32.and
          br_if 0 (;@3;)
          local.get 5
          local.get 6
          local.get 5
          local.get 6
          i32.lt_s
          select
          local.get 6
          local.get 5
          select
          local.set 6
        end
        i32.const 1
        local.set 5
        local.get 6
        i32.const 1
        i32.ne
        if  ;; label = @3
          local.get 7
          local.set 5
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 7
          i32.const 1
          i32.eq
          br_if 0 (;@3;)
          local.get 8
          i32.const 95
          local.get 7
          call $fn_471
          local.tee 5
          i32.eqz
          if  ;; label = @4
            local.get 7
            local.set 5
            br 1 (;@3;)
          end
          local.get 5
          local.get 8
          i32.sub
          i32.const -1
          i32.eq
          if  ;; label = @4
            local.get 7
            local.set 5
            br 1 (;@3;)
          end
          local.get 8
          i32.load8_u offset=1
          local.tee 5
          i32.const 45
          i32.eq
          if  ;; label = @4
            local.get 7
            local.set 5
            br 1 (;@3;)
          end
          local.get 5
          i32.const 95
          i32.eq
          if  ;; label = @4
            local.get 7
            local.set 5
            br 1 (;@3;)
          end
          local.get 4
          i32.const 304
          i32.add
          local.get 0
          i64.load align=4
          local.tee 16
          i32.wrap_i64
          local.get 16
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          local.get 3
          call $fn_278
          drop
          local.get 3
          i32.load
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            local.get 7
            local.set 5
            br 1 (;@3;)
          end
          local.get 4
          i32.load offset=304
          local.set 6
          loop  ;; label = @4
            block  ;; label = @5
              local.get 6
              i32.load8_u
              local.tee 0
              i32.const 95
              i32.ne
              if  ;; label = @6
                local.get 0
                br_if 1 (;@5;)
                local.get 4
                i32.load offset=356
                local.set 5
                local.get 4
                i32.load offset=304
                local.set 8
                br 3 (;@3;)
              end
              local.get 6
              i32.const 45
              i32.store8
            end
            local.get 6
            i32.const 1
            i32.add
            local.set 6
            br 0 (;@4;)
          end
          unreachable
        end
        local.get 4
        i32.const 248
        i32.add
        local.tee 0
        local.get 8
        local.get 5
        i32.const 0
        local.get 3
        call $fn_2446
        local.get 4
        i32.const 360
        i32.add
        local.get 0
        call $fn_1487
        local.get 4
        i32.load8_u offset=256
        if  ;; label = @3
          local.get 4
          i32.load offset=248
          call $fn_214
        end
        local.get 3
        i32.load
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        local.get 4
        i32.load offset=360
        local.get 8
        local.get 4
        i32.load offset=412
        local.tee 0
        select
        local.set 8
        local.get 0
        local.get 5
        local.get 0
        select
        local.set 5
      end
      local.get 4
      i32.const 0
      i32.store offset=300
      local.get 4
      i32.const 40
      i32.store offset=252
      local.get 4
      i32.const 0
      i32.store16 offset=256
      local.get 4
      local.get 4
      i32.const 257
      i32.add
      i32.store offset=248
      local.get 4
      i32.const 0
      i32.store offset=244
      local.get 4
      i32.const 40
      i32.store offset=196
      local.get 4
      local.get 4
      i32.const 201
      i32.add
      i32.store offset=192
      local.get 4
      i32.const 0
      i32.store16 offset=200
      local.get 4
      i32.const 0
      i32.store offset=188
      local.get 4
      i32.const 40
      i32.store offset=140
      local.get 4
      local.get 4
      i32.const 145
      i32.add
      i32.store offset=136
      local.get 4
      i32.const 0
      i32.store16 offset=144
      local.get 4
      i32.const 0
      i32.store offset=132
      local.get 4
      i32.const 40
      i32.store offset=84
      local.get 4
      local.get 4
      i32.const 89
      i32.add
      i32.store offset=80
      local.get 4
      i32.const 0
      i32.store16 offset=88
      local.get 4
      i32.const 0
      i32.store offset=76
      local.get 4
      local.get 5
      i32.store offset=72
      local.get 4
      local.get 8
      i32.store offset=68
      local.get 4
      local.get 4
      i64.load offset=68 align=4
      i64.store offset=16
      local.get 4
      i32.const 16
      i32.add
      local.get 4
      i32.const 248
      i32.add
      local.tee 7
      local.get 4
      i32.const 192
      i32.add
      local.get 4
      i32.const 136
      i32.add
      local.get 4
      i32.const 80
      i32.add
      local.get 4
      i32.const 76
      i32.add
      local.get 3
      call $fn_2435
      block  ;; label = @2
        local.get 3
        i32.load
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        local.get 4
        i32.load offset=76
        local.tee 0
        local.get 8
        i32.sub
        i32.const 0
        local.get 0
        local.get 8
        i32.gt_u
        select
        local.set 0
        block  ;; label = @3
          block  ;; label = @4
            local.get 5
            i32.const 9
            i32.lt_u
            br_if 0 (;@4;)
            local.get 4
            i32.load offset=300
            i32.const 9
            i32.ne
            br_if 0 (;@4;)
            local.get 8
            i32.const 600241
            i32.const 9
            call $fn_273
            br_if 0 (;@4;)
            i32.const 0
            local.set 6
            local.get 4
            i32.const 0
            i32.store offset=300
            local.get 4
            i32.load offset=248
            i32.const 0
            i32.store8
            local.get 7
            local.get 4
            i32.const 60
            i32.add
            call $fn_777
            call $fn_283
            local.tee 7
            i32.load
            local.get 7
            i32.load offset=4
            local.get 3
            call $fn_278
            drop
            br 1 (;@3;)
          end
          local.get 4
          i32.load offset=244
          if (result i32)  ;; label = @4
            local.get 4
            i32.const 248
            i32.add
            local.tee 7
            i32.const 95
            local.get 3
            call $fn_376
            drop
            local.get 7
            local.get 4
            i32.load offset=192
            local.get 4
            i32.load offset=244
            local.get 3
            call $fn_278
            drop
            i32.const 1
          else
            i32.const 0
          end
          local.set 6
          local.get 4
          i32.load offset=188
          if  ;; label = @4
            local.get 4
            i32.const 248
            i32.add
            local.tee 7
            i32.const 95
            local.get 3
            call $fn_376
            drop
            local.get 7
            local.get 4
            i32.load offset=136
            local.get 4
            i32.load offset=188
            local.get 3
            call $fn_278
            drop
            local.get 6
            i32.const 1
            i32.add
            local.set 6
          end
          local.get 4
          i32.load offset=132
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.load offset=188
          i32.eqz
          if  ;; label = @4
            local.get 4
            i32.const 248
            i32.add
            i32.const 95
            local.get 3
            call $fn_376
            drop
          end
          local.get 6
          i32.const 1
          i32.add
          local.set 6
          local.get 4
          i32.const 248
          i32.add
          local.tee 7
          i32.const 95
          local.get 3
          call $fn_376
          drop
          local.get 7
          local.get 4
          i32.load offset=80
          local.get 4
          i32.load offset=132
          local.get 3
          call $fn_278
          drop
        end
        local.get 5
        local.get 0
        i32.sub
        local.set 5
        local.get 0
        local.get 8
        i32.add
        local.set 9
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block (result i32)  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 2
                            i32.const 1
                            i32.and
                            local.tee 12
                            br_if 0 (;@12;)
                            local.get 5
                            i32.eqz
                            if  ;; label = @13
                              i32.const -1
                              local.set 10
                              i32.const -1
                              local.set 7
                              i32.const 0
                              br 6 (;@7;)
                            end
                            local.get 9
                            i32.load8_u
                            i32.const 46
                            i32.ne
                            br_if 1 (;@11;)
                            local.get 4
                            i32.const 248
                            i32.add
                            i32.const 46
                            local.get 3
                            call $fn_376
                            drop
                            local.get 9
                            i32.const 1
                            i32.add
                            local.set 9
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 5
                                i32.const 1
                                i32.sub
                                local.tee 5
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 9
                                i32.const 64
                                local.get 5
                                call $fn_471
                                local.tee 0
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 0
                                local.get 9
                                i32.sub
                                local.tee 8
                                i32.const -1
                                i32.ne
                                br_if 1 (;@13;)
                              end
                              local.get 5
                              local.set 8
                            end
                            local.get 8
                            i32.const 64
                            i32.gt_u
                            br_if 7 (;@5;)
                            local.get 8
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 4
                            i32.const 248
                            i32.add
                            local.get 9
                            local.get 8
                            local.get 3
                            call $fn_278
                            drop
                            local.get 5
                            local.get 8
                            i32.sub
                            local.set 5
                            local.get 8
                            local.get 9
                            i32.add
                            local.set 9
                          end
                          local.get 5
                          br_if 0 (;@11;)
                          i32.const -1
                          local.set 7
                          i32.const 0
                          local.set 0
                          br 1 (;@10;)
                        end
                        i32.const -1
                        local.set 7
                        i32.const 0
                        local.set 0
                        local.get 9
                        i32.const 64
                        local.get 5
                        call $fn_471
                        local.tee 11
                        br_if 1 (;@9;)
                      end
                      i32.const 0
                      local.set 8
                      i32.const -1
                      local.set 10
                      br 1 (;@8;)
                    end
                    i32.const 0
                    local.set 8
                    i32.const -1
                    local.set 10
                    local.get 11
                    local.get 9
                    i32.sub
                    local.tee 13
                    i32.const -1
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 9
                    local.get 13
                    i32.const 0
                    local.get 9
                    local.get 11
                    i32.lt_u
                    select
                    local.tee 7
                    i32.add
                    local.set 0
                    local.get 5
                    local.get 7
                    i32.sub
                    local.tee 8
                    i32.eqz
                    if  ;; label = @9
                      i32.const 0
                      local.set 8
                      i32.const -1
                      local.set 7
                      br 1 (;@8;)
                    end
                    local.get 0
                    i32.const 61
                    local.get 8
                    call $fn_471
                    local.tee 7
                    local.get 0
                    i32.sub
                    i32.const -1
                    local.get 7
                    select
                    local.set 10
                    local.get 0
                    i32.const 59
                    local.get 8
                    call $fn_471
                    local.tee 7
                    local.get 0
                    i32.sub
                    i32.const -1
                    local.get 7
                    select
                    local.set 7
                  end
                  local.get 8
                  i32.eqz
                  local.get 10
                  i32.const -1
                  i32.ne
                  i32.or
                  local.set 5
                  local.get 12
                  br_if 1 (;@6;)
                  local.get 5
                  br_if 4 (;@3;)
                  local.get 4
                  i32.const 248
                  i32.add
                  local.get 0
                  local.get 8
                  local.get 3
                  call $fn_278
                  drop
                  i32.const -1
                  local.set 10
                  i32.const 0
                end
                local.set 8
                i32.const 0
                local.set 0
                br 3 (;@3;)
              end
              local.get 5
              i32.eqz
              if  ;; label = @6
                block  ;; label = @7
                  local.get 6
                  i32.const 2
                  i32.ge_u
                  if  ;; label = @8
                    local.get 6
                    i32.const 2
                    i32.ne
                    br_if 1 (;@7;)
                    local.get 4
                    i32.load offset=244
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                  i32.const 1
                  local.get 6
                  local.get 6
                  i32.const 1
                  i32.le_u
                  select
                  local.set 5
                  loop  ;; label = @8
                    local.get 4
                    i32.const 248
                    i32.add
                    i32.const 95
                    local.get 3
                    call $fn_376
                    drop
                    local.get 5
                    local.get 6
                    i32.ne
                    local.get 6
                    i32.const 1
                    i32.add
                    local.set 6
                    br_if 0 (;@8;)
                  end
                end
                local.get 4
                i32.const 48
                i32.add
                local.tee 5
                local.get 4
                i32.const 248
                i32.add
                i32.store offset=4
                local.get 5
                i32.const 944060
                i32.store
                local.get 4
                local.get 8
                i32.const 1
                i32.sub
                i32.store offset=44
                local.get 4
                local.get 0
                i32.const 1
                i32.add
                i32.store offset=40
                local.get 4
                local.get 4
                i64.load offset=40 align=4
                i64.store offset=8
                local.get 4
                i32.const 8
                i32.add
                i32.const 64
                local.get 5
                local.get 4
                i32.load offset=132
                i32.const 0
                i32.ne
                local.get 3
                call $fn_4988
                drop
                local.get 3
                i32.load
                i32.const 0
                i32.gt_s
                br_if 4 (;@2;)
              end
              block  ;; label = @6
                local.get 4
                i32.const 48
                i32.add
                i32.const 75934
                call $fn_283
                local.tee 5
                i64.load
                local.tee 16
                i64.const 32
                i64.shr_u
                i32.wrap_i64
                local.tee 6
                local.get 4
                i32.load offset=300
                i32.ne
                br_if 0 (;@6;)
                local.get 16
                i64.const 4294967296
                i64.lt_u
                if  ;; label = @7
                  i32.const 1817920
                  local.set 5
                  i32.const 0
                  local.set 6
                  br 3 (;@4;)
                end
                local.get 4
                i32.load offset=248
                local.get 16
                i32.wrap_i64
                local.get 6
                call $fn_219
                br_if 0 (;@6;)
                i32.const 1817920
                local.set 5
                br 2 (;@4;)
              end
              block  ;; label = @6
                local.get 5
                i32.const 79804
                call $fn_283
                local.tee 5
                i64.load
                local.tee 16
                i64.const 32
                i64.shr_u
                i32.wrap_i64
                local.tee 6
                local.get 4
                i32.load offset=300
                i32.ne
                br_if 0 (;@6;)
                local.get 16
                i64.const 4294967296
                i64.lt_u
                if  ;; label = @7
                  i32.const 1817928
                  local.set 5
                  i32.const 0
                  local.set 6
                  br 3 (;@4;)
                end
                local.get 4
                i32.load offset=248
                local.get 16
                i32.wrap_i64
                local.get 6
                call $fn_219
                br_if 0 (;@6;)
                i32.const 1817928
                local.set 5
                br 2 (;@4;)
              end
              block  ;; label = @6
                local.get 5
                i32.const 79879
                call $fn_283
                local.tee 5
                i64.load
                local.tee 16
                i64.const 32
                i64.shr_u
                i32.wrap_i64
                local.tee 6
                local.get 4
                i32.load offset=300
                i32.ne
                br_if 0 (;@6;)
                local.get 16
                i64.const 4294967296
                i64.lt_u
                if  ;; label = @7
                  i32.const 1817936
                  local.set 5
                  i32.const 0
                  local.set 6
                  br 3 (;@4;)
                end
                local.get 4
                i32.load offset=248
                local.get 16
                i32.wrap_i64
                local.get 6
                call $fn_219
                br_if 0 (;@6;)
                i32.const 1817936
                local.set 5
                br 2 (;@4;)
              end
              block  ;; label = @6
                local.get 5
                i32.const 71098
                call $fn_283
                local.tee 5
                i64.load
                local.tee 16
                i64.const 32
                i64.shr_u
                i32.wrap_i64
                local.tee 6
                local.get 4
                i32.load offset=300
                i32.ne
                br_if 0 (;@6;)
                local.get 16
                i64.const 4294967296
                i64.lt_u
                if  ;; label = @7
                  i32.const 1817944
                  local.set 5
                  i32.const 0
                  local.set 6
                  br 3 (;@4;)
                end
                local.get 4
                i32.load offset=248
                local.get 16
                i32.wrap_i64
                local.get 6
                call $fn_219
                br_if 0 (;@6;)
                i32.const 1817944
                local.set 5
                br 2 (;@4;)
              end
              block  ;; label = @6
                local.get 5
                i32.const 79830
                call $fn_283
                local.tee 5
                i64.load
                local.tee 16
                i64.const 32
                i64.shr_u
                i32.wrap_i64
                local.tee 6
                local.get 4
                i32.load offset=300
                i32.ne
                br_if 0 (;@6;)
                local.get 16
                i64.const 4294967296
                i64.lt_u
                if  ;; label = @7
                  i32.const 1817952
                  local.set 5
                  i32.const 0
                  local.set 6
                  br 3 (;@4;)
                end
                local.get 4
                i32.load offset=248
                local.get 16
                i32.wrap_i64
                local.get 6
                call $fn_219
                br_if 0 (;@6;)
                i32.const 1817952
                local.set 5
                br 2 (;@4;)
              end
              block  ;; label = @6
                local.get 5
                i32.const 77508
                call $fn_283
                local.tee 5
                i64.load
                local.tee 16
                i64.const 32
                i64.shr_u
                i32.wrap_i64
                local.tee 6
                local.get 4
                i32.load offset=300
                i32.ne
                br_if 0 (;@6;)
                local.get 16
                i64.const 4294967296
                i64.lt_u
                if  ;; label = @7
                  i32.const 1817960
                  local.set 5
                  i32.const 0
                  local.set 6
                  br 3 (;@4;)
                end
                local.get 4
                i32.load offset=248
                local.get 16
                i32.wrap_i64
                local.get 6
                call $fn_219
                br_if 0 (;@6;)
                i32.const 1817960
                local.set 5
                br 2 (;@4;)
              end
              block  ;; label = @6
                local.get 5
                i32.const 75923
                call $fn_283
                local.tee 5
                i64.load
                local.tee 16
                i64.const 32
                i64.shr_u
                i32.wrap_i64
                local.tee 6
                local.get 4
                i32.load offset=300
                i32.ne
                br_if 0 (;@6;)
                local.get 16
                i64.const 4294967296
                i64.lt_u
                if  ;; label = @7
                  i32.const 1817968
                  local.set 5
                  i32.const 0
                  local.set 6
                  br 3 (;@4;)
                end
                local.get 4
                i32.load offset=248
                local.get 16
                i32.wrap_i64
                local.get 6
                call $fn_219
                br_if 0 (;@6;)
                i32.const 1817968
                local.set 5
                br 2 (;@4;)
              end
              block  ;; label = @6
                local.get 5
                i32.const 75912
                call $fn_283
                local.tee 5
                i64.load
                local.tee 16
                i64.const 32
                i64.shr_u
                i32.wrap_i64
                local.tee 6
                local.get 4
                i32.load offset=300
                i32.ne
                br_if 0 (;@6;)
                local.get 16
                i64.const 4294967296
                i64.lt_u
                if  ;; label = @7
                  i32.const 1817976
                  local.set 5
                  i32.const 0
                  local.set 6
                  br 3 (;@4;)
                end
                local.get 4
                i32.load offset=248
                local.get 16
                i32.wrap_i64
                local.get 6
                call $fn_219
                br_if 0 (;@6;)
                i32.const 1817976
                local.set 5
                br 2 (;@4;)
              end
              block  ;; label = @6
                local.get 5
                i32.const 71111
                call $fn_283
                local.tee 5
                i64.load
                local.tee 16
                i64.const 32
                i64.shr_u
                i32.wrap_i64
                local.tee 6
                local.get 4
                i32.load offset=300
                i32.ne
                br_if 0 (;@6;)
                local.get 16
                i64.const 4294967296
                i64.lt_u
                if  ;; label = @7
                  i32.const 1817984
                  local.set 5
                  i32.const 0
                  local.set 6
                  br 3 (;@4;)
                end
                local.get 4
                i32.load offset=248
                local.get 16
                i32.wrap_i64
                local.get 6
                call $fn_219
                br_if 0 (;@6;)
                i32.const 1817984
                local.set 5
                br 2 (;@4;)
              end
              local.get 5
              i32.const 78125
              call $fn_283
              i64.load
              local.tee 16
              i64.const 32
              i64.shr_u
              i32.wrap_i64
              local.tee 6
              local.get 4
              i32.load offset=300
              i32.ne
              br_if 2 (;@3;)
              local.get 16
              i64.const 4294967296
              i64.lt_u
              if  ;; label = @6
                i32.const 1817992
                local.set 5
                i32.const 0
                local.set 6
                br 2 (;@4;)
              end
              local.get 4
              i32.load offset=248
              local.get 16
              i32.wrap_i64
              local.get 6
              call $fn_219
              br_if 2 (;@3;)
              i32.const 1817992
              local.set 5
              br 1 (;@4;)
            end
            local.get 3
            i32.const 1
            i32.store
            br 2 (;@2;)
          end
          i32.const 0
          local.get 8
          local.get 6
          select
          br_if 0 (;@3;)
          local.get 4
          i32.const 0
          i32.store offset=300
          local.get 4
          i32.load offset=248
          i32.const 0
          i32.store8
          local.get 4
          i32.const 248
          i32.add
          local.get 4
          i32.const 32
          i32.add
          local.get 5
          i32.load offset=4
          call $fn_283
          local.tee 5
          i32.load
          local.get 5
          i32.load offset=4
          local.get 3
          call $fn_278
          drop
        end
        local.get 1
        local.get 4
        i32.load offset=248
        local.get 4
        i32.load offset=300
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 4)
        local.get 2
        i32.const 1
        i32.gt_u
        br_if 0 (;@2;)
        local.get 10
        i32.const -1
        i32.eq
        br_if 0 (;@2;)
        local.get 8
        i32.eqz
        br_if 0 (;@2;)
        local.get 7
        local.get 10
        i32.le_u
        br_if 0 (;@2;)
        local.get 1
        i32.const 80017
        i32.const 1
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 4)
        local.get 4
        local.get 8
        i32.const 1
        i32.sub
        i32.store offset=28
        local.get 4
        local.get 0
        i32.const 1
        i32.add
        i32.store offset=24
        local.get 4
        local.get 4
        i64.load offset=24 align=4
        i64.store
        local.get 4
        local.get 1
        i32.const 1
        local.get 3
        call $fn_3211
      end
      local.get 4
      i32.load8_u offset=88
      if  ;; label = @2
        local.get 4
        i32.load offset=80
        call $fn_214
      end
      local.get 4
      i32.load8_u offset=144
      if  ;; label = @2
        local.get 4
        i32.load offset=136
        call $fn_214
      end
      local.get 4
      i32.load8_u offset=200
      if  ;; label = @2
        local.get 4
        i32.load offset=192
        call $fn_214
      end
      local.get 4
      i32.load8_u offset=256
      if  ;; label = @2
        local.get 4
        i32.load offset=248
        call $fn_214
      end
      local.get 4
      i32.load8_u offset=312
      if  ;; label = @2
        local.get 4
        i32.load offset=304
        call $fn_214
      end
      local.get 4
      i32.load8_u offset=368
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.load offset=360
      call $fn_214
    end
    local.get 4
    i32.const 416
    i32.add
    global.set 0)
  ;; Function 2435
  ;; Public source: ulocimp_getSubtags(std::__2::basic_string_view<char, std::__2::char_traits<char>>, icu::CharString*, icu::CharString*, icu::CharString*, icu::CharString*, char const**, UErrorCode&) | third_party/externals/icu/source/common/uloc.cpp | match: exact
  (func $fn_2435 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 7
    global.set 0
    block  ;; label = @1
      local.get 6
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 7
      i32.const 0
      i32.store8 offset=60
      local.get 7
      i32.const 0
      i32.store8 offset=52
      local.get 7
      i32.const 0
      i32.store8 offset=48
      local.get 7
      i32.const 0
      i32.store8 offset=40
      local.get 7
      i32.const 0
      i32.store8 offset=36
      local.get 7
      i32.const 0
      i32.store8 offset=28
      local.get 7
      i32.const 0
      i32.store8 offset=24
      local.get 7
      i32.const 0
      i32.store8 offset=16
      local.get 1
      if  ;; label = @2
        local.get 7
        local.get 1
        i32.store offset=56
        local.get 7
        i32.const 944060
        i32.store offset=52
        local.get 7
        i32.const 1
        i32.store8 offset=60
      end
      local.get 2
      if  ;; label = @2
        local.get 7
        local.get 2
        i32.store offset=44
        local.get 7
        i32.const 944060
        i32.store offset=40
        local.get 7
        i32.const 1
        i32.store8 offset=48
      end
      local.get 3
      if  ;; label = @2
        local.get 7
        local.get 3
        i32.store offset=32
        local.get 7
        i32.const 944060
        i32.store offset=28
        local.get 7
        i32.const 1
        i32.store8 offset=36
      end
      block (result i32)  ;; label = @2
        local.get 4
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 4
          local.get 3
          i32.const 0
          i32.ne
          br 1 (;@2;)
        end
        local.get 7
        i32.const 16
        i32.add
        local.tee 1
        local.get 4
        i32.store offset=4
        local.get 1
        i32.const 944060
        i32.store
        local.get 1
        local.set 4
        local.get 7
        i32.const 1
        i32.store8 offset=24
        local.get 7
        i32.load8_u offset=36
      end
      local.set 1
      local.get 7
      local.get 0
      i64.load align=4
      local.tee 8
      i64.store offset=8
      local.get 7
      local.get 8
      i64.store
      local.get 7
      local.get 7
      i32.const 52
      i32.add
      i32.const 0
      local.get 7
      i32.load8_u offset=60
      select
      local.get 7
      i32.const 40
      i32.add
      i32.const 0
      local.get 7
      i32.load8_u offset=48
      select
      local.get 7
      i32.const 28
      i32.add
      i32.const 0
      local.get 1
      i32.const 1
      i32.and
      select
      local.get 4
      local.get 5
      local.get 6
      call $fn_1476
      local.get 7
      i32.load8_u offset=24
      drop
      local.get 7
      i32.load8_u offset=36
      drop
      local.get 7
      i32.load8_u offset=48
      drop
      local.get 7
      i32.load8_u offset=60
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
    end
    local.get 7
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 2436
  ;; Public source: ulocimp_getKeywordValue(char const*, std::__2::basic_string_view<char, std::__2::char_traits<char>>, icu::ByteSink&, UErrorCode&) | third_party/externals/icu/source/common/uloc.cpp | match: close
  (func $fn_2436 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 176
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 3
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        if  ;; label = @3
          local.get 1
          i32.load offset=4
          local.tee 5
          br_if 1 (;@2;)
        end
        local.get 3
        i32.const 1
        i32.store
        br 1 (;@1;)
      end
      local.get 4
      i32.const 0
      i32.store offset=172
      local.get 4
      i32.const 40
      i32.store offset=124
      local.get 4
      i32.const 0
      i32.store16 offset=128
      local.get 4
      local.get 4
      i32.const 129
      i32.add
      i32.store offset=120
      local.get 4
      i32.const -64
      i32.sub
      local.get 1
      i32.load
      local.get 5
      local.get 3
      call $fn_4993
      block  ;; label = @2
        local.get 3
        i32.load
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 0
          call $fn_218
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.const 64
          local.get 1
          call $fn_471
          local.set 5
          local.get 1
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 5
          i32.eqz
          local.get 5
          local.get 0
          i32.sub
          i32.const -1
          i32.eq
          i32.or
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const 1
          i32.and
          local.set 9
          block  ;; label = @4
            local.get 1
            i32.const 1
            i32.eq
            if  ;; label = @5
              i32.const 0
              local.set 5
              br 1 (;@4;)
            end
            local.get 0
            i32.const 1
            i32.add
            local.set 11
            local.get 1
            i32.const 2147483646
            i32.and
            local.set 12
            i32.const 1
            local.set 8
            i32.const 0
            local.set 5
            loop  ;; label = @5
              block (result i32)  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  local.get 6
                  i32.add
                  i32.load8_u
                  local.tee 10
                  i32.const 45
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 10
                  i32.const 95
                  i32.eq
                  br_if 0 (;@7;)
                  i32.const 1
                  local.get 5
                  i32.const 1
                  i32.add
                  local.get 8
                  select
                  local.set 5
                  i32.const 0
                  br 1 (;@6;)
                end
                local.get 5
                local.get 1
                local.get 1
                local.get 5
                i32.gt_s
                select
                local.get 1
                local.get 5
                select
                local.set 1
                i32.const 1
              end
              local.set 8
              block (result i32)  ;; label = @6
                local.get 6
                local.get 11
                i32.add
                i32.load8_u
                local.tee 10
                i32.const 95
                i32.ne
                local.get 10
                i32.const 45
                i32.ne
                i32.and
                i32.eqz
                if  ;; label = @7
                  local.get 5
                  local.get 1
                  local.get 1
                  local.get 5
                  i32.gt_s
                  select
                  local.get 1
                  local.get 5
                  select
                  local.set 1
                  i32.const 1
                  br 1 (;@6;)
                end
                i32.const 1
                local.get 5
                i32.const 1
                i32.add
                local.get 8
                select
                local.set 5
                i32.const 0
              end
              local.set 8
              local.get 6
              i32.const 2
              i32.add
              local.set 6
              local.get 7
              i32.const 2
              i32.add
              local.tee 7
              local.get 12
              i32.ne
              br_if 0 (;@5;)
            end
          end
          block  ;; label = @4
            local.get 9
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            local.get 6
            i32.add
            i32.load8_u
            local.tee 6
            i32.const 95
            i32.ne
            local.get 6
            i32.const 45
            i32.ne
            i32.and
            br_if 0 (;@4;)
            local.get 5
            local.get 1
            local.get 1
            local.get 5
            i32.gt_s
            select
            local.get 1
            local.get 5
            select
            local.set 1
          end
          local.get 1
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          i32.const 8
          i32.add
          local.tee 1
          local.get 0
          i32.const -1
          i32.const 0
          local.get 3
          call $fn_2446
          local.get 4
          i32.const 120
          i32.add
          local.get 1
          call $fn_1487
          local.get 4
          i32.load8_u offset=16
          if  ;; label = @4
            local.get 4
            i32.load offset=8
            call $fn_214
          end
          local.get 3
          i32.load
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
          local.get 4
          i32.load offset=120
          local.get 0
          local.get 4
          i32.load offset=172
          select
          local.set 0
        end
        local.get 0
        call $fn_218
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const 64
        local.get 1
        call $fn_471
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 0
        i32.sub
        local.tee 1
        i32.const -1
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.add
        local.set 0
        local.get 4
        i32.const 17
        i32.add
        local.set 9
        loop  ;; label = @3
          local.get 0
          i32.eqz
          br_if 1 (;@2;)
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.const 1
                  i32.add
                  local.tee 1
                  i32.const 61
                  call $via_make_webgl_gr_context_353
                  local.tee 7
                  i32.eqz
                  br_if 0 (;@7;)
                  loop  ;; label = @8
                    local.get 1
                    local.tee 0
                    i32.const 1
                    i32.add
                    local.set 1
                    local.get 0
                    i32.load8_u
                    i32.const 32
                    i32.eq
                    br_if 0 (;@8;)
                  end
                  local.get 7
                  local.set 5
                  block  ;; label = @8
                    block  ;; label = @9
                      loop  ;; label = @10
                        local.get 5
                        local.tee 1
                        local.get 0
                        i32.le_u
                        br_if 1 (;@9;)
                        local.get 1
                        i32.const 1
                        i32.sub
                        local.tee 5
                        i32.load8_u
                        i32.const 32
                        i32.eq
                        br_if 0 (;@10;)
                      end
                      local.get 4
                      i32.const 0
                      i32.store offset=60
                      local.get 4
                      i32.const 40
                      i32.store offset=12
                      local.get 4
                      local.get 9
                      i32.store offset=8
                      local.get 4
                      i32.const 0
                      i32.store16 offset=16
                      loop  ;; label = @10
                        local.get 0
                        i32.load8_s
                        local.tee 5
                        i32.const 223
                        i32.and
                        i32.const 65
                        i32.sub
                        i32.const 255
                        i32.and
                        i32.const 26
                        i32.ge_u
                        local.get 5
                        i32.const 48
                        i32.sub
                        i32.const 255
                        i32.and
                        i32.const 10
                        i32.ge_u
                        i32.and
                        br_if 5 (;@5;)
                        local.get 4
                        i32.const 8
                        i32.add
                        local.get 5
                        i32.const 32
                        i32.or
                        local.get 5
                        local.get 5
                        i32.const 65
                        i32.sub
                        i32.const 255
                        i32.and
                        i32.const 26
                        i32.lt_u
                        select
                        local.get 3
                        call $fn_376
                        drop
                        local.get 0
                        i32.const 1
                        i32.add
                        local.tee 0
                        local.get 1
                        i32.lt_u
                        br_if 0 (;@10;)
                      end
                      br 1 (;@8;)
                    end
                    local.get 0
                    local.get 1
                    i32.eq
                    br_if 1 (;@7;)
                    local.get 4
                    i32.const 0
                    i32.store offset=60
                    local.get 4
                    i32.const 40
                    i32.store offset=12
                    local.get 4
                    local.get 9
                    i32.store offset=8
                    local.get 4
                    i32.const 0
                    i32.store16 offset=16
                  end
                  i32.const 0
                  local.set 8
                  local.get 3
                  i32.load
                  i32.const 0
                  i32.gt_s
                  br_if 3 (;@4;)
                  local.get 7
                  i32.const 59
                  call $via_make_webgl_gr_context_353
                  local.set 0
                  local.get 4
                  i32.load offset=116
                  local.tee 1
                  local.get 4
                  i32.load offset=60
                  i32.ne
                  if  ;; label = @8
                    i32.const 1
                    local.set 8
                    br 4 (;@4;)
                  end
                  block  ;; label = @8
                    local.get 1
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 4
                    i32.load offset=64
                    local.get 4
                    i32.load offset=8
                    local.get 1
                    call $fn_219
                    i32.eqz
                    br_if 0 (;@8;)
                    i32.const 1
                    local.set 8
                    br 4 (;@4;)
                  end
                  loop  ;; label = @8
                    local.get 7
                    i32.load8_u offset=1
                    local.get 7
                    i32.const 1
                    i32.add
                    local.tee 1
                    local.set 7
                    i32.const 32
                    i32.eq
                    br_if 0 (;@8;)
                  end
                  local.get 0
                  local.set 6
                  local.get 0
                  i32.eqz
                  if  ;; label = @8
                    local.get 1
                    call $fn_218
                    local.get 1
                    i32.add
                    local.set 6
                  end
                  loop  ;; label = @8
                    local.get 6
                    local.tee 5
                    local.get 1
                    i32.le_u
                    br_if 2 (;@6;)
                    local.get 5
                    i32.const 1
                    i32.sub
                    local.tee 6
                    i32.load8_u
                    i32.const 32
                    i32.eq
                    br_if 0 (;@8;)
                  end
                  loop  ;; label = @8
                    local.get 1
                    i32.load8_s
                    local.tee 6
                    i32.const 223
                    i32.and
                    i32.const 65
                    i32.sub
                    i32.const 255
                    i32.and
                    i32.const 26
                    i32.lt_u
                    local.set 7
                    block  ;; label = @9
                      local.get 6
                      i32.const 48
                      i32.sub
                      i32.const 255
                      i32.and
                      i32.const 10
                      i32.lt_u
                      br_if 0 (;@9;)
                      local.get 7
                      br_if 0 (;@9;)
                      local.get 1
                      i32.load8_u
                      local.tee 6
                      i32.const 43
                      i32.sub
                      local.tee 7
                      i32.const 4
                      i32.le_u
                      i32.const 0
                      i32.const 1
                      local.get 7
                      i32.shl
                      i32.const 21
                      i32.and
                      select
                      br_if 0 (;@9;)
                      local.get 6
                      i32.const 95
                      i32.ne
                      br_if 4 (;@5;)
                    end
                    local.get 2
                    local.get 1
                    i32.const 1
                    local.get 2
                    i32.load
                    i32.load offset=8
                    call_indirect (type 4)
                    local.get 1
                    i32.const 1
                    i32.add
                    local.tee 1
                    local.get 5
                    i32.lt_u
                    br_if 0 (;@8;)
                  end
                  br 3 (;@4;)
                end
                local.get 3
                i32.const 1
                i32.store
                br 4 (;@2;)
              end
              local.get 1
              local.get 5
              i32.ne
              br_if 1 (;@4;)
            end
            local.get 3
            i32.const 1
            i32.store
            i32.const 0
            local.set 8
          end
          local.get 4
          i32.load8_u offset=16
          if  ;; label = @4
            local.get 4
            i32.load offset=8
            call $fn_214
          end
          local.get 8
          br_if 0 (;@3;)
        end
      end
      local.get 4
      i32.load8_u offset=72
      if  ;; label = @2
        local.get 4
        i32.load offset=64
        call $fn_214
      end
      local.get 4
      i32.load8_u offset=128
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.load offset=120
      call $fn_214
    end
    local.get 4
    i32.const 176
    i32.add
    global.set 0)
  ;; Function 2437
  ;; Public source: locale_getKeywordsStart | third_party/externals/icu/source/common/uloc.cpp | match: exact
  (func $fn_2437 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 1
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    i32.load
    local.tee 0
    i32.const 64
    local.get 1
    call $fn_471
    local.tee 1
    i32.const 0
    local.get 1
    local.get 0
    i32.sub
    i32.const -1
    i32.ne
    select
    i32.const 0
    local.get 1
    select)
  ;; Function 2438
  ;; Public source: (anonymous namespace)::init() | third_party/externals/icu/source/common/uloc_keytype.cpp | match: close
  (func $fn_2438 (type 19) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    global.get 0
    i32.const 176
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    i32.const 0
    i32.store offset=28
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                i32.const 1856824
                i32.atomic.load
                i32.const 2
                i32.eq
                br_if 0 (;@6;)
                i32.const 1856824
                call $fn_467
                i32.eqz
                br_if 0 (;@6;)
                i32.const 5
                i32.const 3862
                call $fn_490
                i32.const 1856820
                i32.const 3864
                i32.const 3863
                i32.const 0
                i32.const 4
                local.get 1
                i32.const 28
                i32.add
                local.tee 0
                call $fn_450
                i32.store
                i32.const 0
                i32.const 69874
                i32.const 2
                local.get 0
                call $fn_779
                local.tee 21
                i32.const 45720
                i32.const 0
                local.get 0
                call $fn_641
                local.set 18
                local.get 21
                i32.const 45770
                i32.const 0
                local.get 0
                call $fn_641
                local.set 28
                local.get 1
                i32.load offset=28
                i32.const 0
                i32.gt_s
                br_if 4 (;@2;)
                local.get 1
                i32.const 0
                i32.store offset=168
                local.get 21
                i32.const 37477
                i32.const 0
                local.get 1
                i32.const 168
                i32.add
                local.tee 0
                call $fn_641
                local.set 23
                local.get 1
                i32.const 0
                i32.store offset=168
                local.get 21
                i32.const 37487
                i32.const 0
                local.get 0
                call $fn_641
                local.set 24
                i32.const 48
                call $fn_228
                local.tee 0
                i32.eqz
                if  ;; label = @7
                  i32.const 1856832
                  i32.const 0
                  i32.store
                  local.get 1
                  i32.const 7
                  i32.store offset=28
                  br 4 (;@3;)
                end
                local.get 0
                i32.const 0
                i32.store8 offset=12
                local.get 0
                i32.const 8
                i32.store offset=8
                local.get 0
                i32.const 0
                i32.store
                local.get 0
                local.get 0
                i32.const 16
                i32.add
                i32.store offset=4
                i32.const 1856832
                local.get 0
                i32.store
                i32.const 48
                call $fn_228
                local.tee 0
                i32.eqz
                if  ;; label = @7
                  i32.const 1856836
                  i32.const 0
                  i32.store
                  local.get 1
                  i32.const 7
                  i32.store offset=28
                  br 4 (;@3;)
                end
                local.get 0
                i32.const 0
                i32.store8 offset=12
                local.get 0
                i32.const 8
                i32.store offset=8
                local.get 0
                i32.const 0
                i32.store
                local.get 0
                local.get 0
                i32.const 16
                i32.add
                i32.store offset=4
                i32.const 1856836
                local.get 0
                i32.store
                i32.const 48
                call $fn_228
                local.tee 0
                i32.eqz
                if  ;; label = @7
                  i32.const 1856840
                  i32.const 0
                  i32.store
                  local.get 1
                  i32.const 7
                  i32.store offset=28
                  br 4 (;@3;)
                end
                local.get 0
                i32.const 0
                i32.store8 offset=12
                local.get 0
                i32.const 8
                i32.store offset=8
                local.get 0
                i32.const 0
                i32.store
                local.get 0
                local.get 0
                i32.const 16
                i32.add
                i32.store offset=4
                i32.const 1856840
                local.get 0
                i32.store
                i32.const 48
                call $fn_228
                local.tee 0
                i32.eqz
                if  ;; label = @7
                  i32.const 1856844
                  i32.const 0
                  i32.store
                  local.get 1
                  i32.const 7
                  i32.store offset=28
                  br 4 (;@3;)
                end
                local.get 0
                i32.const 0
                i32.store8 offset=12
                local.get 0
                i32.const 8
                i32.store offset=8
                local.get 0
                i32.const 0
                i32.store
                local.get 0
                local.get 0
                i32.const 16
                i32.add
                i32.store offset=4
                i32.const 1856844
                local.get 0
                i32.store
                loop  ;; label = @7
                  local.get 18
                  if (result i32)  ;; label = @8
                    local.get 18
                    i32.load offset=104
                    local.get 18
                    i32.load offset=108
                    i32.const 1
                    i32.sub
                    i32.lt_s
                  else
                    i32.const 0
                  end
                  i32.eqz
                  br_if 3 (;@4;)
                  local.get 18
                  local.get 19
                  local.get 1
                  i32.const 28
                  i32.add
                  local.tee 0
                  call $fn_1021
                  local.set 19
                  local.get 1
                  i32.load offset=28
                  i32.const 0
                  i32.gt_s
                  br_if 3 (;@4;)
                  local.get 19
                  if (result i32)  ;; label = @8
                    local.get 19
                    i32.load
                  else
                    i32.const 0
                  end
                  local.set 14
                  local.get 1
                  i32.const 2
                  i32.store16 offset=108
                  local.get 1
                  i32.const 943520
                  i32.store offset=104
                  local.get 1
                  i32.const 0
                  i32.store offset=40
                  local.get 1
                  local.get 19
                  local.get 1
                  i32.const 40
                  i32.add
                  local.get 0
                  call $fn_1329
                  local.tee 0
                  i32.store offset=24
                  block  ;; label = @8
                    local.get 1
                    i32.load offset=28
                    i32.const 0
                    i32.le_s
                    if  ;; label = @9
                      local.get 1
                      local.get 0
                      i32.store offset=32
                      local.get 1
                      i32.const 104
                      i32.add
                      i32.const 1
                      local.get 1
                      i32.const 32
                      i32.add
                      local.get 1
                      i32.load offset=40
                      call $fn_1023
                      local.get 1
                      local.get 1
                      i32.load offset=32
                      i32.store offset=20
                      br 1 (;@8;)
                    end
                    local.get 1
                    i32.const 104
                    i32.add
                    call $fn_856
                  end
                  local.get 1
                  i32.load offset=28
                  i32.const 0
                  i32.gt_s
                  br_if 2 (;@5;)
                  local.get 14
                  local.set 20
                  local.get 1
                  i32.load16_u offset=108
                  i32.const 32
                  i32.ge_u
                  if  ;; label = @8
                    i32.const 1856832
                    i32.load
                    call $fn_5004
                    local.tee 0
                    i32.eqz
                    if  ;; label = @9
                      local.get 1
                      i32.const 7
                      i32.store offset=28
                      br 4 (;@5;)
                    end
                    local.get 1
                    i32.const 104
                    i32.add
                    local.get 0
                    local.get 1
                    i32.const 28
                    i32.add
                    call $fn_5005
                    local.get 1
                    i32.load offset=28
                    i32.const 0
                    i32.gt_s
                    br_if 3 (;@5;)
                    local.get 0
                    i32.load
                    local.tee 0
                    i32.const 126303
                    local.get 0
                    select
                    local.set 20
                  end
                  local.get 14
                  i32.const 60306
                  call $fn_235
                  local.set 39
                  i32.const 3864
                  i32.const 3863
                  i32.const 0
                  i32.const 4
                  local.get 1
                  i32.const 28
                  i32.add
                  call $fn_450
                  local.set 22
                  local.get 1
                  i32.load offset=28
                  i32.const 0
                  i32.gt_s
                  br_if 2 (;@5;)
                  i32.const 0
                  local.set 10
                  i32.const 0
                  local.set 11
                  local.get 23
                  if  ;; label = @8
                    local.get 1
                    i32.const 0
                    i32.store offset=168
                    local.get 23
                    local.get 14
                    i32.const 0
                    local.get 1
                    i32.const 168
                    i32.add
                    call $fn_641
                    i32.const 0
                    local.get 1
                    i32.load offset=168
                    i32.const 0
                    i32.le_s
                    select
                    local.set 11
                  end
                  local.get 24
                  if  ;; label = @8
                    local.get 1
                    i32.const 0
                    i32.store offset=168
                    local.get 24
                    local.get 20
                    i32.const 0
                    local.get 1
                    i32.const 168
                    i32.add
                    call $fn_641
                    i32.const 0
                    local.get 1
                    i32.load offset=168
                    i32.const 0
                    i32.le_s
                    select
                    local.set 10
                  end
                  i32.const 0
                  local.set 2
                  local.get 28
                  local.get 14
                  i32.const 0
                  local.get 1
                  i32.const 28
                  i32.add
                  call $fn_641
                  local.set 13
                  block  ;; label = @8
                    local.get 1
                    i32.load offset=28
                    i32.const 0
                    i32.gt_s
                    br_if 0 (;@8;)
                    i32.const 0
                    local.set 29
                    i32.const 0
                    local.set 15
                    block  ;; label = @9
                      local.get 13
                      if (result i32)  ;; label = @10
                        local.get 13
                        i32.load offset=104
                        local.get 13
                        i32.load offset=108
                        i32.const 1
                        i32.sub
                        i32.lt_s
                      else
                        i32.const 0
                      end
                      i32.eqz
                      br_if 0 (;@9;)
                      loop  ;; label = @10
                        block  ;; label = @11
                          local.get 13
                          local.get 15
                          local.get 1
                          i32.const 28
                          i32.add
                          call $fn_1021
                          local.set 15
                          local.get 1
                          i32.load offset=28
                          i32.const 0
                          i32.gt_s
                          br_if 0 (;@11;)
                          block  ;; label = @12
                            local.get 15
                            if (result i32)  ;; label = @13
                              local.get 15
                              i32.load
                            else
                              i32.const 0
                            end
                            local.tee 2
                            i32.const 72042
                            call $fn_235
                            i32.eqz
                            if  ;; label = @13
                              i32.const 1
                              local.set 2
                              br 1 (;@12;)
                            end
                            local.get 2
                            i32.const 78629
                            call $fn_235
                            i32.eqz
                            if  ;; label = @13
                              i32.const 2
                              local.set 2
                              br 1 (;@12;)
                            end
                            local.get 2
                            i32.const 78132
                            call $fn_235
                            i32.eqz
                            if  ;; label = @13
                              i32.const 4
                              local.set 2
                              br 1 (;@12;)
                            end
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 39
                                  br_if 0 (;@15;)
                                  local.get 2
                                  i32.const 58
                                  call $via_make_webgl_gr_context_353
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 1
                                  local.get 2
                                  i32.store offset=40
                                  local.get 1
                                  local.get 2
                                  call $fn_218
                                  i32.store offset=44
                                  i32.const 1856832
                                  i32.load
                                  local.get 1
                                  i32.const 40
                                  i32.add
                                  call $fn_5003
                                  local.tee 25
                                  i32.eqz
                                  br_if 1 (;@14;)
                                  local.get 25
                                  i32.load
                                  local.tee 0
                                  i32.eqz
                                  br_if 1 (;@14;)
                                  local.get 1
                                  i32.load offset=44
                                  local.tee 16
                                  if  ;; label = @16
                                    local.get 0
                                    local.set 3
                                    block  ;; label = @17
                                      local.get 16
                                      i32.const 16
                                      i32.ge_u
                                      if  ;; label = @18
                                        local.get 0
                                        i32.const 15
                                        i32.add
                                        local.set 30
                                        local.get 0
                                        i32.const 14
                                        i32.add
                                        local.set 31
                                        local.get 0
                                        i32.const 13
                                        i32.add
                                        local.set 32
                                        local.get 0
                                        i32.const 12
                                        i32.add
                                        local.set 33
                                        local.get 0
                                        i32.const 11
                                        i32.add
                                        local.set 34
                                        local.get 0
                                        i32.const 10
                                        i32.add
                                        local.set 35
                                        local.get 0
                                        i32.const 9
                                        i32.add
                                        local.set 36
                                        local.get 0
                                        i32.const 8
                                        i32.add
                                        local.set 37
                                        local.get 0
                                        i32.const 7
                                        i32.add
                                        local.set 38
                                        local.get 0
                                        i32.const 6
                                        i32.add
                                        local.set 9
                                        local.get 0
                                        i32.const 5
                                        i32.add
                                        local.set 7
                                        local.get 0
                                        i32.const 4
                                        i32.add
                                        local.set 6
                                        local.get 0
                                        i32.const 3
                                        i32.add
                                        local.set 5
                                        local.get 0
                                        i32.const 2
                                        i32.add
                                        local.set 8
                                        local.get 0
                                        i32.const 1
                                        i32.add
                                        local.set 4
                                        local.get 0
                                        local.get 16
                                        i32.const -16
                                        i32.and
                                        local.tee 26
                                        i32.add
                                        local.set 3
                                        i32.const 0
                                        local.set 2
                                        loop  ;; label = @19
                                          local.get 0
                                          local.get 2
                                          i32.add
                                          local.tee 12
                                          v128.load align=1
                                          v128.const i32x4 0x3a3a3a3a 0x3a3a3a3a 0x3a3a3a3a 0x3a3a3a3a
                                          i8x16.eq
                                          local.tee 41
                                          i8x16.extract_lane_u 0
                                          i32.const 1
                                          i32.and
                                          if  ;; label = @20
                                            local.get 12
                                            i32.const 47
                                            i32.store8
                                          end
                                          local.get 41
                                          i8x16.extract_lane_u 1
                                          i32.const 1
                                          i32.and
                                          if  ;; label = @20
                                            local.get 2
                                            local.get 4
                                            i32.add
                                            i32.const 47
                                            i32.store8
                                          end
                                          local.get 41
                                          i8x16.extract_lane_u 2
                                          i32.const 1
                                          i32.and
                                          if  ;; label = @20
                                            local.get 2
                                            local.get 8
                                            i32.add
                                            i32.const 47
                                            i32.store8
                                          end
                                          local.get 41
                                          i8x16.extract_lane_u 3
                                          i32.const 1
                                          i32.and
                                          if  ;; label = @20
                                            local.get 2
                                            local.get 5
                                            i32.add
                                            i32.const 47
                                            i32.store8
                                          end
                                          local.get 41
                                          i8x16.extract_lane_u 4
                                          i32.const 1
                                          i32.and
                                          if  ;; label = @20
                                            local.get 2
                                            local.get 6
                                            i32.add
                                            i32.const 47
                                            i32.store8
                                          end
                                          local.get 41
                                          i8x16.extract_lane_u 5
                                          i32.const 1
                                          i32.and
                                          if  ;; label = @20
                                            local.get 2
                                            local.get 7
                                            i32.add
                                            i32.const 47
                                            i32.store8
                                          end
                                          local.get 41
                                          i8x16.extract_lane_u 6
                                          i32.const 1
                                          i32.and
                                          if  ;; label = @20
                                            local.get 2
                                            local.get 9
                                            i32.add
                                            i32.const 47
                                            i32.store8
                                          end
                                          local.get 41
                                          i8x16.extract_lane_u 7
                                          i32.const 1
                                          i32.and
                                          if  ;; label = @20
                                            local.get 2
                                            local.get 38
                                            i32.add
                                            i32.const 47
                                            i32.store8
                                          end
                                          local.get 41
                                          i8x16.extract_lane_u 8
                                          i32.const 1
                                          i32.and
                                          if  ;; label = @20
                                            local.get 2
                                            local.get 37
                                            i32.add
                                            i32.const 47
                                            i32.store8
                                          end
                                          local.get 41
                                          i8x16.extract_lane_u 9
                                          i32.const 1
                                          i32.and
                                          if  ;; label = @20
                                            local.get 2
                                            local.get 36
                                            i32.add
                                            i32.const 47
                                            i32.store8
                                          end
                                          local.get 41
                                          i8x16.extract_lane_u 10
                                          i32.const 1
                                          i32.and
                                          if  ;; label = @20
                                            local.get 2
                                            local.get 35
                                            i32.add
                                            i32.const 47
                                            i32.store8
                                          end
                                          local.get 41
                                          i8x16.extract_lane_u 11
                                          i32.const 1
                                          i32.and
                                          if  ;; label = @20
                                            local.get 2
                                            local.get 34
                                            i32.add
                                            i32.const 47
                                            i32.store8
                                          end
                                          local.get 41
                                          i8x16.extract_lane_u 12
                                          i32.const 1
                                          i32.and
                                          if  ;; label = @20
                                            local.get 2
                                            local.get 33
                                            i32.add
                                            i32.const 47
                                            i32.store8
                                          end
                                          local.get 41
                                          i8x16.extract_lane_u 13
                                          i32.const 1
                                          i32.and
                                          if  ;; label = @20
                                            local.get 2
                                            local.get 32
                                            i32.add
                                            i32.const 47
                                            i32.store8
                                          end
                                          local.get 41
                                          i8x16.extract_lane_u 14
                                          i32.const 1
                                          i32.and
                                          if  ;; label = @20
                                            local.get 2
                                            local.get 31
                                            i32.add
                                            i32.const 47
                                            i32.store8
                                          end
                                          local.get 41
                                          i8x16.extract_lane_u 15
                                          i32.const 1
                                          i32.and
                                          if  ;; label = @20
                                            local.get 2
                                            local.get 30
                                            i32.add
                                            i32.const 47
                                            i32.store8
                                          end
                                          local.get 2
                                          i32.const 16
                                          i32.add
                                          local.tee 2
                                          local.get 26
                                          i32.ne
                                          br_if 0 (;@19;)
                                        end
                                        local.get 16
                                        local.get 26
                                        i32.eq
                                        br_if 1 (;@17;)
                                      end
                                      local.get 0
                                      local.get 16
                                      i32.add
                                      local.set 0
                                      loop  ;; label = @18
                                        local.get 3
                                        i32.load8_u
                                        i32.const 58
                                        i32.eq
                                        if  ;; label = @19
                                          local.get 3
                                          i32.const 47
                                          i32.store8
                                        end
                                        local.get 3
                                        i32.const 1
                                        i32.add
                                        local.tee 3
                                        local.get 0
                                        i32.ne
                                        br_if 0 (;@18;)
                                      end
                                    end
                                    local.get 25
                                    i32.load
                                    local.set 0
                                  end
                                  local.get 0
                                  i32.const 126303
                                  local.get 0
                                  select
                                  local.set 2
                                end
                                local.get 1
                                i32.const 2
                                i32.store16 offset=44
                                local.get 1
                                i32.const 943520
                                i32.store offset=40
                                local.get 1
                                i32.const 0
                                i32.store offset=32
                                local.get 1
                                local.get 15
                                local.get 1
                                i32.const 32
                                i32.add
                                local.get 1
                                i32.const 28
                                i32.add
                                call $fn_1329
                                local.tee 0
                                i32.store offset=16
                                block  ;; label = @15
                                  local.get 1
                                  i32.load offset=28
                                  i32.const 0
                                  i32.le_s
                                  if  ;; label = @16
                                    local.get 1
                                    local.get 0
                                    i32.store offset=172
                                    local.get 1
                                    i32.const 40
                                    i32.add
                                    i32.const 1
                                    local.get 1
                                    i32.const 172
                                    i32.add
                                    local.get 1
                                    i32.load offset=32
                                    call $fn_1023
                                    local.get 1
                                    local.get 1
                                    i32.load offset=172
                                    i32.store offset=12
                                    br 1 (;@15;)
                                  end
                                  local.get 1
                                  i32.const 40
                                  i32.add
                                  call $fn_856
                                end
                                local.get 1
                                i32.load offset=28
                                i32.const 0
                                i32.gt_s
                                br_if 1 (;@13;)
                                local.get 2
                                local.set 0
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      local.get 1
                                      i32.load16_u offset=44
                                      i32.const 32
                                      i32.ge_u
                                      if  ;; label = @18
                                        i32.const 1856832
                                        i32.load
                                        call $fn_5004
                                        local.tee 0
                                        i32.eqz
                                        br_if 1 (;@17;)
                                        local.get 1
                                        i32.const 40
                                        i32.add
                                        local.get 0
                                        local.get 1
                                        i32.const 28
                                        i32.add
                                        call $fn_5005
                                        local.get 1
                                        i32.load offset=28
                                        i32.const 0
                                        i32.gt_s
                                        br_if 5 (;@13;)
                                        local.get 0
                                        i32.load
                                        local.tee 0
                                        i32.const 126303
                                        local.get 0
                                        select
                                        local.set 0
                                      end
                                      i32.const 0
                                      local.set 4
                                      block  ;; label = @18
                                        i32.const 1856840
                                        i32.load
                                        local.tee 6
                                        i32.load offset=8
                                        local.tee 5
                                        local.get 6
                                        i32.load
                                        i32.eq
                                        if  ;; label = @19
                                          i32.const 32
                                          local.get 5
                                          i32.const 1
                                          i32.shl
                                          local.get 5
                                          i32.const 8
                                          i32.eq
                                          select
                                          local.tee 8
                                          i32.const 0
                                          i32.le_s
                                          br_if 1 (;@18;)
                                          local.get 8
                                          i32.const 2
                                          i32.shl
                                          call $fn_228
                                          local.tee 12
                                          i32.eqz
                                          br_if 1 (;@18;)
                                          block  ;; label = @20
                                            local.get 5
                                            i32.const 0
                                            i32.le_s
                                            br_if 0 (;@20;)
                                            local.get 5
                                            local.get 6
                                            i32.load offset=8
                                            local.tee 3
                                            local.get 3
                                            local.get 5
                                            i32.gt_s
                                            select
                                            local.tee 3
                                            local.get 8
                                            local.get 3
                                            local.get 8
                                            i32.lt_s
                                            select
                                            i32.const 2
                                            i32.shl
                                            local.tee 3
                                            i32.eqz
                                            br_if 0 (;@20;)
                                            local.get 12
                                            local.get 6
                                            i32.load offset=4
                                            local.get 3
                                            memory.copy
                                          end
                                          local.get 6
                                          i32.load8_u offset=12
                                          if  ;; label = @20
                                            local.get 6
                                            i32.load offset=4
                                            call $fn_214
                                          end
                                          local.get 6
                                          i32.const 1
                                          i32.store8 offset=12
                                          local.get 6
                                          local.get 8
                                          i32.store offset=8
                                          local.get 6
                                          local.get 12
                                          i32.store offset=4
                                        end
                                        i32.const 16
                                        call $fn_228
                                        local.tee 4
                                        if  ;; label = @19
                                          local.get 4
                                          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                          v128.store align=4
                                        end
                                        local.get 6
                                        local.get 6
                                        i32.load
                                        local.tee 3
                                        i32.const 1
                                        i32.add
                                        i32.store
                                        local.get 6
                                        i32.load offset=4
                                        local.get 3
                                        i32.const 2
                                        i32.shl
                                        i32.add
                                        local.get 4
                                        i32.store
                                      end
                                      local.get 4
                                      local.tee 12
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      local.get 4
                                      local.get 0
                                      call $fn_218
                                      i32.store offset=12
                                      local.get 4
                                      local.get 0
                                      i32.store offset=8
                                      local.get 4
                                      local.get 2
                                      call $fn_218
                                      i32.store offset=4
                                      local.get 4
                                      local.get 2
                                      i32.store
                                      local.get 22
                                      local.get 4
                                      local.get 4
                                      local.get 1
                                      i32.const 28
                                      i32.add
                                      local.tee 3
                                      call $fn_621
                                      local.get 0
                                      local.get 2
                                      i32.ne
                                      if  ;; label = @18
                                        local.get 22
                                        local.get 4
                                        i32.const 8
                                        i32.add
                                        local.get 4
                                        local.get 3
                                        call $fn_621
                                      end
                                      local.get 1
                                      i32.load offset=28
                                      i32.const 0
                                      i32.gt_s
                                      br_if 4 (;@13;)
                                      block  ;; label = @18
                                        local.get 11
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        local.get 11
                                        if  ;; label = @19
                                          local.get 11
                                          i32.const -1
                                          i32.store offset=104
                                        end
                                        local.get 1
                                        i32.load offset=28
                                        local.set 0
                                        block  ;; label = @19
                                          local.get 11
                                          if (result i32)  ;; label = @20
                                            local.get 11
                                            i32.load offset=104
                                            local.get 11
                                            i32.load offset=108
                                            i32.const 1
                                            i32.sub
                                            i32.lt_s
                                          else
                                            i32.const 0
                                          end
                                          if  ;; label = @20
                                            i32.const 0
                                            local.set 4
                                            local.get 0
                                            i32.const 0
                                            i32.le_s
                                            br_if 1 (;@19;)
                                          end
                                          local.get 0
                                          i32.const 0
                                          i32.le_s
                                          br_if 1 (;@18;)
                                          br 6 (;@13;)
                                        end
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              loop  ;; label = @22
                                                local.get 11
                                                local.get 4
                                                local.get 1
                                                i32.const 28
                                                i32.add
                                                local.tee 0
                                                call $fn_1021
                                                local.tee 4
                                                local.get 1
                                                i32.const 172
                                                i32.add
                                                local.get 0
                                                call $fn_1329
                                                local.set 0
                                                local.get 1
                                                i32.load offset=28
                                                i32.const 0
                                                i32.gt_s
                                                br_if 2 (;@20;)
                                                local.get 12
                                                i32.load
                                                local.get 12
                                                i32.load offset=4
                                                local.get 0
                                                local.get 1
                                                i32.load offset=172
                                                call $fn_5069
                                                i32.eqz
                                                if  ;; label = @23
                                                  local.get 4
                                                  if (result i32)  ;; label = @24
                                                    local.get 4
                                                    i32.load
                                                  else
                                                    i32.const 0
                                                  end
                                                  local.tee 5
                                                  call $fn_218
                                                  local.set 3
                                                  block  ;; label = @24
                                                    i32.const 1856844
                                                    i32.load
                                                    local.tee 7
                                                    i32.load
                                                    local.get 7
                                                    i32.load offset=8
                                                    local.tee 6
                                                    i32.eq
                                                    if  ;; label = @25
                                                      i32.const 0
                                                      local.set 17
                                                      i32.const 32
                                                      local.get 6
                                                      i32.const 1
                                                      i32.shl
                                                      local.get 6
                                                      i32.const 8
                                                      i32.eq
                                                      select
                                                      local.tee 8
                                                      i32.const 0
                                                      i32.le_s
                                                      br_if 1 (;@24;)
                                                      local.get 8
                                                      i32.const 2
                                                      i32.shl
                                                      call $fn_228
                                                      local.tee 2
                                                      i32.eqz
                                                      br_if 1 (;@24;)
                                                      block  ;; label = @26
                                                        local.get 6
                                                        i32.const 0
                                                        i32.le_s
                                                        br_if 0 (;@26;)
                                                        local.get 6
                                                        local.get 7
                                                        i32.load offset=8
                                                        local.tee 0
                                                        local.get 0
                                                        local.get 6
                                                        i32.gt_s
                                                        select
                                                        local.tee 0
                                                        local.get 8
                                                        local.get 0
                                                        local.get 8
                                                        i32.lt_s
                                                        select
                                                        i32.const 2
                                                        i32.shl
                                                        local.tee 0
                                                        i32.eqz
                                                        br_if 0 (;@26;)
                                                        local.get 2
                                                        local.get 7
                                                        i32.load offset=4
                                                        local.get 0
                                                        memory.copy
                                                      end
                                                      local.get 7
                                                      i32.load8_u offset=12
                                                      if  ;; label = @26
                                                        local.get 7
                                                        i32.load offset=4
                                                        call $fn_214
                                                      end
                                                      local.get 7
                                                      i32.const 1
                                                      i32.store8 offset=12
                                                      local.get 7
                                                      local.get 8
                                                      i32.store offset=8
                                                      local.get 7
                                                      local.get 2
                                                      i32.store offset=4
                                                    end
                                                    i32.const 8
                                                    call $fn_228
                                                    local.tee 17
                                                    if  ;; label = @25
                                                      local.get 17
                                                      local.get 3
                                                      i32.store offset=4
                                                      local.get 17
                                                      local.get 5
                                                      i32.store
                                                    end
                                                    local.get 7
                                                    local.get 7
                                                    i32.load
                                                    local.tee 0
                                                    i32.const 1
                                                    i32.add
                                                    i32.store
                                                    local.get 7
                                                    i32.load offset=4
                                                    local.get 0
                                                    i32.const 2
                                                    i32.shl
                                                    i32.add
                                                    local.get 17
                                                    i32.store
                                                  end
                                                  block  ;; label = @24
                                                    local.get 39
                                                    br_if 0 (;@24;)
                                                    local.get 5
                                                    i32.const 58
                                                    call $via_make_webgl_gr_context_353
                                                    i32.eqz
                                                    br_if 0 (;@24;)
                                                    local.get 1
                                                    local.get 5
                                                    i32.store offset=32
                                                    local.get 1
                                                    local.get 5
                                                    call $fn_218
                                                    i32.store offset=36
                                                    i32.const 1856832
                                                    i32.load
                                                    local.get 1
                                                    i32.const 32
                                                    i32.add
                                                    call $fn_5003
                                                    local.tee 40
                                                    i32.eqz
                                                    br_if 3 (;@21;)
                                                    local.get 40
                                                    i32.load
                                                    local.tee 3
                                                    i32.eqz
                                                    br_if 3 (;@21;)
                                                    local.get 17
                                                    local.get 1
                                                    i32.load offset=36
                                                    local.tee 27
                                                    if (result i32)  ;; label = @25
                                                      local.get 3
                                                      local.set 0
                                                      block  ;; label = @26
                                                        local.get 27
                                                        i32.const 16
                                                        i32.ge_u
                                                        if  ;; label = @27
                                                          local.get 0
                                                          i32.const 15
                                                          i32.add
                                                          local.set 25
                                                          local.get 0
                                                          i32.const 14
                                                          i32.add
                                                          local.set 26
                                                          local.get 0
                                                          i32.const 13
                                                          i32.add
                                                          local.set 30
                                                          local.get 0
                                                          i32.const 12
                                                          i32.add
                                                          local.set 31
                                                          local.get 0
                                                          i32.const 11
                                                          i32.add
                                                          local.set 32
                                                          local.get 0
                                                          i32.const 10
                                                          i32.add
                                                          local.set 33
                                                          local.get 0
                                                          i32.const 9
                                                          i32.add
                                                          local.set 34
                                                          local.get 0
                                                          i32.const 8
                                                          i32.add
                                                          local.set 35
                                                          local.get 0
                                                          i32.const 7
                                                          i32.add
                                                          local.set 36
                                                          local.get 0
                                                          i32.const 6
                                                          i32.add
                                                          local.set 37
                                                          local.get 0
                                                          i32.const 5
                                                          i32.add
                                                          local.set 38
                                                          local.get 0
                                                          i32.const 4
                                                          i32.add
                                                          local.set 9
                                                          local.get 0
                                                          i32.const 3
                                                          i32.add
                                                          local.set 7
                                                          local.get 0
                                                          i32.const 2
                                                          i32.add
                                                          local.set 6
                                                          local.get 0
                                                          i32.const 1
                                                          i32.add
                                                          local.set 5
                                                          local.get 0
                                                          local.get 27
                                                          i32.const -16
                                                          i32.and
                                                          local.tee 16
                                                          i32.add
                                                          local.set 0
                                                          i32.const 0
                                                          local.set 2
                                                          loop  ;; label = @28
                                                            local.get 2
                                                            local.get 3
                                                            i32.add
                                                            local.tee 8
                                                            v128.load align=1
                                                            v128.const i32x4 0x3a3a3a3a 0x3a3a3a3a 0x3a3a3a3a 0x3a3a3a3a
                                                            i8x16.eq
                                                            local.tee 41
                                                            i8x16.extract_lane_u 0
                                                            i32.const 1
                                                            i32.and
                                                            if  ;; label = @29
                                                              local.get 8
                                                              i32.const 47
                                                              i32.store8
                                                            end
                                                            local.get 41
                                                            i8x16.extract_lane_u 1
                                                            i32.const 1
                                                            i32.and
                                                            if  ;; label = @29
                                                              local.get 2
                                                              local.get 5
                                                              i32.add
                                                              i32.const 47
                                                              i32.store8
                                                            end
                                                            local.get 41
                                                            i8x16.extract_lane_u 2
                                                            i32.const 1
                                                            i32.and
                                                            if  ;; label = @29
                                                              local.get 2
                                                              local.get 6
                                                              i32.add
                                                              i32.const 47
                                                              i32.store8
                                                            end
                                                            local.get 41
                                                            i8x16.extract_lane_u 3
                                                            i32.const 1
                                                            i32.and
                                                            if  ;; label = @29
                                                              local.get 2
                                                              local.get 7
                                                              i32.add
                                                              i32.const 47
                                                              i32.store8
                                                            end
                                                            local.get 41
                                                            i8x16.extract_lane_u 4
                                                            i32.const 1
                                                            i32.and
                                                            if  ;; label = @29
                                                              local.get 2
                                                              local.get 9
                                                              i32.add
                                                              i32.const 47
                                                              i32.store8
                                                            end
                                                            local.get 41
                                                            i8x16.extract_lane_u 5
                                                            i32.const 1
                                                            i32.and
                                                            if  ;; label = @29
                                                              local.get 2
                                                              local.get 38
                                                              i32.add
                                                              i32.const 47
                                                              i32.store8
                                                            end
                                                            local.get 41
                                                            i8x16.extract_lane_u 6
                                                            i32.const 1
                                                            i32.and
                                                            if  ;; label = @29
                                                              local.get 2
                                                              local.get 37
                                                              i32.add
                                                              i32.const 47
                                                              i32.store8
                                                            end
                                                            local.get 41
                                                            i8x16.extract_lane_u 7
                                                            i32.const 1
                                                            i32.and
                                                            if  ;; label = @29
                                                              local.get 2
                                                              local.get 36
                                                              i32.add
                                                              i32.const 47
                                                              i32.store8
                                                            end
                                                            local.get 41
                                                            i8x16.extract_lane_u 8
                                                            i32.const 1
                                                            i32.and
                                                            if  ;; label = @29
                                                              local.get 2
                                                              local.get 35
                                                              i32.add
                                                              i32.const 47
                                                              i32.store8
                                                            end
                                                            local.get 41
                                                            i8x16.extract_lane_u 9
                                                            i32.const 1
                                                            i32.and
                                                            if  ;; label = @29
                                                              local.get 2
                                                              local.get 34
                                                              i32.add
                                                              i32.const 47
                                                              i32.store8
                                                            end
                                                            local.get 41
                                                            i8x16.extract_lane_u 10
                                                            i32.const 1
                                                            i32.and
                                                            if  ;; label = @29
                                                              local.get 2
                                                              local.get 33
                                                              i32.add
                                                              i32.const 47
                                                              i32.store8
                                                            end
                                                            local.get 41
                                                            i8x16.extract_lane_u 11
                                                            i32.const 1
                                                            i32.and
                                                            if  ;; label = @29
                                                              local.get 2
                                                              local.get 32
                                                              i32.add
                                                              i32.const 47
                                                              i32.store8
                                                            end
                                                            local.get 41
                                                            i8x16.extract_lane_u 12
                                                            i32.const 1
                                                            i32.and
                                                            if  ;; label = @29
                                                              local.get 2
                                                              local.get 31
                                                              i32.add
                                                              i32.const 47
                                                              i32.store8
                                                            end
                                                            local.get 41
                                                            i8x16.extract_lane_u 13
                                                            i32.const 1
                                                            i32.and
                                                            if  ;; label = @29
                                                              local.get 2
                                                              local.get 30
                                                              i32.add
                                                              i32.const 47
                                                              i32.store8
                                                            end
                                                            local.get 41
                                                            i8x16.extract_lane_u 14
                                                            i32.const 1
                                                            i32.and
                                                            if  ;; label = @29
                                                              local.get 2
                                                              local.get 26
                                                              i32.add
                                                              i32.const 47
                                                              i32.store8
                                                            end
                                                            local.get 41
                                                            i8x16.extract_lane_u 15
                                                            i32.const 1
                                                            i32.and
                                                            if  ;; label = @29
                                                              local.get 2
                                                              local.get 25
                                                              i32.add
                                                              i32.const 47
                                                              i32.store8
                                                            end
                                                            local.get 2
                                                            i32.const 16
                                                            i32.add
                                                            local.tee 2
                                                            local.get 16
                                                            i32.ne
                                                            br_if 0 (;@28;)
                                                          end
                                                          local.get 16
                                                          local.get 27
                                                          i32.eq
                                                          br_if 1 (;@26;)
                                                        end
                                                        local.get 3
                                                        local.get 27
                                                        i32.add
                                                        local.set 3
                                                        loop  ;; label = @27
                                                          local.get 0
                                                          i32.load8_u
                                                          i32.const 58
                                                          i32.eq
                                                          if  ;; label = @28
                                                            local.get 0
                                                            i32.const 47
                                                            i32.store8
                                                          end
                                                          local.get 0
                                                          i32.const 1
                                                          i32.add
                                                          local.tee 0
                                                          local.get 3
                                                          i32.ne
                                                          br_if 0 (;@27;)
                                                        end
                                                      end
                                                      local.get 40
                                                      i32.load
                                                      local.set 3
                                                      local.get 1
                                                      i32.load offset=36
                                                    else
                                                      i32.const 0
                                                    end
                                                    i32.store offset=4
                                                    local.get 17
                                                    local.get 3
                                                    i32.const 126303
                                                    local.get 3
                                                    select
                                                    i32.store
                                                  end
                                                  local.get 22
                                                  local.get 17
                                                  local.get 12
                                                  local.get 1
                                                  i32.const 28
                                                  i32.add
                                                  call $fn_621
                                                end
                                                local.get 11
                                                if (result i32)  ;; label = @23
                                                  local.get 11
                                                  i32.load offset=104
                                                  local.get 11
                                                  i32.load offset=108
                                                  i32.const 1
                                                  i32.sub
                                                  i32.lt_s
                                                else
                                                  i32.const 0
                                                end
                                                i32.const 0
                                                local.get 1
                                                i32.load offset=28
                                                local.tee 3
                                                i32.const 0
                                                i32.le_s
                                                local.tee 0
                                                select
                                                br_if 0 (;@22;)
                                              end
                                              local.get 4
                                              i32.eqz
                                              br_if 2 (;@19;)
                                              local.get 4
                                              call $fn_305
                                              local.get 0
                                              br_if 3 (;@18;)
                                              br 8 (;@13;)
                                            end
                                            local.get 1
                                            i32.const 7
                                            i32.store offset=28
                                          end
                                          local.get 4
                                          i32.eqz
                                          br_if 6 (;@13;)
                                          local.get 4
                                          call $fn_305
                                          br 6 (;@13;)
                                        end
                                        local.get 3
                                        i32.const 0
                                        i32.gt_s
                                        br_if 5 (;@13;)
                                      end
                                      local.get 10
                                      i32.eqz
                                      br_if 2 (;@15;)
                                      local.get 10
                                      if  ;; label = @18
                                        local.get 10
                                        i32.const -1
                                        i32.store offset=104
                                      end
                                      local.get 1
                                      i32.load offset=28
                                      local.set 0
                                      block  ;; label = @18
                                        local.get 10
                                        if (result i32)  ;; label = @19
                                          local.get 10
                                          i32.load offset=104
                                          local.get 10
                                          i32.load offset=108
                                          i32.const 1
                                          i32.sub
                                          i32.lt_s
                                        else
                                          i32.const 0
                                        end
                                        if  ;; label = @19
                                          i32.const 0
                                          local.set 2
                                          local.get 0
                                          i32.const 0
                                          i32.le_s
                                          br_if 1 (;@18;)
                                        end
                                        local.get 0
                                        i32.const 0
                                        i32.gt_s
                                        br_if 5 (;@13;)
                                        br 3 (;@15;)
                                      end
                                      block  ;; label = @18
                                        loop  ;; label = @19
                                          local.get 10
                                          local.get 2
                                          local.get 1
                                          i32.const 28
                                          i32.add
                                          local.tee 0
                                          call $fn_1021
                                          local.tee 2
                                          local.get 1
                                          i32.const 32
                                          i32.add
                                          local.get 0
                                          call $fn_1329
                                          local.set 0
                                          local.get 1
                                          i32.load offset=28
                                          i32.const 0
                                          i32.gt_s
                                          br_if 1 (;@18;)
                                          local.get 12
                                          i32.load offset=8
                                          local.get 12
                                          i32.load offset=12
                                          local.get 0
                                          local.get 1
                                          i32.load offset=32
                                          call $fn_5069
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 2
                                            if (result i32)  ;; label = @21
                                              local.get 2
                                              i32.load
                                            else
                                              i32.const 0
                                            end
                                            local.tee 8
                                            call $fn_218
                                            local.set 3
                                            block  ;; label = @21
                                              i32.const 1856844
                                              i32.load
                                              local.tee 9
                                              i32.load
                                              local.get 9
                                              i32.load offset=8
                                              local.tee 7
                                              i32.eq
                                              if  ;; label = @22
                                                i32.const 0
                                                local.set 4
                                                i32.const 32
                                                local.get 7
                                                i32.const 1
                                                i32.shl
                                                local.get 7
                                                i32.const 8
                                                i32.eq
                                                select
                                                local.tee 6
                                                i32.const 0
                                                i32.le_s
                                                br_if 1 (;@21;)
                                                local.get 6
                                                i32.const 2
                                                i32.shl
                                                call $fn_228
                                                local.tee 5
                                                i32.eqz
                                                br_if 1 (;@21;)
                                                block  ;; label = @23
                                                  local.get 7
                                                  i32.const 0
                                                  i32.le_s
                                                  br_if 0 (;@23;)
                                                  local.get 7
                                                  local.get 9
                                                  i32.load offset=8
                                                  local.tee 0
                                                  local.get 0
                                                  local.get 7
                                                  i32.gt_s
                                                  select
                                                  local.tee 0
                                                  local.get 6
                                                  local.get 0
                                                  local.get 6
                                                  i32.lt_s
                                                  select
                                                  i32.const 2
                                                  i32.shl
                                                  local.tee 0
                                                  i32.eqz
                                                  br_if 0 (;@23;)
                                                  local.get 5
                                                  local.get 9
                                                  i32.load offset=4
                                                  local.get 0
                                                  memory.copy
                                                end
                                                local.get 9
                                                i32.load8_u offset=12
                                                if  ;; label = @23
                                                  local.get 9
                                                  i32.load offset=4
                                                  call $fn_214
                                                end
                                                local.get 9
                                                i32.const 1
                                                i32.store8 offset=12
                                                local.get 9
                                                local.get 6
                                                i32.store offset=8
                                                local.get 9
                                                local.get 5
                                                i32.store offset=4
                                              end
                                              i32.const 8
                                              call $fn_228
                                              local.tee 4
                                              if  ;; label = @22
                                                local.get 4
                                                local.get 3
                                                i32.store offset=4
                                                local.get 4
                                                local.get 8
                                                i32.store
                                              end
                                              local.get 9
                                              local.get 9
                                              i32.load
                                              local.tee 0
                                              i32.const 1
                                              i32.add
                                              i32.store
                                              local.get 9
                                              i32.load offset=4
                                              local.get 0
                                              i32.const 2
                                              i32.shl
                                              i32.add
                                              local.get 4
                                              i32.store
                                            end
                                            local.get 22
                                            local.get 4
                                            local.get 12
                                            local.get 1
                                            i32.const 28
                                            i32.add
                                            call $fn_621
                                          end
                                          local.get 10
                                          if (result i32)  ;; label = @20
                                            local.get 10
                                            i32.load offset=104
                                            local.get 10
                                            i32.load offset=108
                                            i32.const 1
                                            i32.sub
                                            i32.lt_s
                                          else
                                            i32.const 0
                                          end
                                          i32.const 0
                                          local.get 1
                                          i32.load offset=28
                                          local.tee 0
                                          i32.const 0
                                          i32.le_s
                                          select
                                          br_if 0 (;@19;)
                                        end
                                        local.get 2
                                        i32.eqz
                                        br_if 2 (;@16;)
                                        local.get 2
                                        call $fn_305
                                        local.get 0
                                        i32.const 0
                                        i32.gt_s
                                        br_if 5 (;@13;)
                                        br 3 (;@15;)
                                      end
                                      local.get 2
                                      i32.eqz
                                      br_if 4 (;@13;)
                                      local.get 2
                                      call $fn_305
                                      br 4 (;@13;)
                                    end
                                    local.get 1
                                    i32.const 7
                                    i32.store offset=28
                                    br 3 (;@13;)
                                  end
                                  local.get 0
                                  i32.const 0
                                  i32.gt_s
                                  br_if 2 (;@13;)
                                end
                                local.get 1
                                i32.const 40
                                i32.add
                                call $fn_268
                                drop
                                local.get 13
                                if (result i32)  ;; label = @15
                                  local.get 13
                                  i32.load offset=104
                                  local.get 13
                                  i32.load offset=108
                                  i32.const 1
                                  i32.sub
                                  i32.lt_s
                                else
                                  i32.const 0
                                end
                                br_if 4 (;@10;)
                                br 3 (;@11;)
                              end
                              local.get 1
                              i32.const 7
                              i32.store offset=28
                              br 2 (;@11;)
                            end
                            local.get 1
                            i32.const 40
                            i32.add
                            call $fn_268
                            drop
                            br 1 (;@11;)
                          end
                          local.get 2
                          local.get 29
                          i32.or
                          local.set 29
                          local.get 13
                          if (result i32)  ;; label = @12
                            local.get 13
                            i32.load offset=104
                            local.get 13
                            i32.load offset=108
                            i32.const 1
                            i32.sub
                            i32.lt_s
                          else
                            i32.const 0
                          end
                          br_if 1 (;@10;)
                        end
                      end
                      local.get 15
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 15
                      call $fn_305
                    end
                    i32.const 0
                    local.set 2
                    local.get 1
                    i32.load offset=28
                    i32.const 0
                    i32.gt_s
                    br_if 0 (;@8;)
                    i32.const 0
                    local.set 3
                    block  ;; label = @9
                      i32.const 1856836
                      i32.load
                      local.tee 5
                      i32.load offset=8
                      local.tee 8
                      local.get 5
                      i32.load
                      i32.eq
                      if  ;; label = @10
                        i32.const 32
                        local.get 8
                        i32.const 1
                        i32.shl
                        local.get 8
                        i32.const 8
                        i32.eq
                        select
                        local.tee 4
                        i32.const 0
                        i32.le_s
                        br_if 1 (;@9;)
                        local.get 4
                        i32.const 2
                        i32.shl
                        call $fn_228
                        local.tee 12
                        i32.eqz
                        br_if 1 (;@9;)
                        block  ;; label = @11
                          local.get 8
                          i32.const 0
                          i32.le_s
                          br_if 0 (;@11;)
                          local.get 8
                          local.get 5
                          i32.load offset=8
                          local.tee 0
                          local.get 0
                          local.get 8
                          i32.gt_s
                          select
                          local.tee 0
                          local.get 4
                          local.get 0
                          local.get 4
                          i32.lt_s
                          select
                          i32.const 2
                          i32.shl
                          local.tee 0
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 12
                          local.get 5
                          i32.load offset=4
                          local.get 0
                          memory.copy
                        end
                        local.get 5
                        i32.load8_u offset=12
                        if  ;; label = @11
                          local.get 5
                          i32.load offset=4
                          call $fn_214
                        end
                        local.get 5
                        i32.const 1
                        i32.store8 offset=12
                        local.get 5
                        local.get 4
                        i32.store offset=8
                        local.get 5
                        local.get 12
                        i32.store offset=4
                      end
                      i32.const 24
                      call $fn_228
                      local.tee 3
                      if  ;; label = @10
                        local.get 3
                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                        v128.store align=4
                        local.get 3
                        i64.const 0
                        i64.store offset=16 align=4
                      end
                      local.get 5
                      local.get 5
                      i32.load
                      local.tee 0
                      i32.const 1
                      i32.add
                      i32.store
                      local.get 5
                      i32.load offset=4
                      local.get 0
                      i32.const 2
                      i32.shl
                      i32.add
                      local.get 3
                      i32.store
                    end
                    local.get 3
                    i32.eqz
                    if  ;; label = @9
                      local.get 1
                      i32.const 7
                      i32.store offset=28
                      br 1 (;@8;)
                    end
                    local.get 3
                    local.get 20
                    call $fn_218
                    i32.store offset=12
                    local.get 3
                    local.get 20
                    i32.store offset=8
                    local.get 14
                    call $fn_218
                    local.set 0
                    local.get 3
                    local.get 29
                    i32.store offset=20
                    local.get 3
                    local.get 0
                    i32.store offset=4
                    local.get 3
                    local.get 14
                    i32.store
                    local.get 3
                    i32.load offset=16
                    local.tee 0
                    if  ;; label = @9
                      local.get 0
                      call $fn_367
                    end
                    local.get 3
                    local.get 22
                    i32.store offset=16
                    i32.const 1856820
                    i32.load
                    local.get 3
                    local.get 3
                    local.get 1
                    i32.const 28
                    i32.add
                    local.tee 0
                    call $fn_621
                    local.get 14
                    local.get 20
                    i32.ne
                    if  ;; label = @9
                      i32.const 1856820
                      i32.load
                      local.get 3
                      i32.const 8
                      i32.add
                      local.get 3
                      local.get 0
                      call $fn_621
                    end
                    local.get 1
                    i32.load offset=28
                    i32.const 0
                    i32.le_s
                    local.set 2
                  end
                  local.get 13
                  if  ;; label = @8
                    local.get 13
                    call $fn_305
                  end
                  local.get 10
                  if  ;; label = @8
                    local.get 10
                    call $fn_305
                  end
                  local.get 11
                  if  ;; label = @8
                    local.get 11
                    call $fn_305
                  end
                  local.get 1
                  i32.const 104
                  i32.add
                  call $fn_268
                  drop
                  local.get 2
                  br_if 0 (;@7;)
                end
                br 2 (;@4;)
              end
              i32.const 1856828
              i32.load
              local.tee 0
              i32.const 0
              i32.le_s
              br_if 4 (;@1;)
              local.get 1
              local.get 0
              i32.store offset=28
              br 4 (;@1;)
            end
            local.get 1
            i32.const 104
            i32.add
            call $fn_268
            drop
          end
          local.get 19
          i32.eqz
          br_if 0 (;@3;)
          local.get 19
          call $fn_305
        end
        local.get 24
        if  ;; label = @3
          local.get 24
          call $fn_305
        end
        local.get 23
        i32.eqz
        br_if 0 (;@2;)
        local.get 23
        call $fn_305
      end
      local.get 28
      if  ;; label = @2
        local.get 28
        call $fn_305
      end
      local.get 18
      if  ;; label = @2
        local.get 18
        call $fn_305
      end
      local.get 21
      if  ;; label = @2
        local.get 21
        call $fn_305
      end
      i32.const 1856828
      local.get 1
      i32.load offset=28
      i32.store
      i32.const 1856424
      i32.load
      drop
      i32.const 1856824
      i32.const 2
      i32.atomic.store
      i32.const 1856432
      i32.load
      drop
    end
    local.get 1
    i32.load offset=28
    local.get 1
    i32.const 176
    i32.add
    global.set 0
    i32.const 0
    i32.le_s)
  ;; Function 2439
  ;; Public source: SkQuads::RootsReal(double, double, double, double*) | src/core/SkQuads.cpp | match: exact
  (func $fn_2439 (type 104) (param f64 f64 f64 i32) (result i32)
    (local f64 f64 f64 i64 i64 i32)
    block  ;; label = @1
      local.get 0
      f64.const 0x0p+0 (;=0;)
      f64.ne
      if  ;; label = @2
        local.get 1
        local.get 0
        f64.div
        f64.abs
        f64.const 0x1.1c37937e08p+53 (;=1e+16;)
        f64.ge
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 1
      f64.const 0x0p+0 (;=0;)
      f64.eq
      local.get 1
      f64.abs
      f64.const 0x1p-23 (;=1.19209e-07;)
      f64.lt
      i32.or
      if  ;; label = @2
        local.get 3
        i64.const 0
        i64.store
        local.get 2
        f64.const 0x0p+0 (;=0;)
        f64.eq
        local.get 2
        f64.abs
        f64.const 0x1p-23 (;=1.19209e-07;)
        f64.lt
        i32.or
        return
      end
      local.get 3
      local.get 2
      f64.neg
      local.get 1
      f64.div
      local.tee 0
      f64.store
      local.get 0
      i64.reinterpret_f64
      i64.const 9223372036854775807
      i64.and
      i64.const 9218868437227405312
      i64.lt_u
      return
    end
    block (result f64)  ;; label = @1
      local.get 1
      f64.const -0x1p-1 (;=-0.5;)
      f64.mul
      local.tee 5
      local.get 5
      f64.mul
      local.tee 4
      local.get 0
      local.get 2
      f64.mul
      local.tee 6
      f64.sub
      local.tee 1
      f64.abs
      f64.const 0x1.8p+1 (;=3;)
      f64.mul
      local.get 4
      local.get 6
      f64.add
      f64.ge
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 2
        local.get 6
        f64.neg
        call $fn_594
        local.set 6
        local.get 1
        local.get 5
        local.get 5
        local.get 4
        f64.neg
        call $fn_594
        local.get 6
        f64.sub
        f64.add
        local.set 1
      end
      local.get 1
      f64.const 0x0p+0 (;=0;)
      f64.eq
      if  ;; label = @2
        local.get 5
        local.get 0
        f64.div
        local.tee 4
        br 1 (;@1;)
      end
      f64.const nan (;=nan;)
      local.set 4
      f64.const nan (;=nan;)
      local.get 1
      f64.const 0x0p+0 (;=0;)
      f64.gt
      i32.eqz
      br_if 0 (;@1;)
      drop
      local.get 2
      local.get 5
      local.get 1
      f64.sqrt
      local.tee 2
      local.get 2
      f64.neg
      local.get 5
      f64.const 0x0p+0 (;=0;)
      f64.gt
      select
      f64.add
      local.tee 2
      f64.div
      local.set 4
      local.get 2
      local.get 0
      f64.div
    end
    local.set 0
    local.get 1
    i64.reinterpret_f64
    local.tee 7
    i64.const 9223372036854775807
    i64.and
    local.tee 8
    i64.eqz
    local.get 7
    i64.const 1
    i64.sub
    i64.const 4503599627370495
    i64.lt_u
    i32.or
    local.get 8
    i64.const 4503599627370496
    i64.sub
    i64.const 9214364837600034816
    i64.lt_u
    local.get 7
    i64.const 0
    i64.ge_s
    i32.and
    i32.or
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    f64.const 0x0p+0 (;=0;)
    local.get 0
    local.get 0
    f64.const 0x0p+0 (;=0;)
    f64.eq
    local.get 0
    f64.abs
    f64.const 0x1p-23 (;=1.19209e-07;)
    f64.lt
    i32.or
    select
    local.tee 0
    i64.reinterpret_f64
    local.tee 7
    i64.const 9223372036854775807
    i64.and
    i64.const 9218868437227405311
    i64.le_u
    if  ;; label = @1
      local.get 3
      local.get 0
      f64.store
      i32.const 1
      local.set 9
    end
    f64.const 0x0p+0 (;=0;)
    local.get 4
    local.get 4
    f64.const 0x0p+0 (;=0;)
    f64.eq
    local.get 4
    f64.abs
    f64.const 0x1p-23 (;=1.19209e-07;)
    f64.lt
    i32.or
    select
    local.tee 0
    i64.reinterpret_f64
    i64.const 9223372036854775807
    i64.and
    i64.const 9218868437227405311
    i64.le_u
    if (result i32)  ;; label = @1
      local.get 3
      local.get 9
      i32.const 3
      i32.shl
      i32.add
      local.get 0
      f64.store
      local.get 7
      i64.const 9223372036854775807
      i64.and
      i64.const 9218868437227405311
      i64.gt_u
      if  ;; label = @2
        i32.const 1
        return
      end
      i32.const 1
      i32.const 2
      local.get 3
      f64.load
      local.get 3
      f64.load offset=8
      call $fn_1196
      select
    else
      local.get 9
    end)
  ;; Function 2440
  ;; Public source: createPath(char const*, int, char const*, int, char const*, icu::CharString&, UErrorCode*) | third_party/externals/icu/source/common/uresbund.cpp | match: exact
  (func $fn_2440 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 8
    global.set 0
    local.get 5
    i32.const 0
    i32.store offset=52
    local.get 5
    i32.load
    i32.const 0
    i32.store8
    local.get 5
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            local.get 5
            local.get 2
            local.get 3
            local.get 6
            call $fn_278
            drop
            local.get 6
            i32.load
            i32.const 0
            i32.gt_s
            br_if 2 (;@2;)
            local.get 2
            local.get 3
            i32.add
            local.set 7
            local.get 1
            i32.const 0
            i32.le_s
            if  ;; label = @5
              local.get 2
              local.set 5
              br 2 (;@3;)
            end
            local.get 0
            local.get 1
            i32.add
            local.set 9
            local.get 2
            local.set 5
            loop  ;; label = @5
              local.get 0
              i32.const 1
              i32.add
              local.set 1
              local.get 0
              i32.load8_u
              i32.const 47
              i32.ne
              if  ;; label = @6
                local.get 1
                local.tee 0
                local.get 9
                i32.lt_u
                br_if 1 (;@5;)
              end
              block  ;; label = @6
                local.get 5
                local.get 7
                i32.ge_u
                br_if 0 (;@6;)
                local.get 2
                local.get 3
                i32.add
                local.set 10
                loop  ;; label = @7
                  local.get 5
                  i32.const 1
                  i32.add
                  local.set 0
                  local.get 5
                  i32.load8_u
                  i32.const 47
                  i32.eq
                  if  ;; label = @8
                    local.get 0
                    local.set 5
                    br 2 (;@6;)
                  end
                  local.get 0
                  local.tee 5
                  local.get 10
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 10
                local.set 5
              end
              local.get 1
              local.get 9
              i32.ge_u
              br_if 2 (;@3;)
              local.get 1
              local.set 0
              local.get 5
              local.get 7
              i32.lt_u
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          local.get 8
          i32.const 4
          i32.add
          local.set 1
          local.get 8
          local.get 4
          call $fn_283
          br 2 (;@1;)
        end
        local.get 5
        local.get 7
        i32.ge_u
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 4
          i32.load8_u
          local.tee 1
          i32.eqz
          br_if 1 (;@2;)
          block  ;; label = @4
            local.get 5
            local.get 7
            i32.ge_u
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 5
              i32.const 1
              i32.add
              local.set 0
              local.get 5
              i32.load8_u
              i32.const 47
              i32.eq
              if  ;; label = @6
                local.get 0
                local.set 5
                br 2 (;@4;)
              end
              local.get 0
              local.tee 5
              local.get 7
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 7
            local.set 5
          end
          loop  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.const 255
              i32.and
              local.tee 0
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.const 47
              i32.eq
              br_if 0 (;@5;)
              local.get 4
              i32.load8_u offset=1
              local.set 1
              local.get 4
              i32.const 1
              i32.add
              local.set 4
              br 1 (;@4;)
            end
          end
          local.get 4
          local.get 0
          i32.const 47
          i32.eq
          i32.add
          local.set 4
          local.get 5
          local.get 7
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 8
      i32.const 12
      i32.add
      local.set 1
      local.get 8
      i32.const 8
      i32.add
      local.get 4
      call $fn_283
    end
    i32.load
    local.get 1
    i32.load
    local.get 6
    call $fn_278
    drop
    local.get 8
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2441
  ;; Public source: res_findResource | third_party/externals/icu/source/common/uresdata.cpp | match: close
  (func $fn_2441 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    local.get 2
    i32.load
    local.set 4
    local.get 7
    i32.const 0
    i32.store offset=12
    block  ;; label = @1
      local.get 4
      i32.load8_u
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 28
      i32.shr_u
      local.set 5
      block  ;; label = @2
        local.get 1
        i32.const -1610612736
        i32.lt_s
        br_if 0 (;@2;)
        local.get 5
        i32.const 2
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        i32.const -536870912
        i32.and
        i32.const 1073741824
        i32.eq
        br_if 0 (;@2;)
        i32.const -1
        local.set 1
        br 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 1
        local.set 6
        local.get 4
        i32.load8_u
        i32.eqz
        br_if 1 (;@1;)
        local.get 6
        i32.const -1
        i32.eq
        br_if 1 (;@1;)
        local.get 5
        i32.const 14
        i32.and
        local.set 9
        block  ;; label = @3
          local.get 5
          i32.const 2
          i32.eq
          local.tee 5
          br_if 0 (;@3;)
          local.get 9
          i32.const 4
          i32.sub
          br_table 0 (;@3;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 0 (;@3;) 2 (;@1;)
        end
        local.get 2
        block (result i32)  ;; label = @3
          local.get 4
          i32.const 47
          call $via_make_webgl_gr_context_353
          local.tee 8
          if  ;; label = @4
            local.get 4
            local.get 8
            i32.eq
            if  ;; label = @5
              i32.const -1
              local.set 1
              br 4 (;@1;)
            end
            local.get 8
            i32.const 0
            i32.store8
            local.get 8
            i32.const 1
            i32.add
            br 1 (;@3;)
          end
          local.get 4
          call $fn_218
          local.get 4
          i32.add
        end
        i32.store
        block  ;; label = @3
          local.get 9
          i32.const 4
          i32.eq
          local.get 5
          i32.or
          if  ;; label = @4
            local.get 3
            local.get 4
            i32.store
            local.get 0
            local.get 6
            local.get 7
            i32.const 8
            i32.add
            local.get 3
            call $fn_1480
            local.set 1
            br 1 (;@3;)
          end
          i32.const -1
          local.set 1
          local.get 9
          i32.const 8
          i32.ne
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 4
            local.get 7
            i32.const 12
            i32.add
            call $fn_630
            local.tee 4
            i32.const 0
            i32.lt_s
            br_if 0 (;@4;)
            local.get 7
            i32.load offset=12
            i32.load8_u
            br_if 0 (;@4;)
            local.get 6
            i32.const 268435455
            i32.and
            local.set 5
            block  ;; label = @5
              block  ;; label = @6
                local.get 6
                i32.const 28
                i32.shr_u
                i32.const 8
                i32.sub
                br_table 0 (;@6;) 1 (;@5;) 2 (;@4;)
              end
              local.get 5
              i32.eqz
              br_if 1 (;@4;)
              local.get 4
              local.get 0
              i32.load offset=4
              local.get 5
              i32.const 2
              i32.shl
              i32.add
              local.tee 6
              i32.load
              i32.ge_s
              br_if 1 (;@4;)
              local.get 6
              local.get 4
              i32.const 2
              i32.shl
              i32.add
              i32.load offset=4
              local.set 1
              br 1 (;@4;)
            end
            local.get 4
            local.get 0
            i32.load offset=8
            local.get 5
            i32.const 1
            i32.shl
            i32.add
            local.tee 6
            i32.load16_u
            i32.ge_u
            br_if 0 (;@4;)
            local.get 6
            local.get 4
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u offset=2
            local.tee 4
            local.get 0
            i32.load offset=32
            local.tee 1
            i32.ge_s
            if (result i32)  ;; label = @5
              local.get 0
              i32.load offset=28
              local.get 4
              local.get 1
              i32.sub
              i32.add
            else
              local.get 4
            end
            i32.const 1610612736
            i32.or
            local.set 1
          end
          local.get 3
          i32.const 0
          i32.store
        end
        local.get 1
        i32.const 28
        i32.shr_u
        local.set 5
        local.get 2
        i32.load
        local.set 4
        local.get 8
        br_if 0 (;@2;)
      end
    end
    local.get 7
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 2442
  ;; Public source: icu::ResourceDataValue::getBinary(int&, UErrorCode&) const | third_party/externals/icu/source/common/uresdata.cpp | match: exact
  ;; Initial table slot: 3831
  (func $fn_2442 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    local.get 2
    i32.load
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 3
      i32.const -268435456
      i32.and
      i32.const 268435456
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.load offset=4
        local.set 0
        local.get 1
        local.get 3
        i32.const 268435455
        i32.and
        local.tee 2
        if (result i32)  ;; label = @3
          local.get 0
          i32.load offset=4
          local.get 2
          i32.const 2
          i32.shl
          i32.add
        else
          i32.const 536408
        end
        local.tee 2
        i32.load
        i32.store
        local.get 2
        i32.const 4
        i32.add
        return
      end
      local.get 1
      i32.const 0
      i32.store
      local.get 2
      i32.const 17
      i32.store
    end
    i32.const 0)
  ;; Function 2443
  ;; Public source: icu::UDataPathIterator::next(UErrorCode*) | third_party/externals/icu/source/common/udata.cpp | match: likely
  (func $fn_2443 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64)
    block  ;; label = @1
      local.get 1
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      i32.const 80
      i32.add
      local.set 3
      loop  ;; label = @2
        local.get 0
        i32.load offset=4
        local.tee 4
        i32.eqz
        br_if 1 (;@1;)
        block  ;; label = @3
          block (result i32)  ;; label = @4
            local.get 0
            i32.load offset=24
            local.get 4
            i32.eq
            if  ;; label = @5
              local.get 0
              local.get 0
              i32.load
              i32.store offset=4
              local.get 4
              call $fn_218
              br 1 (;@4;)
            end
            local.get 0
            local.get 4
            i32.const 58
            call $via_make_webgl_gr_context_353
            local.tee 2
            i32.store offset=4
            local.get 2
            i32.eqz
            if  ;; label = @5
              local.get 4
              call $fn_218
              br 1 (;@4;)
            end
            local.get 0
            local.get 2
            i32.const 1
            i32.add
            i32.store offset=4
            local.get 2
            local.get 4
            i32.sub
          end
          local.tee 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.const 0
          i32.store offset=132
          local.get 0
          i32.load offset=80
          i32.const 0
          i32.store8
          local.get 3
          local.get 4
          local.get 5
          local.get 1
          call $fn_278
          drop
          local.get 0
          i32.load offset=80
          local.tee 6
          i32.const 47
          call $fn_986
          local.set 2
          block  ;; label = @4
            block  ;; label = @5
              local.get 5
              i32.const 4
              i32.lt_s
              local.tee 7
              br_if 0 (;@5;)
              local.get 0
              i32.load8_u offset=192
              i32.eqz
              br_if 0 (;@5;)
              local.get 5
              local.get 6
              i32.add
              i32.const 4
              i32.sub
              local.get 0
              i32.load offset=12
              i32.const 4
              call $fn_273
              br_if 0 (;@5;)
              local.get 2
              i32.const 1
              i32.add
              local.get 6
              local.get 2
              select
              local.tee 4
              local.get 0
              i32.load offset=8
              local.get 0
              i32.load offset=20
              local.tee 2
              call $fn_273
              br_if 0 (;@5;)
              local.get 4
              call $fn_218
              local.get 2
              i32.const 4
              i32.add
              i32.eq
              br_if 1 (;@4;)
            end
            local.get 5
            local.get 6
            i32.add
            local.tee 2
            i32.const 1
            i32.sub
            i32.load8_u
            i32.const 47
            i32.ne
            if  ;; label = @5
              local.get 7
              i32.eqz
              if  ;; label = @6
                local.get 2
                i32.const 4
                i32.sub
                i32.const 32201
                i32.const 4
                call $fn_273
                i32.eqz
                br_if 3 (;@3;)
              end
              block  ;; label = @6
                local.get 0
                i32.load offset=188
                local.tee 4
                i32.eqz
                br_if 0 (;@6;)
                local.get 4
                local.get 5
                i32.ge_s
                br_if 0 (;@6;)
                local.get 2
                local.get 4
                i32.sub
                local.get 0
                i32.load offset=136
                call $fn_235
                br_if 0 (;@6;)
                local.get 3
                local.get 5
                local.get 4
                i32.sub
                call $fn_3265
              end
              local.get 3
              i32.const 47
              local.get 1
              call $fn_376
              drop
            end
            local.get 3
            local.get 0
            i32.load offset=136
            i32.const 1
            i32.add
            local.get 0
            i32.load offset=188
            i32.const 1
            i32.sub
            local.get 1
            call $fn_278
            drop
            local.get 0
            i32.load offset=16
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const 5
            i32.ge_s
            if  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.load
                i32.const 0
                i32.gt_s
                br_if 0 (;@6;)
                local.get 3
                i32.load offset=52
                local.tee 2
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                local.get 3
                i32.load
                local.get 2
                i32.add
                i32.const 1
                i32.sub
                i32.load8_u
                i32.const 47
                i32.eq
                br_if 0 (;@6;)
                local.get 3
                local.get 2
                i32.const 2
                i32.add
                i32.const 0
                local.get 1
                call $fn_1719
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                local.get 3
                i32.load offset=52
                local.tee 2
                i32.const 1
                i32.add
                i32.store offset=52
                local.get 2
                local.get 3
                i32.load
                i32.add
                i32.const 47
                i32.store8
                local.get 3
                i32.load
                local.get 3
                i32.load offset=52
                i32.add
                i32.const 0
                i32.store8
              end
            end
            local.get 3
            local.get 0
            i64.load offset=12 align=4
            local.tee 8
            i32.wrap_i64
            local.get 8
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            local.get 1
            call $fn_278
            drop
          end
          local.get 3
          i32.load
          return
        end
        local.get 0
        i32.load
        br_if 0 (;@2;)
      end
    end
    i32.const 0)
  ;; Function 2444
  (func $fn_2444 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 6
    global.set 0
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    block  ;; label = @1
      local.get 3
      i32.load
      local.tee 7
      i32.load8_s
      local.tee 8
      i32.const 48
      i32.sub
      i32.const 255
      i32.and
      i32.const 9
      i32.le_u
      if  ;; label = @2
        local.get 7
        i32.load8_s offset=1
        local.tee 9
        i32.const 58
        i32.sub
        i32.const 255
        i32.and
        i32.const 246
        i32.lt_u
        br_if 1 (;@1;)
        local.get 7
        i32.load8_s offset=2
        local.tee 11
        i32.const 58
        i32.sub
        i32.const 255
        i32.and
        i32.const 246
        i32.lt_u
        br_if 1 (;@1;)
        local.get 7
        i32.load8_u offset=3
        br_if 1 (;@1;)
        local.get 8
        i32.const 10
        i32.mul
        local.get 9
        i32.add
        i32.const 10
        i32.mul
        local.get 11
        i32.add
        i32.const 5327
        i32.sub
        local.set 10
        br 1 (;@1;)
      end
      local.get 8
      i32.const 65
      i32.sub
      local.tee 8
      i32.const 25
      i32.gt_u
      br_if 0 (;@1;)
      local.get 7
      i32.load8_s offset=1
      i32.const 65
      i32.sub
      local.tee 9
      i32.const 25
      i32.gt_u
      br_if 0 (;@1;)
      local.get 7
      i32.load8_u offset=2
      br_if 0 (;@1;)
      local.get 8
      i32.const 26
      i32.mul
      local.get 9
      i32.add
      i32.const 1001
      i32.add
      local.set 10
    end
    local.get 0
    i32.const 0
    i32.store offset=24
    local.get 0
    local.get 4
    i32.store offset=20
    local.get 0
    local.get 10
    i32.store offset=16
    block  ;; label = @1
      local.get 5
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 6
      i32.const 0
      i32.store offset=60
      local.get 6
      i32.const 40
      i32.store offset=12
      local.get 6
      i32.const 0
      i32.store16 offset=16
      local.get 6
      local.get 6
      i32.const 17
      i32.add
      i32.store offset=8
      local.get 6
      i32.const 8
      i32.add
      local.tee 4
      local.get 1
      i64.load align=4
      local.tee 12
      i32.wrap_i64
      local.get 12
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      local.get 5
      call $fn_278
      i32.const 0
      local.get 5
      call $fn_376
      drop
      local.get 6
      i32.load offset=60
      local.set 7
      local.get 4
      local.get 2
      i64.load align=4
      local.tee 12
      i32.wrap_i64
      local.get 12
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      local.get 5
      call $fn_278
      i32.const 0
      local.get 5
      call $fn_376
      drop
      local.get 6
      i32.load offset=60
      local.set 2
      local.get 4
      local.get 3
      i64.load align=4
      local.tee 12
      i32.wrap_i64
      local.get 12
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      local.get 5
      call $fn_278
      drop
      local.get 0
      local.get 4
      local.get 5
      call $fn_9046
      local.tee 1
      i32.store offset=12
      local.get 5
      i32.load
      i32.const 0
      i32.le_s
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.store
        local.get 0
        local.get 1
        local.get 2
        i32.add
        i32.store offset=8
        local.get 0
        local.get 1
        local.get 7
        i32.add
        i32.store offset=4
      end
      local.get 6
      i32.load8_u offset=16
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.load offset=8
      call $fn_214
    end
    local.get 6
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 2445
  ;; Public source: icu::UVector::removeElementAt(int) | third_party/externals/icu/source/common/uvector.cpp | match: exact
  (func $fn_2445 (type 2) (param i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=4
      local.tee 2
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      i32.load
      local.set 3
      local.get 2
      i32.const 1
      i32.sub
      local.tee 2
      local.get 1
      i32.gt_u
      if  ;; label = @2
        loop  ;; label = @3
          local.get 0
          i32.load offset=12
          local.tee 2
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          local.get 2
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.store
          local.get 1
          local.get 0
          i32.load offset=4
          i32.const 1
          i32.sub
          local.tee 2
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 2
      i32.store offset=4
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      call_indirect (type 0)
    end)
  ;; Function 2446
  ;; Public source: ulocimp_forLanguageTag(char const*, int, int*, UErrorCode&) | third_party/externals/icu/source/common/uloc_tag.cpp | match: exact
  (func $fn_2446 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 4
    i32.load
    local.get 0
    i32.const 0
    i32.store offset=52
    local.get 0
    i32.const 40
    i32.store offset=4
    local.get 0
    local.get 0
    i32.const 9
    i32.add
    i32.store
    local.get 0
    i32.const 0
    i32.store16 offset=8
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 1
      local.get 2
      local.get 5
      i32.const 8
      i32.add
      local.tee 1
      local.get 0
      i32.store offset=4
      local.get 1
      i32.const 944060
      i32.store
      local.get 1
      local.get 3
      local.get 4
      call $fn_5037
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2447
  ;; Public source: uenum_next | third_party/externals/icu/source/common/uenum.cpp | match: exact
  (func $fn_2447 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.eqz
      if  ;; label = @2
        br 1 (;@1;)
      end
      local.get 2
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=20
      local.tee 5
      if  ;; label = @2
        local.get 1
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 2
          local.get 5
          call_indirect (type 5)
          local.set 3
          br 2 (;@1;)
        end
        local.get 4
        i32.const 0
        i32.store offset=12
        local.get 0
        local.get 4
        i32.const 12
        i32.add
        local.get 2
        local.get 5
        call_indirect (type 5)
        local.set 3
        br 1 (;@1;)
      end
      local.get 2
      i32.const 16
      i32.store
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 3)
  ;; Function 2448
  (func $fn_2448 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load16_u offset=4
    local.tee 3
    i32.extend16_s
    local.set 4
    block (result i32)  ;; label = @1
      i32.const 0
      local.get 3
      i32.const 17
      i32.and
      br_if 0 (;@1;)
      drop
      local.get 0
      i32.const 6
      i32.add
      local.get 4
      i32.const 2
      i32.and
      br_if 0 (;@1;)
      drop
      local.get 0
      i32.load offset=16
    end
    local.tee 6
    local.get 1
    i32.load
    local.tee 5
    i32.const 1
    i32.shl
    i32.add
    local.set 3
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.get 4
      i32.const 5
      i32.shr_s
      local.get 4
      i32.const 0
      i32.lt_s
      select
      local.get 5
      i32.sub
      local.tee 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 3
      local.get 4
      i32.const 1
      i32.shl
      i32.add
      loop  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.load16_u
          local.tee 5
          i32.const 255
          i32.le_u
          if  ;; label = @4
            local.get 5
            i32.const 535104
            i32.add
            i32.load8_u
            i32.const 4
            i32.and
            br_if 1 (;@3;)
            br 3 (;@1;)
          end
          local.get 5
          i32.const 8234
          i32.sub
          i32.const 65535
          i32.and
          i32.const 65508
          i32.lt_u
          br_if 2 (;@1;)
          local.get 5
          i32.const 8208
          i32.sub
          i32.const 65535
          i32.and
          i32.const 24
          i32.lt_u
          br_if 2 (;@1;)
        end
        local.get 3
        i32.const 2
        i32.add
        local.set 3
        local.get 4
        i32.const 1
        i32.gt_s
        local.get 4
        i32.const 1
        i32.sub
        local.set 4
        br_if 0 (;@2;)
      end
      local.set 3
    end
    local.get 3
    local.get 6
    i32.sub
    i32.const 1
    i32.shr_s
    local.set 0
    local.get 2
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.store
    end
    local.get 0)
  ;; Function 2449
  (func $fn_2449 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    local.set 7
    local.get 2
    local.set 8
    i32.const 0
    local.set 0
    i32.const 0
    local.set 2
    i32.const 1114112
    local.set 18
    block  ;; label = @1
      local.get 1
      local.tee 11
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1
      local.set 4
      local.get 7
      i32.load offset=32
      local.set 19
      block (result i32)  ;; label = @2
        local.get 7
        i32.load offset=52
        local.tee 1
        i32.eqz
        if  ;; label = @3
          local.get 7
          i32.load16_u offset=22
          local.set 12
          local.get 7
          i32.load16_u offset=20
          local.set 14
          local.get 7
          i32.load
          local.set 9
          local.get 7
          i32.const 8
          i32.add
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=144160
        local.set 12
        local.get 1
        i32.load offset=144156
        local.set 14
        local.get 1
        i32.const 144128
        i32.add
      end
      i32.load
      local.set 15
      local.get 8
      local.get 7
      i32.load offset=24
      call $fn_1334
      local.set 10
      block  ;; label = @2
        local.get 19
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 9
        i32.const 4160
        i32.add
        local.set 22
        i32.const -1
        local.set 6
        i32.const -1
        local.set 5
        i32.const 0
        local.set 1
        loop  ;; label = @3
          i32.const 1114112
          local.get 1
          i32.const 2048
          i32.add
          local.tee 3
          local.get 3
          i32.const 1114112
          i32.gt_s
          select
          local.set 4
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.const 65535
                i32.le_s
                if  ;; label = @7
                  local.get 1
                  i32.const -2048
                  i32.and
                  i32.const 55296
                  i32.eq
                  br_if 1 (;@6;)
                  local.get 1
                  i32.const 5
                  i32.shr_s
                  local.set 13
                  br 2 (;@5;)
                end
                block (result i32)  ;; label = @7
                  local.get 9
                  if  ;; label = @8
                    local.get 22
                    local.get 1
                    i32.const 10
                    i32.shr_u
                    i32.const 4194302
                    i32.and
                    i32.add
                    i32.load16_u
                    br 1 (;@7;)
                  end
                  local.get 7
                  i32.load offset=52
                  local.get 1
                  i32.const 9
                  i32.shr_u
                  i32.const 8388604
                  i32.and
                  i32.add
                  i32.load
                end
                local.tee 13
                local.get 5
                i32.ne
                br_if 1 (;@5;)
                local.get 1
                local.get 0
                i32.sub
                i32.const 2047
                i32.le_s
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
              local.get 1
              i32.const 1024
              i32.and
              local.tee 5
              i32.const 56320
              i32.add
              local.set 4
              i32.const 1728
              i32.const 2048
              local.get 5
              select
              local.set 13
            end
            local.get 13
            local.get 14
            i32.eq
            if  ;; label = @5
              local.get 2
              local.get 10
              i32.eq
              if  ;; label = @6
                local.get 10
                local.set 2
                local.get 14
                local.set 5
                br 2 (;@4;)
              end
              local.get 0
              local.get 1
              i32.ge_s
              if  ;; label = @6
                local.get 10
                local.set 2
                local.get 1
                local.set 0
                local.get 14
                local.set 5
                local.get 12
                local.set 6
                br 2 (;@4;)
              end
              local.get 8
              local.get 0
              local.get 1
              i32.const 1
              i32.sub
              local.get 2
              local.get 11
              call_indirect (type 8)
              local.get 10
              local.set 2
              local.get 1
              local.set 0
              local.get 14
              local.set 5
              local.get 12
              local.set 6
              br_if 1 (;@4;)
              br 4 (;@1;)
            end
            block  ;; label = @5
              local.get 1
              i32.const 5
              i32.shr_u
              i32.const 63
              i32.and
              local.tee 5
              i32.const 64
              local.get 4
              i32.const 5
              i32.shr_u
              i32.const 63
              i32.and
              local.get 1
              local.get 4
              i32.xor
              i32.const 2048
              i32.ge_u
              select
              local.tee 20
              i32.ge_u
              br_if 0 (;@5;)
              local.get 9
              local.get 13
              i32.const 1
              i32.shl
              i32.add
              local.set 21
              local.get 15
              i32.eqz
              if  ;; label = @6
                loop  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block (result i32)  ;; label = @10
                        local.get 9
                        if  ;; label = @11
                          local.get 21
                          local.get 5
                          i32.const 1
                          i32.shl
                          i32.add
                          i32.load16_u
                          i32.const 2
                          i32.shl
                          br 1 (;@10;)
                        end
                        local.get 7
                        i32.load offset=52
                        local.get 5
                        local.get 13
                        i32.add
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.const 2176
                        i32.add
                        i32.load
                      end
                      local.tee 4
                      local.get 6
                      i32.eq
                      local.get 1
                      local.get 0
                      i32.sub
                      i32.const 31
                      i32.gt_s
                      i32.and
                      i32.eqz
                      if  ;; label = @10
                        local.get 4
                        local.get 12
                        i32.ne
                        br_if 1 (;@9;)
                        block  ;; label = @11
                          local.get 2
                          local.get 10
                          i32.eq
                          if  ;; label = @12
                            local.get 0
                            local.set 3
                            br 1 (;@11;)
                          end
                          local.get 1
                          local.set 3
                          local.get 0
                          local.get 1
                          i32.ge_s
                          br_if 0 (;@11;)
                          local.get 8
                          local.get 0
                          local.get 1
                          i32.const 1
                          i32.sub
                          local.get 2
                          local.get 11
                          call_indirect (type 8)
                          i32.eqz
                          br_if 10 (;@1;)
                        end
                        local.get 1
                        i32.const 32
                        i32.add
                        local.set 1
                        local.get 10
                        local.set 2
                        local.get 3
                        local.set 0
                        local.get 12
                        local.set 6
                        br 2 (;@8;)
                      end
                      local.get 1
                      i32.const 32
                      i32.add
                      local.set 1
                      br 1 (;@8;)
                    end
                    local.get 9
                    local.get 4
                    i32.const 1
                    i32.shl
                    i32.add
                    local.set 16
                    i32.const 0
                    local.set 3
                    loop  ;; label = @9
                      block  ;; label = @10
                        local.get 8
                        local.get 16
                        local.get 3
                        i32.const 1
                        i32.shl
                        i32.add
                        i32.load16_u
                        call $fn_1334
                        local.tee 6
                        local.get 2
                        i32.eq
                        br_if 0 (;@10;)
                        local.get 0
                        local.get 1
                        i32.ge_s
                        if  ;; label = @11
                          local.get 6
                          local.set 2
                          local.get 1
                          local.set 0
                          br 1 (;@10;)
                        end
                        local.get 8
                        local.get 0
                        local.get 1
                        i32.const 1
                        i32.sub
                        local.get 2
                        local.get 11
                        call_indirect (type 8)
                        local.get 6
                        local.set 2
                        local.get 1
                        local.set 0
                        i32.eqz
                        br_if 9 (;@1;)
                      end
                      local.get 1
                      i32.const 1
                      i32.add
                      local.set 1
                      local.get 3
                      i32.const 1
                      i32.add
                      local.tee 3
                      i32.const 32
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 4
                    local.set 6
                  end
                  local.get 5
                  i32.const 1
                  i32.add
                  local.tee 5
                  local.get 20
                  i32.ne
                  br_if 0 (;@7;)
                  br 2 (;@5;)
                end
                unreachable
              end
              loop  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block (result i32)  ;; label = @9
                      local.get 9
                      if  ;; label = @10
                        local.get 21
                        local.get 5
                        i32.const 1
                        i32.shl
                        i32.add
                        i32.load16_u
                        i32.const 2
                        i32.shl
                        br 1 (;@9;)
                      end
                      local.get 7
                      i32.load offset=52
                      local.get 5
                      local.get 13
                      i32.add
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.const 2176
                      i32.add
                      i32.load
                    end
                    local.tee 4
                    local.get 6
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 1
                    local.get 0
                    i32.sub
                    i32.const 32
                    i32.lt_s
                    br_if 0 (;@8;)
                    local.get 1
                    i32.const 32
                    i32.add
                    local.set 1
                    br 1 (;@7;)
                  end
                  local.get 4
                  local.get 12
                  i32.ne
                  if  ;; label = @8
                    local.get 15
                    local.get 4
                    i32.const 2
                    i32.shl
                    i32.add
                    local.set 16
                    i32.const 0
                    local.set 3
                    loop  ;; label = @9
                      block  ;; label = @10
                        local.get 8
                        local.get 16
                        local.get 3
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load
                        call $fn_1334
                        local.tee 6
                        local.get 2
                        i32.eq
                        br_if 0 (;@10;)
                        local.get 0
                        local.get 1
                        i32.ge_s
                        if  ;; label = @11
                          local.get 6
                          local.set 2
                          local.get 1
                          local.set 0
                          br 1 (;@10;)
                        end
                        local.get 8
                        local.get 0
                        local.get 1
                        i32.const 1
                        i32.sub
                        local.get 2
                        local.get 11
                        call_indirect (type 8)
                        local.get 6
                        local.set 2
                        local.get 1
                        local.set 0
                        i32.eqz
                        br_if 9 (;@1;)
                      end
                      local.get 1
                      i32.const 1
                      i32.add
                      local.set 1
                      local.get 3
                      i32.const 1
                      i32.add
                      local.tee 3
                      i32.const 32
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 4
                    local.set 6
                    br 1 (;@7;)
                  end
                  block  ;; label = @8
                    local.get 2
                    local.get 10
                    i32.eq
                    if  ;; label = @9
                      local.get 0
                      local.set 3
                      br 1 (;@8;)
                    end
                    local.get 1
                    local.set 3
                    local.get 0
                    local.get 1
                    i32.ge_s
                    br_if 0 (;@8;)
                    local.get 8
                    local.get 0
                    local.get 1
                    i32.const 1
                    i32.sub
                    local.get 2
                    local.get 11
                    call_indirect (type 8)
                    i32.eqz
                    br_if 7 (;@1;)
                  end
                  local.get 1
                  i32.const 32
                  i32.add
                  local.set 1
                  local.get 10
                  local.set 2
                  local.get 3
                  local.set 0
                  local.get 12
                  local.set 6
                end
                local.get 5
                i32.const 1
                i32.add
                local.tee 5
                local.get 20
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 1
            local.set 3
            local.get 13
            local.set 5
          end
          local.get 3
          i32.const 1114112
          i32.lt_s
          local.set 4
          local.get 3
          i32.const 1114112
          i32.ge_s
          br_if 1 (;@2;)
          local.get 3
          local.tee 1
          local.get 19
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.eqz
            if  ;; label = @5
              i32.const 1114112
              local.get 3
              local.get 3
              i32.const 1114112
              i32.ge_s
              select
              local.set 18
              br 1 (;@4;)
            end
            local.get 8
            block (result i32)  ;; label = @5
              local.get 9
              if  ;; label = @6
                local.get 7
                i32.load offset=36
                local.set 1
                local.get 15
                if  ;; label = @7
                  local.get 15
                  local.get 1
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  br 2 (;@5;)
                end
                local.get 9
                local.get 1
                i32.const 1
                i32.shl
                i32.add
                i32.load16_u
                br 1 (;@5;)
              end
              local.get 7
              i32.load offset=52
              local.tee 1
              i32.load offset=144128
              local.get 1
              i32.load offset=144148
              i32.const 2
              i32.shl
              i32.add
              i32.const 16
              i32.sub
              i32.load
            end
            call $fn_1334
            local.tee 1
            local.get 2
            i32.ne
            br_if 1 (;@3;)
          end
          local.get 2
          local.set 1
          local.get 0
          local.set 3
          br 1 (;@2;)
        end
        local.get 0
        local.get 3
        i32.ge_s
        br_if 0 (;@2;)
        local.get 8
        local.get 0
        local.get 3
        i32.const 1
        i32.sub
        local.get 2
        local.get 11
        call_indirect (type 8)
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 8
      local.get 3
      local.get 18
      i32.const 1
      i32.sub
      local.get 1
      local.get 11
      call_indirect (type 8)
      drop
    end)
  ;; Function 2450
  (func $fn_2450 (type 5) (param i32 i32 i32) (result i32)
    block  ;; label = @1
      local.get 2
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.const 0
      local.get 2
      local.get 1
      i32.load offset=52
      i32.load offset=16
      call_indirect (type 8)
      local.set 0
      local.get 2
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 7
        i32.store
        i32.const 0
        return
      end
      local.get 0
      local.get 0
      i32.load offset=8
      i32.const -9
      i32.and
      i32.store offset=8
    end
    local.get 0)
  ;; Function 2451
  ;; Public source: icu::UnicodeString::getChar32Start(int) const | third_party/externals/icu/source/common/unistr.cpp | match: close
  (func $fn_2451 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=8
    local.get 0
    i32.load16_s offset=4
    local.tee 2
    i32.const 5
    i32.shr_s
    local.get 2
    i32.const 0
    i32.lt_s
    select
    local.get 1
    i32.gt_u
    if (result i32)  ;; label = @1
      local.get 1
      i32.const 0
      i32.le_s
      if  ;; label = @2
        local.get 1
        return
      end
      local.get 1
      i32.const 1
      i32.shl
      local.get 0
      i32.const 6
      i32.add
      local.get 0
      i32.load offset=16
      local.get 2
      i32.const 2
      i32.and
      select
      i32.add
      local.tee 0
      i32.load16_u
      i32.const -1024
      i32.and
      i32.const 56320
      i32.ne
      if  ;; label = @2
        local.get 1
        return
      end
      local.get 1
      local.get 0
      i32.const 2
      i32.sub
      i32.load16_u
      i32.const 64512
      i32.and
      i32.const 55296
      i32.eq
      i32.sub
    else
      i32.const 0
    end)
  ;; Function 2452
  (func $fn_2452 (type 2) (param i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=4
      i32.const 4
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      i32.const 4
      i32.sub
      i32.const 1
      i32.atomic.rmw.sub
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      i32.const 4
      i32.sub
      call $fn_214
    end
    local.get 0
    local.get 1
    i32.load16_u offset=4
    local.tee 2
    i32.store16 offset=4
    local.get 2
    i32.extend16_s
    local.set 3
    block  ;; label = @1
      local.get 2
      i32.const 2
      i32.and
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.eq
        br_if 1 (;@1;)
        local.get 3
        i32.const 5
        i32.shr_s
        i32.const 1
        i32.shl
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.const 6
        i32.add
        local.get 1
        i32.const 6
        i32.add
        local.get 2
        memory.copy
        return
      end
      local.get 0
      local.get 1
      i32.load offset=16
      i32.store offset=16
      local.get 0
      local.get 1
      i32.load offset=12
      i32.store offset=12
      local.get 3
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.load offset=8
        i32.store offset=8
      end
      local.get 1
      i32.const 1
      i32.store16 offset=4
      local.get 1
      i64.const 0
      i64.store offset=12 align=4
    end)
  ;; Function 2453
  (func $fn_2453 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.const 2
    i32.store16 offset=4
    local.get 0
    i32.const 943520
    i32.store
    local.get 2
    local.get 1
    i64.load align=4
    local.tee 20
    i64.store
    local.get 2
    local.get 20
    i64.store offset=8
    local.get 2
    local.set 16
    i32.const 0
    local.set 2
    global.get 0
    i32.const 16
    i32.sub
    local.tee 14
    global.set 0
    local.get 0
    local.tee 8
    i32.load16_u offset=4
    local.tee 0
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 8
      i32.const 2
      i32.store16 offset=4
      i32.const 2
      local.set 0
    end
    block  ;; label = @1
      i32.const 29
      local.get 16
      i32.load offset=4
      local.tee 3
      i32.const 1
      i32.add
      local.get 3
      i32.const 29
      i32.le_s
      select
      local.tee 1
      i32.const -1
      i32.lt_s
      br_if 0 (;@1;)
      local.get 8
      local.get 1
      i32.const -1
      i32.const 1
      i32.const 0
      call $fn_1336
      local.get 8
      i32.load16_u offset=4
      local.set 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        local.set 0
        br 1 (;@1;)
      end
      local.get 8
      local.get 1
      i32.const 15
      i32.and
      i32.const 16
      i32.or
      local.tee 0
      i32.store16 offset=4
      local.get 8
      i32.const 6
      i32.add
      local.get 8
      i32.load offset=16
      local.get 1
      i32.const 2
      i32.and
      select
      local.set 2
    end
    local.get 14
    i32.const 0
    i32.store offset=8
    local.get 2
    local.set 10
    i32.const 29
    local.get 8
    i32.load offset=12
    local.get 0
    i32.const 2
    i32.and
    select
    local.set 12
    local.get 14
    i32.const 12
    i32.add
    local.set 18
    local.get 16
    i32.load
    local.set 6
    i32.const 0
    local.set 0
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 14
      i32.const 8
      i32.add
      local.tee 19
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 12
          i32.const 0
          i32.lt_s
          br_if 0 (;@3;)
          local.get 3
          i32.const -1
          i32.lt_s
          br_if 0 (;@3;)
          local.get 6
          i32.eqz
          local.get 3
          i32.const 0
          i32.ne
          i32.and
          br_if 0 (;@3;)
          local.get 2
          i32.eqz
          local.get 12
          i32.const 0
          i32.ne
          i32.and
          br_if 0 (;@3;)
          br 1 (;@2;)
        end
        local.get 19
        i32.const 1
        i32.store
        br 1 (;@1;)
      end
      local.get 10
      local.get 12
      i32.const 1
      i32.shl
      i32.add
      local.set 9
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 6
              i32.load8_u
              local.tee 3
              i32.eqz
              br_if 1 (;@4;)
              local.get 12
              i32.eqz
              br_if 1 (;@4;)
              local.get 6
              local.set 2
              local.get 10
              local.set 1
              loop  ;; label = @6
                local.get 5
                local.get 0
                i32.const 1
                i32.add
                local.tee 7
                i32.store offset=12
                local.get 3
                i32.const 255
                i32.and
                local.set 4
                block (result i32)  ;; label = @7
                  local.get 3
                  i32.extend8_s
                  i32.const 0
                  i32.ge_s
                  if  ;; label = @8
                    local.get 1
                    local.get 4
                    i32.store16
                    local.get 1
                    i32.const 2
                    i32.add
                    br 1 (;@7;)
                  end
                  block  ;; label = @8
                    local.get 3
                    i32.const 240
                    i32.and
                    i32.const 224
                    i32.eq
                    if  ;; label = @9
                      local.get 4
                      i32.const 15
                      i32.and
                      i32.const 106686
                      i32.add
                      i32.load8_u
                      local.get 6
                      local.get 7
                      i32.add
                      i32.load8_u
                      local.tee 3
                      i32.const 5
                      i32.shr_u
                      i32.shr_u
                      i32.const 1
                      i32.and
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 2
                      i32.load8_u offset=2
                      i32.const -128
                      i32.xor
                      i32.const 255
                      i32.and
                      local.tee 2
                      i32.const 63
                      i32.gt_u
                      br_if 1 (;@8;)
                      local.get 1
                      local.get 3
                      i32.const 63
                      i32.and
                      i32.const 6
                      i32.shl
                      local.get 4
                      i32.const 12
                      i32.shl
                      i32.or
                      local.get 2
                      i32.or
                      i32.store16
                      local.get 5
                      local.get 0
                      i32.const 3
                      i32.add
                      i32.store offset=12
                      local.get 1
                      i32.const 2
                      i32.add
                      br 2 (;@7;)
                    end
                    local.get 3
                    i32.const 62
                    i32.add
                    i32.const 255
                    i32.and
                    i32.const 29
                    i32.gt_u
                    br_if 0 (;@8;)
                    local.get 6
                    local.get 7
                    i32.add
                    i32.load8_u
                    i32.const -128
                    i32.xor
                    i32.const 255
                    i32.and
                    local.tee 2
                    i32.const 63
                    i32.gt_u
                    br_if 0 (;@8;)
                    local.get 1
                    local.get 4
                    i32.const 6
                    i32.shl
                    i32.const 1984
                    i32.and
                    local.get 2
                    i32.or
                    i32.store16
                    local.get 5
                    local.get 0
                    i32.const 2
                    i32.add
                    i32.store offset=12
                    local.get 1
                    i32.const 2
                    i32.add
                    br 1 (;@7;)
                  end
                  local.get 6
                  local.get 5
                  i32.const 12
                  i32.add
                  i32.const -1
                  local.get 4
                  i32.const -1
                  call $fn_1490
                  local.tee 3
                  i32.const 0
                  i32.lt_s
                  if  ;; label = @8
                    local.get 11
                    i32.const 1
                    i32.add
                    local.set 11
                    i32.const 65533
                    local.set 3
                  end
                  local.get 3
                  i32.const 65535
                  i32.le_u
                  if  ;; label = @8
                    local.get 1
                    local.get 3
                    i32.store16
                    local.get 1
                    i32.const 2
                    i32.add
                    br 1 (;@7;)
                  end
                  local.get 1
                  local.get 3
                  i32.const 10
                  i32.shr_u
                  i32.const 10304
                  i32.sub
                  i32.store16
                  local.get 9
                  local.get 1
                  i32.const 2
                  i32.add
                  local.tee 2
                  i32.le_u
                  if  ;; label = @8
                    local.get 6
                    local.get 5
                    i32.load offset=12
                    local.tee 0
                    i32.add
                    i32.load8_u
                    local.set 3
                    i32.const 1
                    local.set 4
                    local.get 2
                    local.set 1
                    br 5 (;@3;)
                  end
                  local.get 1
                  local.get 3
                  i32.const 1023
                  i32.and
                  i32.const 56320
                  i32.or
                  i32.store16 offset=2
                  local.get 1
                  i32.const 4
                  i32.add
                end
                local.set 1
                i32.const 0
                local.set 4
                local.get 6
                local.get 5
                i32.load offset=12
                local.tee 0
                i32.add
                local.tee 2
                i32.load8_u
                local.tee 3
                i32.eqz
                br_if 3 (;@3;)
                local.get 1
                local.get 9
                i32.lt_u
                br_if 0 (;@6;)
              end
              br 2 (;@3;)
            end
            local.get 5
            i32.const 0
            i32.store offset=8
            local.get 10
            local.set 1
            local.get 12
            local.get 3
            i32.const 3
            i32.div_u
            local.tee 0
            local.get 0
            local.get 12
            i32.gt_s
            select
            local.tee 2
            i32.const 3
            i32.ge_s
            if  ;; label = @5
              loop  ;; label = @6
                local.get 5
                local.get 5
                i32.load offset=8
                local.tee 7
                i32.const 1
                i32.add
                local.tee 13
                i32.store offset=8
                block  ;; label = @7
                  block (result i32)  ;; label = @8
                    block  ;; label = @9
                      local.get 6
                      local.get 7
                      i32.add
                      i32.load8_s
                      local.tee 0
                      i32.const 0
                      i32.ge_s
                      if  ;; label = @10
                        local.get 1
                        local.get 0
                        i32.store16
                        br 1 (;@9;)
                      end
                      local.get 0
                      i32.const 255
                      i32.and
                      local.set 15
                      block  ;; label = @10
                        local.get 0
                        i32.const -16
                        i32.and
                        i32.const -32
                        i32.eq
                        if  ;; label = @11
                          local.get 7
                          i32.const 2
                          i32.add
                          local.tee 17
                          local.get 3
                          i32.ge_s
                          br_if 1 (;@10;)
                          local.get 15
                          i32.const 15
                          i32.and
                          i32.const 106686
                          i32.add
                          i32.load8_u
                          local.get 6
                          local.get 13
                          i32.add
                          i32.load8_u
                          local.tee 13
                          i32.const 5
                          i32.shr_u
                          i32.shr_u
                          i32.const 1
                          i32.and
                          i32.eqz
                          br_if 1 (;@10;)
                          local.get 6
                          local.get 17
                          i32.add
                          i32.load8_u
                          i32.const -128
                          i32.xor
                          i32.const 255
                          i32.and
                          local.tee 17
                          i32.const 63
                          i32.gt_u
                          br_if 1 (;@10;)
                          local.get 1
                          local.get 13
                          i32.const 63
                          i32.and
                          i32.const 6
                          i32.shl
                          local.get 15
                          i32.const 12
                          i32.shl
                          i32.or
                          local.get 17
                          i32.or
                          i32.store16
                          local.get 5
                          local.get 7
                          i32.const 3
                          i32.add
                          i32.store offset=8
                          br 2 (;@9;)
                        end
                        local.get 0
                        i32.const 32
                        i32.add
                        i32.const 255
                        i32.and
                        i32.const 226
                        i32.lt_u
                        br_if 0 (;@10;)
                        local.get 3
                        local.get 13
                        i32.eq
                        br_if 0 (;@10;)
                        local.get 6
                        local.get 13
                        i32.add
                        i32.load8_u
                        i32.const -128
                        i32.xor
                        i32.const 255
                        i32.and
                        local.tee 13
                        i32.const 63
                        i32.gt_u
                        br_if 0 (;@10;)
                        local.get 1
                        local.get 15
                        i32.const 6
                        i32.shl
                        i32.const 1984
                        i32.and
                        local.get 13
                        i32.or
                        i32.store16
                        local.get 5
                        local.get 7
                        i32.const 2
                        i32.add
                        i32.store offset=8
                        br 1 (;@9;)
                      end
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 0
                          i32.const -16
                          i32.lt_u
                          if  ;; label = @12
                            local.get 2
                            local.set 0
                            br 1 (;@11;)
                          end
                          local.get 2
                          i32.const 1
                          i32.sub
                          local.tee 0
                          i32.eqz
                          br_if 1 (;@10;)
                        end
                        local.get 6
                        local.get 5
                        i32.const 8
                        i32.add
                        local.get 3
                        local.get 15
                        i32.const -1
                        call $fn_1490
                        local.tee 2
                        i32.const 0
                        i32.lt_s
                        if  ;; label = @11
                          local.get 11
                          i32.const 1
                          i32.add
                          local.set 11
                          i32.const 65533
                          local.set 2
                        end
                        local.get 2
                        i32.const 65535
                        i32.le_u
                        if  ;; label = @11
                          local.get 1
                          local.get 2
                          i32.store16
                          local.get 1
                          i32.const 2
                          i32.add
                          br 3 (;@8;)
                        end
                        local.get 1
                        local.get 2
                        i32.const 1023
                        i32.and
                        i32.const 56320
                        i32.or
                        i32.store16 offset=2
                        local.get 1
                        local.get 2
                        i32.const 10
                        i32.shr_u
                        i32.const 10304
                        i32.sub
                        i32.store16
                        local.get 1
                        i32.const 4
                        i32.add
                        br 2 (;@8;)
                      end
                      local.get 5
                      local.get 7
                      i32.store offset=8
                      br 2 (;@7;)
                    end
                    local.get 2
                    local.set 0
                    local.get 1
                    i32.const 2
                    i32.add
                  end
                  local.set 1
                  local.get 0
                  i32.const 1
                  i32.sub
                  local.set 2
                  local.get 0
                  i32.const 1
                  i32.gt_s
                  br_if 1 (;@6;)
                end
                local.get 9
                local.get 1
                i32.sub
                i32.const 1
                i32.shr_s
                local.tee 0
                local.get 3
                local.get 5
                i32.load offset=8
                i32.sub
                i32.const 3
                i32.div_s
                local.tee 2
                local.get 0
                local.get 2
                i32.lt_s
                select
                local.tee 2
                i32.const 2
                i32.gt_s
                br_if 0 (;@6;)
              end
            end
            block  ;; label = @5
              local.get 5
              i32.load offset=8
              local.tee 0
              local.get 3
              i32.ge_s
              br_if 0 (;@5;)
              local.get 1
              local.get 9
              i32.ge_u
              br_if 0 (;@5;)
              loop  ;; label = @6
                local.get 5
                local.get 0
                i32.const 1
                i32.add
                local.tee 4
                i32.store offset=8
                block (result i32)  ;; label = @7
                  local.get 0
                  local.get 6
                  i32.add
                  i32.load8_u
                  local.tee 2
                  i32.extend8_s
                  local.tee 7
                  i32.const 0
                  i32.ge_s
                  if  ;; label = @8
                    local.get 1
                    local.get 7
                    i32.store16
                    local.get 1
                    i32.const 2
                    i32.add
                    br 1 (;@7;)
                  end
                  block  ;; label = @8
                    local.get 7
                    i32.const -16
                    i32.and
                    i32.const -32
                    i32.eq
                    if  ;; label = @9
                      local.get 0
                      i32.const 2
                      i32.add
                      local.tee 7
                      local.get 3
                      i32.ge_s
                      br_if 1 (;@8;)
                      local.get 2
                      i32.const 15
                      i32.and
                      i32.const 106686
                      i32.add
                      i32.load8_u
                      local.get 4
                      local.get 6
                      i32.add
                      i32.load8_u
                      local.tee 4
                      i32.const 5
                      i32.shr_u
                      i32.shr_u
                      i32.const 1
                      i32.and
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 6
                      local.get 7
                      i32.add
                      i32.load8_u
                      i32.const -128
                      i32.xor
                      i32.const 255
                      i32.and
                      local.tee 7
                      i32.const 63
                      i32.gt_u
                      br_if 1 (;@8;)
                      local.get 1
                      local.get 4
                      i32.const 63
                      i32.and
                      i32.const 6
                      i32.shl
                      local.get 2
                      i32.const 12
                      i32.shl
                      i32.or
                      local.get 7
                      i32.or
                      i32.store16
                      local.get 5
                      local.get 0
                      i32.const 3
                      i32.add
                      i32.store offset=8
                      local.get 1
                      i32.const 2
                      i32.add
                      br 2 (;@7;)
                    end
                    local.get 7
                    i32.const 32
                    i32.add
                    i32.const 255
                    i32.and
                    i32.const 226
                    i32.lt_u
                    br_if 0 (;@8;)
                    local.get 3
                    local.get 4
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 4
                    local.get 6
                    i32.add
                    i32.load8_u
                    i32.const -128
                    i32.xor
                    i32.const 255
                    i32.and
                    local.tee 4
                    i32.const 63
                    i32.gt_u
                    br_if 0 (;@8;)
                    local.get 1
                    local.get 2
                    i32.const 6
                    i32.shl
                    i32.const 1984
                    i32.and
                    local.get 4
                    i32.or
                    i32.store16
                    local.get 5
                    local.get 0
                    i32.const 2
                    i32.add
                    i32.store offset=8
                    local.get 1
                    i32.const 2
                    i32.add
                    br 1 (;@7;)
                  end
                  local.get 6
                  local.get 5
                  i32.const 8
                  i32.add
                  local.get 3
                  local.get 2
                  i32.const -1
                  call $fn_1490
                  local.tee 0
                  i32.const 0
                  i32.lt_s
                  if  ;; label = @8
                    local.get 11
                    i32.const 1
                    i32.add
                    local.set 11
                    i32.const 65533
                    local.set 0
                  end
                  local.get 0
                  i32.const 65535
                  i32.le_u
                  if  ;; label = @8
                    local.get 1
                    local.get 0
                    i32.store16
                    local.get 1
                    i32.const 2
                    i32.add
                    br 1 (;@7;)
                  end
                  local.get 1
                  local.get 0
                  i32.const 10
                  i32.shr_u
                  i32.const 10304
                  i32.sub
                  i32.store16
                  local.get 9
                  local.get 1
                  i32.const 2
                  i32.add
                  local.tee 2
                  i32.le_u
                  if  ;; label = @8
                    i32.const 1
                    local.set 4
                    local.get 5
                    i32.load offset=8
                    local.set 0
                    local.get 2
                    local.set 1
                    br 3 (;@5;)
                  end
                  local.get 1
                  local.get 0
                  i32.const 1023
                  i32.and
                  i32.const 56320
                  i32.or
                  i32.store16 offset=2
                  local.get 1
                  i32.const 4
                  i32.add
                end
                local.set 1
                i32.const 0
                local.set 4
                local.get 5
                i32.load offset=8
                local.tee 0
                local.get 3
                i32.ge_s
                br_if 1 (;@5;)
                local.get 1
                local.get 9
                i32.lt_u
                br_if 0 (;@6;)
              end
            end
            local.get 0
            local.get 3
            i32.ge_s
            br_if 2 (;@2;)
            loop  ;; label = @5
              local.get 5
              local.get 0
              i32.const 1
              i32.add
              local.tee 2
              i32.store offset=8
              block  ;; label = @6
                local.get 0
                local.get 6
                i32.add
                i32.load8_u
                local.tee 9
                i32.extend8_s
                local.tee 7
                i32.const 0
                i32.ge_s
                if  ;; label = @7
                  local.get 4
                  i32.const 1
                  i32.add
                  local.set 4
                  local.get 2
                  local.set 0
                  br 1 (;@6;)
                end
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 7
                    i32.const -16
                    i32.and
                    i32.const -32
                    i32.eq
                    if  ;; label = @9
                      local.get 0
                      i32.const 2
                      i32.add
                      local.tee 7
                      local.get 3
                      i32.ge_s
                      br_if 1 (;@8;)
                      local.get 9
                      i32.const 15
                      i32.and
                      i32.const 106686
                      i32.add
                      i32.load8_u
                      local.get 2
                      local.get 6
                      i32.add
                      i32.load8_u
                      i32.const 5
                      i32.shr_u
                      i32.shr_u
                      i32.const 1
                      i32.and
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 6
                      local.get 7
                      i32.add
                      i32.load8_s
                      i32.const -65
                      i32.gt_s
                      br_if 1 (;@8;)
                      local.get 0
                      i32.const 3
                      i32.add
                      local.set 0
                      br 2 (;@7;)
                    end
                    local.get 7
                    i32.const 32
                    i32.add
                    i32.const 255
                    i32.and
                    i32.const 226
                    i32.lt_u
                    br_if 0 (;@8;)
                    local.get 2
                    local.get 3
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 2
                    local.get 6
                    i32.add
                    i32.load8_s
                    i32.const -65
                    i32.gt_s
                    br_if 0 (;@8;)
                    local.get 0
                    i32.const 2
                    i32.add
                    local.set 0
                    br 1 (;@7;)
                  end
                  i32.const 1
                  i32.const 2
                  local.get 6
                  local.get 5
                  i32.const 8
                  i32.add
                  local.get 3
                  local.get 9
                  i32.const -1
                  call $fn_1490
                  local.tee 0
                  i32.const 0
                  i32.lt_s
                  if (result i32)  ;; label = @8
                    local.get 11
                    i32.const 1
                    i32.add
                    local.set 11
                    i32.const 65533
                  else
                    local.get 0
                  end
                  i32.const 65536
                  i32.lt_u
                  select
                  local.get 4
                  i32.add
                  local.set 4
                  local.get 5
                  i32.load offset=8
                  local.set 0
                  br 1 (;@6;)
                end
                local.get 5
                local.get 0
                i32.store offset=8
                local.get 4
                i32.const 1
                i32.add
                local.set 4
              end
              local.get 0
              local.get 3
              i32.lt_s
              br_if 0 (;@5;)
            end
            br 2 (;@2;)
          end
          local.get 10
          local.set 1
        end
        local.get 3
        i32.const 255
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 6
        i32.const 2
        i32.add
        local.set 7
        loop  ;; label = @3
          local.get 5
          local.get 0
          i32.const 1
          i32.add
          local.tee 2
          i32.store offset=12
          block  ;; label = @4
            local.get 3
            i32.extend8_s
            i32.const 0
            i32.ge_s
            if  ;; label = @5
              local.get 4
              i32.const 1
              i32.add
              local.set 4
              local.get 2
              local.set 0
              br 1 (;@4;)
            end
            local.get 3
            i32.const 255
            i32.and
            local.set 9
            block  ;; label = @5
              block  ;; label = @6
                local.get 3
                i32.const 240
                i32.and
                i32.const 224
                i32.eq
                if  ;; label = @7
                  local.get 9
                  i32.const 15
                  i32.and
                  i32.const 106686
                  i32.add
                  i32.load8_u
                  local.get 2
                  local.get 6
                  i32.add
                  i32.load8_u
                  i32.const 5
                  i32.shr_u
                  i32.shr_u
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 0
                  local.get 7
                  i32.add
                  i32.load8_s
                  i32.const -65
                  i32.gt_s
                  br_if 1 (;@6;)
                  local.get 0
                  i32.const 3
                  i32.add
                  local.set 0
                  br 2 (;@5;)
                end
                local.get 3
                i32.const 62
                i32.add
                i32.const 255
                i32.and
                i32.const 29
                i32.gt_u
                br_if 0 (;@6;)
                local.get 2
                local.get 6
                i32.add
                i32.load8_s
                i32.const -65
                i32.gt_s
                br_if 0 (;@6;)
                local.get 0
                i32.const 2
                i32.add
                local.set 0
                br 1 (;@5;)
              end
              i32.const 1
              i32.const 2
              local.get 6
              local.get 5
              i32.const 12
              i32.add
              i32.const -1
              local.get 9
              i32.const -1
              call $fn_1490
              local.tee 0
              i32.const 0
              i32.lt_s
              if (result i32)  ;; label = @6
                local.get 11
                i32.const 1
                i32.add
                local.set 11
                i32.const 65533
              else
                local.get 0
              end
              i32.const 65536
              i32.lt_u
              select
              local.get 4
              i32.add
              local.set 4
              local.get 5
              i32.load offset=12
              local.set 0
              br 1 (;@4;)
            end
            local.get 5
            local.get 0
            i32.store offset=12
            local.get 4
            i32.const 1
            i32.add
            local.set 4
          end
          local.get 0
          local.get 6
          i32.add
          i32.load8_u
          local.tee 3
          br_if 0 (;@3;)
        end
      end
      local.get 1
      local.get 10
      i32.sub
      i32.const 1
      i32.shr_s
      local.get 4
      i32.add
      local.set 0
      local.get 18
      if  ;; label = @2
        local.get 18
        local.get 0
        i32.store
      end
      local.get 10
      local.get 12
      local.get 0
      local.get 19
      call $fn_781
      drop
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 8
    i32.load16_u offset=4
    local.set 0
    block  ;; label = @1
      local.get 14
      i32.load offset=12
      local.tee 1
      i32.const -1
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      i32.const 16
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      i32.const 29
      local.get 8
      i32.load offset=12
      local.get 0
      i32.const 2
      i32.and
      local.tee 10
      select
      local.set 2
      local.get 8
      block (result i32)  ;; label = @2
        block (result i32)  ;; label = @3
          local.get 1
          i32.const -1
          i32.eq
          if  ;; label = @4
            local.get 8
            i32.const 6
            i32.add
            local.get 8
            i32.load offset=16
            local.get 10
            select
            local.tee 10
            local.set 1
            block  ;; label = @5
              local.get 2
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              local.get 10
              local.get 2
              i32.const 1
              i32.shl
              i32.add
              local.set 2
              loop  ;; label = @6
                local.get 1
                i32.load16_u
                i32.eqz
                br_if 1 (;@5;)
                local.get 1
                i32.const 2
                i32.add
                local.tee 1
                local.get 2
                i32.lt_u
                br_if 0 (;@6;)
              end
            end
            local.get 1
            local.get 10
            i32.sub
            i32.const 1
            i32.shr_s
            br 1 (;@3;)
          end
          local.get 1
          local.get 2
          local.get 1
          local.get 2
          i32.lt_s
          select
        end
        local.tee 1
        i32.const 1023
        i32.le_s
        if  ;; label = @3
          local.get 0
          i32.const 31
          i32.and
          local.get 1
          i32.const 5
          i32.shl
          i32.or
          br 1 (;@2;)
        end
        local.get 8
        local.get 1
        i32.store offset=8
        local.get 0
        i32.const -32
        i32.or
      end
      i32.const 65519
      i32.and
      local.tee 0
      i32.store16 offset=4
    end
    local.get 14
    i32.load offset=8
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.const 4
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 8
        i32.load offset=16
        i32.const 4
        i32.sub
        i32.const 1
        i32.atomic.rmw.sub
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 8
        i32.load offset=16
        i32.const 4
        i32.sub
        call $fn_214
      end
      local.get 8
      i32.const 1
      i32.store16 offset=4
      local.get 8
      i64.const 0
      i64.store offset=12 align=4
    end
    local.get 14
    i32.const 16
    i32.add
    global.set 0
    local.get 16
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2454
  ;; Public source: icu::UnicodeString::copyFrom(icu::UnicodeString const&, signed char) | third_party/externals/icu/source/common/unistr.cpp | match: close
  (func $fn_2454 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.get 1
          i32.eq
          br_if 0 (;@3;)
          local.get 0
          i32.load16_u offset=4
          i32.const 4
          i32.and
          local.set 3
          local.get 1
          i32.load8_u offset=4
          i32.const 1
          i32.and
          if  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=16
              i32.const 4
              i32.sub
              i32.const 1
              i32.atomic.rmw.sub
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=16
              i32.const 4
              i32.sub
              call $fn_214
            end
            local.get 0
            i32.const 1
            i32.store16 offset=4
            local.get 0
            i64.const 0
            i64.store offset=12 align=4
            br 3 (;@1;)
          end
          block  ;; label = @4
            local.get 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=16
            i32.const 4
            i32.sub
            i32.const 1
            i32.atomic.rmw.sub
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=16
            i32.const 4
            i32.sub
            call $fn_214
          end
          local.get 1
          i32.load16_u offset=4
          local.tee 3
          i32.const 31
          i32.le_u
          if  ;; label = @4
            local.get 0
            i32.const 2
            i32.store16 offset=4
            br 3 (;@1;)
          end
          local.get 0
          local.get 3
          i32.store16 offset=4
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 1
                    i32.load16_u offset=4
                    local.tee 4
                    i32.const 31
                    i32.and
                    br_table 3 (;@5;) 4 (;@4;) 0 (;@8;) 4 (;@4;) 1 (;@7;) 4 (;@4;) 4 (;@4;) 4 (;@4;) 2 (;@6;) 4 (;@4;)
                  end
                  local.get 3
                  i32.extend16_s
                  i32.const 5
                  i32.shr_s
                  i32.const 1
                  i32.shl
                  local.tee 2
                  i32.eqz
                  br_if 4 (;@3;)
                  local.get 0
                  i32.const 6
                  i32.add
                  local.get 1
                  i32.const 6
                  i32.add
                  local.get 2
                  memory.copy
                  br 6 (;@1;)
                end
                local.get 1
                i32.load offset=16
                i32.const 4
                i32.sub
                i32.const 1
                i32.atomic.rmw.add
                drop
                local.get 0
                local.get 1
                i32.load offset=16
                i32.store offset=16
                local.get 0
                local.get 1
                i32.load offset=12
                i32.store offset=12
                local.get 0
                i32.load16_s offset=4
                i32.const 0
                i32.ge_s
                br_if 3 (;@3;)
                br 4 (;@2;)
              end
              local.get 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              local.get 1
              i32.load offset=16
              i32.store offset=16
              local.get 0
              local.get 1
              i32.load offset=12
              i32.store offset=12
              local.get 3
              i32.extend16_s
              i32.const 0
              i32.ge_s
              br_if 2 (;@3;)
              br 3 (;@2;)
            end
            local.get 0
            block (result i32)  ;; label = @5
              local.get 1
              i32.load offset=8
              local.get 4
              i32.extend16_s
              local.tee 2
              i32.const 5
              i32.shr_s
              local.get 2
              i32.const 0
              i32.lt_s
              select
              local.tee 2
              i32.const 29
              i32.le_s
              if  ;; label = @6
                local.get 0
                i32.load offset=16
                local.set 3
                i32.const 2
                br 1 (;@5;)
              end
              local.get 2
              i32.const 2147483637
              i32.gt_u
              br_if 1 (;@4;)
              local.get 2
              i32.const 1
              i32.shl
              i32.const 21
              i32.add
              i32.const -16
              i32.and
              local.tee 4
              call $fn_228
              local.tee 3
              i32.eqz
              br_if 1 (;@4;)
              local.get 3
              i32.const 1
              i32.store
              local.get 0
              local.get 3
              i32.const 4
              i32.add
              local.tee 3
              i32.store offset=16
              local.get 0
              local.get 4
              i32.const 4
              i32.sub
              i32.const 1
              i32.shr_u
              i32.store offset=12
              i32.const 4
            end
            local.tee 4
            i32.store16 offset=4
            local.get 0
            i32.const 6
            i32.add
            local.get 3
            local.get 4
            i32.const 2
            i32.and
            select
            local.set 3
            local.get 1
            i32.const 6
            i32.add
            local.get 1
            i32.load offset=16
            local.get 1
            i32.load16_u offset=4
            i32.const 2
            i32.and
            select
            local.set 1
            block  ;; label = @5
              local.get 2
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              local.get 2
              i32.const 1
              i32.shl
              local.tee 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              local.get 1
              local.get 4
              memory.copy
            end
            local.get 0
            i32.load16_u offset=4
            local.set 1
            local.get 2
            i32.const 1023
            i32.le_s
            if  ;; label = @5
              local.get 0
              local.get 1
              i32.const 31
              i32.and
              local.get 2
              i32.const 5
              i32.shl
              i32.or
              i32.store16 offset=4
              br 4 (;@1;)
            end
            local.get 0
            local.get 2
            i32.store offset=8
            local.get 0
            local.get 1
            i32.const 65504
            i32.or
            i32.store16 offset=4
            br 3 (;@1;)
          end
          local.get 0
          i32.const 1
          i32.store16 offset=4
          local.get 0
          i64.const 0
          i64.store offset=12 align=4
        end
        local.get 0
        return
      end
      local.get 0
      local.get 1
      i32.load offset=8
      i32.store offset=8
    end
    local.get 0)
  ;; Function 2455
  ;; Public source: ustr_hashUCharsN | third_party/externals/icu/source/common/ustring.cpp | match: exact
  (func $fn_2455 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 1
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.const 1
      i32.shl
      i32.add
      local.set 3
      local.get 1
      i32.const 32
      i32.sub
      i32.const 32
      i32.div_s
      i32.const 1
      i32.shl
      local.set 1
      loop  ;; label = @2
        local.get 0
        i32.load16_u
        local.get 2
        i32.const 37
        i32.mul
        i32.add
        local.set 2
        local.get 0
        local.get 1
        i32.add
        i32.const 2
        i32.add
        local.tee 0
        local.get 3
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 2)
  ;; Function 2456
  (func $fn_2456 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.eqz
    if  ;; label = @1
      local.get 0
      return
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load16_u
          local.tee 5
          i32.eqz
          if  ;; label = @4
            local.get 0
            return
          end
          local.get 0
          i32.load16_u
          local.set 2
          local.get 1
          i32.const 2
          i32.add
          local.tee 9
          i32.load16_u
          local.set 8
          block  ;; label = @4
            block  ;; label = @5
              local.get 5
              i32.const 63488
              i32.and
              i32.const 55296
              i32.eq
              br_if 0 (;@5;)
              local.get 8
              br_if 0 (;@5;)
              local.get 2
              local.get 5
              i32.ne
              br_if 1 (;@4;)
              local.get 0
              return
            end
            local.get 2
            i32.eqz
            br_if 1 (;@3;)
            local.get 5
            i32.const 64512
            i32.and
            local.set 1
            local.get 8
            i32.eqz
            if  ;; label = @5
              local.get 1
              i32.const 56320
              i32.eq
              br_if 3 (;@2;)
              local.get 1
              i32.const 55296
              i32.ne
              local.set 1
              local.get 0
              local.set 4
              loop  ;; label = @6
                local.get 4
                i32.const 2
                i32.add
                local.set 0
                block  ;; label = @7
                  local.get 2
                  local.get 5
                  i32.ne
                  if  ;; label = @8
                    local.get 0
                    i32.load16_u
                    local.set 2
                    br 1 (;@7;)
                  end
                  local.get 1
                  br_if 6 (;@1;)
                  local.get 0
                  i32.load16_u
                  local.tee 2
                  i32.const 64512
                  i32.and
                  i32.const 56320
                  i32.ne
                  br_if 6 (;@1;)
                end
                local.get 0
                local.set 4
                local.get 2
                br_if 0 (;@6;)
              end
              br 2 (;@3;)
            end
            local.get 1
            i32.const 56320
            i32.eq
            if  ;; label = @5
              local.get 0
              local.set 7
              loop  ;; label = @6
                local.get 8
                local.set 3
                local.get 9
                local.set 6
                local.get 7
                local.tee 4
                i32.const 2
                i32.add
                local.tee 7
                local.set 1
                block  ;; label = @7
                  local.get 2
                  local.get 5
                  i32.ne
                  br_if 0 (;@7;)
                  loop  ;; label = @8
                    local.get 3
                    local.set 2
                    local.get 1
                    i32.load16_u
                    local.tee 3
                    i32.eqz
                    br_if 5 (;@3;)
                    local.get 3
                    local.get 2
                    i32.const 65535
                    i32.and
                    i32.ne
                    br_if 1 (;@7;)
                    local.get 1
                    i32.const 2
                    i32.add
                    local.set 1
                    local.get 6
                    i32.load16_u offset=2
                    local.set 3
                    local.get 6
                    i32.const 2
                    i32.add
                    local.set 6
                    local.get 3
                    br_if 0 (;@8;)
                  end
                  local.get 0
                  local.get 4
                  i32.ne
                  if  ;; label = @8
                    local.get 4
                    i32.const 2
                    i32.sub
                    i32.load16_u
                    i32.const 64512
                    i32.and
                    i32.const 55296
                    i32.eq
                    br_if 1 (;@7;)
                  end
                  local.get 2
                  i32.const 64512
                  i32.and
                  i32.const 55296
                  i32.ne
                  br_if 6 (;@1;)
                  local.get 1
                  i32.load16_u
                  i32.const 64512
                  i32.and
                  i32.const 56320
                  i32.ne
                  br_if 6 (;@1;)
                end
                local.get 7
                i32.load16_u
                local.tee 2
                br_if 0 (;@6;)
              end
              br 2 (;@3;)
            end
            loop  ;; label = @5
              local.get 8
              local.set 3
              local.get 9
              local.set 6
              local.get 0
              local.tee 4
              i32.const 2
              i32.add
              local.tee 0
              local.set 1
              block  ;; label = @6
                local.get 2
                local.get 5
                i32.ne
                br_if 0 (;@6;)
                loop  ;; label = @7
                  local.get 3
                  local.set 7
                  local.get 1
                  i32.load16_u
                  local.tee 3
                  i32.eqz
                  br_if 4 (;@3;)
                  local.get 3
                  local.get 7
                  i32.const 65535
                  i32.and
                  i32.ne
                  br_if 1 (;@6;)
                  local.get 1
                  i32.const 2
                  i32.add
                  local.set 1
                  local.get 6
                  i32.load16_u offset=2
                  local.set 3
                  local.get 6
                  i32.const 2
                  i32.add
                  local.set 6
                  local.get 3
                  br_if 0 (;@7;)
                end
                local.get 7
                i32.const 64512
                i32.and
                i32.const 55296
                i32.ne
                br_if 5 (;@1;)
                local.get 1
                i32.load16_u
                i32.const 64512
                i32.and
                i32.const 56320
                i32.ne
                br_if 5 (;@1;)
              end
              local.get 0
              i32.load16_u
              local.tee 2
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          loop  ;; label = @4
            local.get 2
            i32.eqz
            br_if 1 (;@3;)
            local.get 0
            i32.load16_u offset=2
            local.set 2
            local.get 0
            i32.const 2
            i32.add
            local.tee 4
            local.set 0
            local.get 2
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        i32.const 0
        return
      end
      local.get 2
      local.get 5
      i32.eq
      if  ;; label = @2
        local.get 0
        return
      end
      local.get 0
      i32.load16_u offset=2
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 2
      i32.add
      local.set 0
      loop  ;; label = @2
        block  ;; label = @3
          local.get 2
          local.get 5
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.const 2
          i32.sub
          i32.load16_u
          i32.const 64512
          i32.and
          i32.const 55296
          i32.eq
          br_if 0 (;@3;)
          local.get 0
          return
        end
        local.get 0
        i32.const 2
        i32.add
        local.tee 0
        i32.load16_u
        local.tee 2
        br_if 0 (;@2;)
      end
    end
    local.get 4)
  ;; Function 2457
  ;; Public source: uprv_isInvariantUString | third_party/externals/icu/source/common/uinvchar.cpp | match: close
  (func $fn_2457 (type 3) (param i32 i32) (result i32)
    (local i32)
    loop  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 0
          i32.load16_u
          local.tee 2
          br_if 1 (;@2;)
          i32.const 1
          return
        end
        local.get 1
        i32.eqz
        if  ;; label = @3
          i32.const 1
          return
        end
        local.get 1
        i32.const 1
        i32.sub
        local.set 1
        local.get 0
        i32.load16_u
        local.set 2
      end
      local.get 2
      i32.const 127
      i32.le_u
      if  ;; label = @2
        local.get 0
        i32.const 2
        i32.add
        local.set 0
        local.get 2
        i32.const 3
        i32.shr_u
        i32.const 8188
        i32.and
        i32.const 364048
        i32.add
        i32.load
        local.get 2
        i32.shr_u
        i32.const 1
        i32.and
        br_if 1 (;@1;)
      end
    end
    i32.const 0)
  ;; Function 2458
  ;; Public source: hb_language_from_string | third_party/externals/harfbuzz/src/hb-common.cc | match: exact
  (func $fn_2458 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u
      i32.eqz
      br_if 0 (;@1;)
      block (result i32)  ;; label = @2
        local.get 1
        i32.const 0
        i32.ge_s
        if  ;; label = @3
          i32.const 63
          local.get 1
          local.get 1
          i32.const 63
          i32.ge_u
          select
          local.tee 1
          if  ;; label = @4
            local.get 2
            local.get 0
            local.get 1
            memory.copy
          end
          local.get 1
          local.get 2
          i32.add
          i32.const 0
          i32.store8
          local.get 2
          call $fn_3271
          br 1 (;@2;)
        end
        local.get 0
        call $fn_3271
      end
      local.tee 0
      i32.eqz
      if  ;; label = @2
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=4
      local.set 3
    end
    local.get 2
    i32.const -64
    i32.sub
    global.set 0
    local.get 3)
  ;; Function 2459
  ;; Public source: skia::textlayout::ParagraphStyle::ParagraphStyle(skia::textlayout::ParagraphStyle const&) | modules/skparagraph/src/ParagraphBuilderImpl.cpp (shared by several files) | match: likely
  ;; Direct call path from pencil_paragraph_builder_make
  ;; Direct callers in the API: pencil_paragraph_builder_make
  (func $via_paragraph_builder_make_2459 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.const 0
    i32.store offset=8
    local.get 0
    i64.const 0
    i64.store align=4
    block  ;; label = @1
      local.get 1
      i32.load offset=4
      local.tee 5
      local.get 1
      i32.load
      local.tee 4
      i32.ne
      if  ;; label = @2
        local.get 5
        local.get 4
        i32.sub
        local.tee 3
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 0
        local.get 3
        call $allocate_or_abort_207
        local.tee 2
        i32.store offset=4
        local.get 0
        local.get 2
        i32.store
        local.get 0
        local.get 2
        local.get 3
        i32.add
        i32.store offset=8
        loop  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.load
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.const 1853300
            i32.eq
            br_if 0 (;@4;)
            local.get 3
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 2
          local.get 3
          i32.store
          local.get 2
          i32.const 4
          i32.add
          local.set 2
          local.get 4
          i32.const 4
          i32.add
          local.tee 4
          local.get 5
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 0
        local.get 2
        i32.store offset=4
      end
      local.get 0
      local.get 1
      v128.load offset=12 align=4
      v128.store offset=12 align=4
      local.get 0
      local.get 1
      i32.load offset=28
      i32.store offset=28
      local.get 0
      i32.const 32
      i32.add
      local.get 1
      i32.const 32
      i32.add
      call $fn_476
      drop
      local.get 0
      local.get 1
      i32.load offset=316
      i32.store offset=316
      local.get 0
      local.get 1
      i64.load offset=308 align=4
      i64.store offset=308 align=4
      local.get 0
      i32.const 320
      i32.add
      local.set 2
      block  ;; label = @2
        local.get 1
        i32.load8_s offset=331
        i32.const 0
        i32.ge_s
        if  ;; label = @3
          local.get 2
          local.get 1
          i64.load offset=320 align=4
          i64.store align=4
          local.get 2
          local.get 1
          i32.load offset=328
          i32.store offset=8
          br 1 (;@2;)
        end
        local.get 2
        local.get 1
        i32.load offset=320
        local.get 1
        i32.load offset=324
        call $via_paragraph_builder_make_3272
      end
      local.get 0
      i32.const 332
      i32.add
      block  ;; label = @2
        local.get 1
        i32.load offset=332
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.const 1853300
        i32.eq
        br_if 0 (;@2;)
        local.get 3
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 3
      i32.store
      local.get 0
      local.get 1
      i64.load offset=342 align=2
      i64.store offset=342 align=2
      local.get 0
      local.get 1
      i64.load offset=336 align=4
      i64.store offset=336 align=4
      local.get 0
      i32.const 352
      i32.add
      block  ;; label = @2
        local.get 1
        i32.load offset=352
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 1853300
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 1
      i32.store
      local.get 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 2460
  (func $fn_2460 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load8_u offset=97
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load
              local.tee 4
              i32.const 3
              i32.and
              i32.eqz
              local.get 0
              i32.load offset=4
              local.tee 5
              local.get 4
              i32.sub
              i32.const 3
              i32.gt_u
              i32.and
              local.tee 2
              br_if 0 (;@5;)
              local.get 3
              i32.const 1
              i32.and
              br_if 0 (;@5;)
              local.get 0
              i32.const 1
              i32.store8 offset=97
              local.get 0
              local.get 5
              i32.store
              i32.const 1
              local.set 3
              br 1 (;@4;)
            end
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.const 1
            i32.and
            i32.eqz
            br_if 1 (;@3;)
          end
          i32.const 0
          local.set 2
          local.get 1
          i32.const 0
          i32.ge_s
          br_if 2 (;@1;)
          local.get 3
          i32.const 1
          i32.and
          i32.eqz
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 4
        i32.load
        local.set 2
        local.get 0
        local.get 4
        i32.const 4
        i32.add
        i32.store
        local.get 2
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        local.get 1
        local.get 2
        i32.ge_s
        br_if 1 (;@1;)
      end
      local.get 0
      i32.const 1
      i32.store8 offset=97
      local.get 0
      local.get 5
      i32.store
      i32.const 0
      local.set 2
    end
    local.get 2)
  ;; Function 2461
  ;; Public source: SkReadBuffer::skipByteArray(unsigned long*) | src/core/SkReadBuffer.cpp | match: exact
  (func $fn_2461 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.load8_u offset=97
    local.set 5
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load
          local.tee 2
          i32.const 3
          i32.and
          i32.eqz
          local.get 0
          i32.load offset=4
          local.tee 4
          local.get 2
          i32.sub
          i32.const 3
          i32.gt_u
          i32.and
          local.tee 3
          br_if 0 (;@3;)
          local.get 5
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          br 1 (;@2;)
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            i32.const 1
            i32.and
            br_if 0 (;@4;)
            local.get 2
            i32.load
            local.set 3
            local.get 0
            local.get 2
            i32.const 4
            i32.add
            local.tee 2
            i32.store
            i32.const 0
            local.set 5
            local.get 3
            i32.const 3
            i32.add
            i32.const -4
            i32.and
            local.tee 6
            local.get 3
            i32.ge_u
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          i32.const 0
          local.set 3
        end
        block  ;; label = @3
          local.get 2
          i32.const 3
          i32.and
          i32.eqz
          local.get 6
          local.get 4
          local.get 2
          i32.sub
          i32.le_u
          i32.and
          br_if 0 (;@3;)
          local.get 5
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          br 1 (;@2;)
        end
        i32.const 0
        local.set 4
        i32.const 0
        local.get 5
        i32.const 1
        i32.and
        br_if 1 (;@1;)
        drop
        local.get 0
        local.get 2
        local.get 6
        i32.add
        i32.store
        local.get 3
        local.set 4
        local.get 2
        br 1 (;@1;)
      end
      local.get 0
      i32.const 1
      i32.store8 offset=97
      local.get 0
      local.get 4
      i32.store
      i32.const 0
      local.set 4
      i32.const 0
    end
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 4
      i32.store
    end)
  ;; Function 2462
  (func $fn_2462 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=97
      if  ;; label = @2
        i32.const 1
        local.set 2
        br 1 (;@1;)
      end
      local.get 0
      i32.load
      local.tee 2
      local.set 3
      local.get 0
      i32.load offset=4
      local.get 2
      i32.sub
      global.get 0
      i32.const -64
      i32.add
      local.tee 2
      global.set 0
      i32.const 48
      i32.ge_u
      if  ;; label = @2
        local.get 2
        i32.const 0
        i32.store offset=56
        local.get 2
        i32.const 24
        i32.add
        local.tee 4
        local.get 3
        v128.load offset=16 align=1
        v128.store align=8
        local.get 2
        local.get 3
        v128.load offset=32 align=1
        v128.store offset=40 align=8
        local.get 2
        local.get 3
        v128.load align=1
        v128.store offset=8 align=8
        local.get 1
        local.get 2
        i32.const 8
        i32.add
        local.get 4
        call $fn_982
        i32.const 48
        local.set 4
      end
      local.get 2
      i32.const -64
      i32.sub
      global.set 0
      local.get 4
      local.set 3
      i32.const 0
      local.set 2
      local.get 0
      i32.load8_u offset=97
      local.set 5
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            local.get 3
            i32.const 3
            i32.add
            i32.const -4
            i32.and
            local.tee 4
            i32.eq
            local.get 3
            i32.const 0
            i32.ne
            i32.and
            local.tee 6
            br_if 0 (;@4;)
            local.get 5
            i32.const 1
            i32.and
            br_if 0 (;@4;)
            local.get 0
            i32.const 1
            i32.store8 offset=97
            local.get 0
            local.get 0
            i32.load offset=4
            i32.store
            br 1 (;@3;)
          end
          local.get 6
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.const 1
          i32.and
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 1
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=4
        local.get 1
        i32.const 0
        i32.store offset=48
        local.get 1
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=32 align=4
        local.get 1
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=16 align=4
        local.get 0
        i32.load8_u offset=97
        local.set 2
      end
      local.get 3
      local.get 4
      i32.le_u
      br_if 0 (;@1;)
      local.get 2
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.store8 offset=97
      local.get 0
      local.get 0
      i32.load offset=4
      i32.store
      return
    end
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 1
      i32.const 3
      i32.and
      i32.eqz
      local.get 4
      local.get 0
      i32.load offset=4
      local.tee 3
      local.get 1
      i32.sub
      i32.le_u
      i32.and
      br_if 0 (;@1;)
      local.get 2
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.store8 offset=97
      local.get 0
      local.get 3
      i32.store
      return
    end
    local.get 2
    i32.const 1
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 1
      local.get 4
      i32.add
      i32.store
    end)
  ;; Function 2463
  ;; Public source: SkReadBuffer::readPoint3(SkPoint3*) | src/core/SkReadBuffer.cpp | match: exact
  (func $fn_2463 (type 2) (param i32 i32)
    (local i32 i32 i32)
    local.get 0
    i32.load8_u offset=97
    local.set 3
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 2
      i32.const 3
      i32.and
      i32.eqz
      local.get 0
      i32.load offset=4
      local.tee 4
      local.get 2
      i32.sub
      i32.const 11
      i32.gt_u
      i32.and
      br_if 0 (;@1;)
      local.get 3
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.store8 offset=97
      local.get 0
      local.get 4
      i32.store
      return
    end
    block  ;; label = @1
      local.get 3
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      i32.const 12
      i32.add
      i32.store
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i64.load align=1
      i64.store align=1
      local.get 1
      local.get 2
      i32.load offset=8 align=1
      i32.store offset=8 align=1
    end)
  ;; Function 2464
  ;; Public source: SkYUVAPixmaps::operator=(SkYUVAPixmaps const&) | src/core/SkYUVPlanesCache.cpp (shared by several files) | match: likely
  (func $fn_2464 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 0
    local.get 1
    i64.load align=4
    i64.store align=4
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    i32.const 8
    i32.add
    call $fn_360
    local.get 0
    local.get 1
    i64.load offset=20 align=4
    i64.store offset=20 align=4
    local.get 0
    local.get 1
    i64.load offset=28 align=4
    i64.store offset=28 align=4
    local.get 0
    i32.const 36
    i32.add
    local.get 1
    i32.const 36
    i32.add
    call $fn_360
    local.get 0
    local.get 1
    i64.load offset=48 align=4
    i64.store offset=48 align=4
    local.get 0
    local.get 1
    i64.load offset=56 align=4
    i64.store offset=56 align=4
    local.get 0
    i32.const -64
    i32.sub
    local.get 1
    i32.const -64
    i32.sub
    call $fn_360
    local.get 0
    local.get 1
    i64.load offset=76 align=4
    i64.store offset=76 align=4
    local.get 0
    local.get 1
    i64.load offset=84 align=4
    i64.store offset=84 align=4
    local.get 0
    i32.const 92
    i32.add
    local.get 1
    i32.const 92
    i32.add
    call $fn_360
    local.get 0
    local.get 1
    i64.load offset=104 align=4
    i64.store offset=104 align=4
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=112
      local.tee 3
      if  ;; label = @2
        local.get 3
        i32.const 1
        i32.atomic.rmw.add
        drop
      end
      local.get 0
      i32.load offset=112
      local.set 2
      local.get 0
      local.get 3
      i32.store offset=112
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=4
      local.tee 3
      if  ;; label = @2
        local.get 2
        i32.load offset=12
        local.get 2
        i32.load offset=8
        local.get 3
        call_indirect (type 2)
      end
      local.get 2
      call $free
    end
    local.get 0
    local.get 1
    v128.load offset=116 align=4
    v128.store offset=116 align=4
    local.get 0
    local.get 1
    i32.load offset=148
    i32.store offset=148
    local.get 0
    local.get 1
    v128.load offset=132 align=4
    v128.store offset=132 align=4)
  ;; Function 2465
  (func $fn_2465 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 4
    global.set 0
    local.get 1
    i32.load
    local.set 5
    local.get 1
    i32.const 0
    i32.store
    local.get 0
    local.get 5
    i32.store
    local.get 0
    i32.const 4
    i32.add
    local.tee 5
    i32.const 0
    i32.store offset=8
    local.get 5
    i64.const 0
    i64.store align=4
    local.get 0
    i32.const 0
    i32.store offset=24
    local.get 0
    i64.const 0
    i64.store offset=16 align=4
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      local.get 1
      i32.load offset=4
      local.tee 1
      i32.const 4
      i32.add
      call $fn_360
      local.get 0
      local.get 1
      i64.load offset=16 align=4
      local.tee 7
      i64.store offset=16 align=4
      local.get 0
      i32.load
      local.set 1
      block  ;; label = @2
        local.get 7
        i32.wrap_i64
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 7
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          i32.const 0
          i32.gt_s
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        local.get 1
        i32.const 8
        i32.add
        call $fn_339
        drop
        local.get 1
        i32.load offset=4
        local.set 2
        local.get 1
        i32.const 0
        i32.store offset=4
        local.get 2
        if  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 1
        call $free
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      i32.load offset=4
      i32.load offset=24
      i32.store offset=28
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            if  ;; label = @5
              local.get 2
              i32.load
              local.tee 1
              local.get 0
              i32.load offset=8
              i32.ne
              br_if 1 (;@4;)
            end
            local.get 3
            i32.load
            local.tee 1
            br_if 1 (;@3;)
            br 3 (;@1;)
          end
          local.get 4
          i32.const 36
          i32.add
          local.tee 2
          local.get 5
          local.get 1
          call $fn_824
          local.get 2
          i32.load
          local.set 6
          local.get 2
          i32.const 0
          i32.store
          local.get 4
          i32.const 16
          i32.add
          local.tee 1
          local.get 6
          i32.store
          local.get 1
          local.get 2
          i64.load offset=4 align=4
          i64.store offset=4 align=4
          local.get 1
          local.get 7
          i64.store offset=12 align=4
          local.get 2
          call $fn_211
          drop
          local.get 5
          local.get 1
          call $fn_390
          local.get 0
          local.get 1
          i64.load offset=12 align=4
          i64.store offset=16 align=4
          local.get 1
          call $fn_211
          drop
          local.get 3
          i32.load
          local.tee 1
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 1
        i32.const 1
        i32.atomic.rmw.add
        drop
        local.get 4
        local.get 1
        i32.store offset=12
        local.get 4
        i32.const 16
        i32.add
        local.tee 1
        local.get 5
        local.get 4
        i32.const 12
        i32.add
        call $fn_1343
        local.get 5
        local.get 1
        call $fn_390
        local.get 0
        local.get 4
        i64.load offset=28 align=4
        i64.store offset=16 align=4
        local.get 1
        call $fn_211
        drop
        local.get 4
        i32.load offset=12
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        call $free
      end
      local.get 0
      call $fn_1205
      i32.store offset=28
    end
    local.get 4
    i32.const 48
    i32.add
    global.set 0
    local.get 0)
  ;; Function 2466
  (func $fn_2466 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 1
    i32.load offset=4
    local.set 7
    local.get 1
    i32.load
    local.set 8
    local.get 4
    i64.const 0
    i64.store
    local.get 4
    i32.const 8
    i32.add
    local.tee 5
    i64.const 0
    i64.store offset=4 align=4
    local.get 5
    i32.const 0
    i32.store
    local.get 5
    i64.const 0
    i64.store offset=12 align=4
    local.get 0
    i32.load offset=4
    if  ;; label = @1
      local.get 4
      local.get 0
      i64.load offset=4 align=4
      i64.store
      local.get 5
      local.get 0
      i32.const 12
      i32.add
      call $fn_360
      local.get 4
      local.get 0
      i64.load offset=24 align=4
      i64.store offset=20 align=4
      local.get 4
      local.get 1
      i32.const 8
      i32.add
      local.get 8
      local.get 7
      local.get 2
      local.get 3
      call $via_image_encode_to_bytes_2131
      local.set 6
    end
    local.get 5
    call $fn_211
    drop
    local.get 4
    i32.const 32
    i32.add
    global.set 0
    local.get 6)
  ;; Function 2467
  (func $fn_2467 (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 16
    i32.add
    local.get 1
    call $fn_537
    local.get 2
    local.get 0
    i64.load offset=24 align=4
    i64.store offset=8 align=4
    local.get 2
    i64.const 0
    i64.store align=4
    local.get 2
    local.get 2
    v128.load offset=16 align=4
    v128.store offset=32 align=8
    local.get 0
    i32.load offset=16
    if  ;; label = @1
      local.get 2
      i64.const 0
      i64.store offset=48
      local.get 2
      i32.const 56
      i32.add
      local.tee 1
      i64.const 0
      i64.store offset=4 align=4
      local.get 1
      i32.const 0
      i32.store
      local.get 1
      i64.const 0
      i64.store offset=12 align=4
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 0
        i64.load offset=4 align=4
        i64.store offset=48
        local.get 1
        local.get 0
        i32.const 12
        i32.add
        call $fn_360
        local.get 2
        local.get 0
        i64.load offset=24 align=4
        i64.store offset=68 align=4
        local.get 2
        i32.const 48
        i32.add
        local.get 2
        i32.const 32
        i32.add
        local.get 2
        call $fn_3624
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        call $fn_2469
      end
      local.get 1
      call $fn_211
      drop
    end
    local.get 2
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 2468
  (func $fn_2468 (type 1) (param i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    i32.const 1
    i32.store offset=12
    local.get 1
    i32.const 943052
    i32.store offset=8
    local.get 1
    i32.const 8
    i32.add
    local.get 0
    local.get 1
    i32.load offset=8
    i32.load offset=12
    call_indirect (type 3)
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2469
  ;; Public source: SkPixelRef::notifyPixelsChanged() | src/core/SkPixelRef.cpp | match: likely
  (func $fn_2469 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.const 52
    i32.add
    local.set 1
    block  ;; label = @1
      local.get 0
      i32.atomic.load offset=48
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 1
        call $fn_2017
        local.get 0
        i32.const 0
        i32.atomic.rmw8.xchg_u offset=84
        i32.const 1
        i32.and
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.atomic.load offset=48
        local.tee 1
        if (result i32)  ;; label = @3
          local.get 1
        else
          loop  ;; label = @4
            i32.const 942992
            i32.const 2
            i32.atomic.rmw.add
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
          end
          local.get 0
          i32.const 0
          local.get 1
          i32.const 1
          i32.or
          local.tee 1
          i32.atomic.rmw.cmpxchg offset=48
          local.tee 2
          local.get 1
          local.get 2
          select
        end
        i32.const -2
        i32.and
        call $fn_1729
        br 1 (;@1;)
      end
      local.get 1
      call $fn_2014
    end
    local.get 0
    i32.const 0
    i32.atomic.store offset=48)
  ;; Function 2470
  (func $fn_2470 (type 2) (param i32 i32)
    (local i32)
    local.get 1
    i32.load
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 0
    local.get 2
    i32.store
    local.get 0
    local.get 1
    i64.load offset=4 align=4
    i64.store offset=4 align=4
    local.get 0
    local.get 1
    v128.load offset=12 align=4
    v128.store offset=12 align=4
    local.get 0
    local.get 1
    v128.load offset=28 align=4
    v128.store offset=28 align=4
    local.get 0
    local.get 1
    i64.load offset=41 align=1
    i64.store offset=41 align=1)
  ;; Function 2471
  ;; Public source: SkCanvas::drawDrawable(SkDrawable*, SkMatrix const*) | src/core/SkCanvas.cpp | match: exact
  (func $fn_2471 (type 4) (param i32 i32 i32)
    local.get 1
    if  ;; label = @1
      local.get 0
      local.get 1
      local.get 2
      if (result i32)  ;; label = @2
        local.get 2
        i32.load offset=36
        local.tee 1
        i32.const 128
        i32.and
        if  ;; label = @3
          local.get 2
          local.get 2
          call $fn_252
          local.tee 1
          i32.store offset=36
        end
        local.get 2
        i32.const 0
        local.get 1
        i32.const 15
        i32.and
        select
      else
        i32.const 0
      end
      local.get 0
      i32.load
      i32.load offset=176
      call_indirect (type 4)
    end)
  ;; Function 2472
  (func $fn_2472 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 i64)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    i32.const -64
    i32.sub
    local.get 1
    local.get 4
    local.get 2
    local.get 5
    i32.const 8
    i32.or
    call $fn_1494
    block  ;; label = @1
      local.get 6
      i32.load8_u offset=124
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store8 offset=60
        local.get 0
        i32.const 0
        i32.store8
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=2596
      local.tee 4
      f32.load offset=12
      local.set 7
      local.get 4
      f32.load offset=28
      local.set 9
      local.get 4
      f32.load offset=60
      local.set 8
      local.get 4
      f32.load offset=16
      local.set 10
      local.get 4
      f32.load offset=32
      local.set 11
      local.get 4
      f32.load offset=64
      local.set 12
      local.get 4
      f32.load offset=24
      local.set 13
      local.get 4
      f32.load offset=40
      local.set 14
      local.get 4
      f32.load offset=72
      local.set 15
      local.get 6
      i32.const 128
      i32.store offset=60
      local.get 6
      local.get 15
      f32.store offset=56
      local.get 6
      local.get 14
      f32.store offset=52
      local.get 6
      local.get 13
      f32.store offset=48
      local.get 6
      local.get 12
      f32.store offset=44
      local.get 6
      local.get 11
      f32.store offset=40
      local.get 6
      local.get 10
      f32.store offset=36
      local.get 6
      local.get 8
      f32.store offset=32
      local.get 6
      local.get 9
      f32.store offset=28
      local.get 6
      local.get 7
      f32.store offset=24
      local.get 3
      local.get 6
      i32.const 24
      i32.add
      local.tee 5
      call $fn_2504
      local.set 9
      local.get 1
      i32.load offset=2596
      local.tee 4
      f32.load offset=12
      local.set 7
      local.get 4
      f32.load offset=28
      local.set 8
      local.get 4
      f32.load offset=60
      local.set 10
      local.get 4
      f32.load offset=16
      local.set 11
      local.get 4
      f32.load offset=32
      local.set 12
      local.get 4
      f32.load offset=64
      local.set 13
      local.get 4
      f32.load offset=24
      local.set 14
      local.get 4
      f32.load offset=40
      local.set 15
      local.get 4
      f32.load offset=72
      local.set 16
      local.get 6
      i32.const 128
      i32.store offset=60
      local.get 6
      local.get 16
      f32.store offset=56
      local.get 6
      local.get 15
      f32.store offset=52
      local.get 6
      local.get 14
      f32.store offset=48
      local.get 6
      local.get 13
      f32.store offset=44
      local.get 6
      local.get 12
      f32.store offset=40
      local.get 6
      local.get 11
      f32.store offset=36
      local.get 6
      local.get 10
      f32.store offset=32
      local.get 6
      local.get 8
      f32.store offset=28
      local.get 6
      local.get 7
      f32.store offset=24
      global.get 0
      i32.const 16
      i32.sub
      local.tee 4
      global.set 0
      local.get 5
      local.get 4
      i32.const 8
      i32.add
      i32.const 0
      call $fn_1534
      if  ;; label = @2
        local.get 6
        block (result f32)  ;; label = @3
          local.get 3
          i32.load8_u offset=16
          i32.eqz
          if  ;; label = @4
            local.get 6
            f32.const 0x1p+7 (;=128;)
            local.get 3
            f32.load offset=8
            local.tee 7
            local.get 7
            f32.const 0x1p+7 (;=128;)
            f32.gt
            select
            local.tee 7
            local.get 4
            f32.load offset=8
            f32.div
            f32.store offset=16
            local.get 7
            local.get 4
            f32.load offset=12
            f32.div
            br 1 (;@3;)
          end
          local.get 6
          f32.const 0x1p+7 (;=128;)
          local.get 4
          f32.load offset=8
          f32.div
          local.tee 8
          local.get 3
          f32.load offset=8
          local.tee 7
          local.get 7
          local.get 8
          f32.gt
          select
          f32.store offset=16
          f32.const 0x1p+7 (;=128;)
          local.get 4
          f32.load offset=12
          f32.div
          local.tee 8
          local.get 7
          local.get 7
          local.get 8
          f32.gt
          select
        end
        f32.store offset=20
      end
      local.get 4
      i32.const 16
      i32.add
      global.set 0
      local.get 1
      i32.load offset=2596
      i32.load offset=4
      local.set 1
      local.get 6
      local.get 6
      i64.load offset=16
      local.tee 17
      i64.store offset=8
      local.get 1
      i32.load
      i32.load offset=232
      local.set 3
      local.get 6
      local.get 17
      i64.store
      block  ;; label = @2
        local.get 1
        local.get 2
        local.get 6
        i32.const -64
        i32.sub
        local.get 6
        local.get 9
        local.get 3
        call_indirect (type 78)
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store8 offset=60
          local.get 0
          i32.const 0
          i32.store8
          br 1 (;@2;)
        end
        local.get 6
        i32.const -64
        i32.sub
        local.tee 1
        local.get 2
        call $fn_5799
        local.get 0
        i32.const 0
        i32.store8 offset=60
        local.get 0
        i32.const 0
        i32.store8
        local.get 6
        i32.load8_u offset=124
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        call $fn_1242
        local.get 0
        i32.const 1
        i32.store8 offset=60
      end
      local.get 6
      i32.load8_u offset=124
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const -64
      i32.sub
      call $fn_427
    end
    local.get 6
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 2473
  ;; Public source: SkCanvas::drawImageLattice(SkImage const*, SkCanvas::Lattice const&, SkRect const&, SkFilterMode, SkPaint const*) | src/core/SkCanvas.cpp | match: likely
  (func $fn_2473 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 i64 i64)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      f32.load
      local.get 3
      f32.load offset=8
      f32.lt
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      f32.load offset=4
      local.get 3
      f32.load offset=12
      f32.lt
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=128 align=8
      local.get 6
      local.get 2
      i64.load offset=16 align=4
      i64.store offset=112
      local.get 6
      local.get 2
      i32.load offset=24
      i32.store offset=120
      local.get 6
      local.get 2
      v128.load align=4
      v128.store offset=96 align=8
      local.get 6
      i32.load offset=116
      i32.eqz
      if  ;; label = @2
        local.get 6
        local.get 1
        i64.load offset=20 align=4
        i64.store offset=136
        local.get 6
        i64.const 0
        i64.store offset=128
        local.get 6
        local.get 6
        i32.const 128
        i32.add
        i32.store offset=116
      end
      local.get 6
      i32.const 44
      i32.add
      local.tee 2
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      local.get 2
      i32.const 0
      i32.store offset=48
      local.get 2
      i64.const 4647714815446351872
      i64.store offset=40 align=4
      local.get 2
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16 align=4
      local.get 2
      i64.const 4575657221408423936
      i64.store offset=32 align=4
      local.get 2
      local.set 10
      local.get 5
      if  ;; label = @2
        local.get 2
        local.get 5
        call $fn_1212
        local.get 6
        i32.const 0
        i32.store offset=4
        local.get 2
        local.get 6
        i32.const 4
        i32.add
        call $fn_602
        block  ;; label = @3
          local.get 6
          i32.load offset=4
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 10
        local.get 10
        i32.load offset=48
        i32.const -2
        i32.and
        i32.store offset=48
      end
      block  ;; label = @2
        block (result i32)  ;; label = @3
          local.get 1
          i32.load offset=20
          local.set 8
          local.get 1
          i32.load offset=24
          local.set 5
          block  ;; label = @4
            local.get 6
            i32.const 96
            i32.add
            local.tee 9
            i32.load offset=20
            local.tee 2
            i32.load offset=8
            local.tee 11
            i64.extend_i32_s
            local.get 2
            i32.load
            local.tee 7
            i64.extend_i32_s
            i64.sub
            local.tee 20
            i64.const 0
            i64.le_s
            br_if 0 (;@4;)
            local.get 2
            i32.load offset=12
            local.tee 15
            i64.extend_i32_s
            local.get 2
            i32.load offset=4
            local.tee 13
            i64.extend_i32_s
            i64.sub
            local.tee 21
            i64.const 0
            i64.le_s
            br_if 0 (;@4;)
            local.get 20
            local.get 21
            i64.or
            i64.const 2147483647
            i64.gt_u
            br_if 0 (;@4;)
            local.get 5
            local.get 15
            i32.lt_s
            br_if 0 (;@4;)
            local.get 8
            local.get 11
            i32.lt_s
            br_if 0 (;@4;)
            local.get 8
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 5
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 5
            local.get 8
            i32.or
            local.get 7
            i32.or
            local.get 13
            i32.or
            i32.const 0
            i32.lt_s
            br_if 0 (;@4;)
            i32.const 1
            local.set 5
            block (result i32)  ;; label = @5
              i32.const 1
              local.get 9
              i32.load offset=12
              local.tee 14
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              drop
              i32.const 0
              local.get 14
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              drop
              local.get 7
              local.get 9
              i32.load
              i32.load
              i32.eq
            end
            local.set 2
            block  ;; label = @5
              local.get 9
              i32.load offset=16
              local.tee 8
              i32.const 0
              i32.gt_s
              if (result i32)  ;; label = @6
                local.get 8
                i32.const 1
                i32.ne
                br_if 1 (;@5;)
                local.get 13
                local.get 9
                i32.load offset=4
                i32.load
                i32.eq
              else
                i32.const 1
              end
              local.get 2
              i32.and
              br_if 1 (;@4;)
            end
            i32.const 1
            local.set 12
            block  ;; label = @5
              local.get 14
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              local.get 9
              i32.load
              local.set 2
              local.get 7
              i32.const 1
              i32.sub
              local.set 5
              i32.const 0
              local.set 7
              loop  ;; label = @6
                i32.const 0
                local.get 5
                local.get 2
                local.get 7
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.tee 5
                i32.ge_s
                br_if 3 (;@3;)
                drop
                local.get 5
                local.get 11
                i32.le_s
                if  ;; label = @7
                  local.get 7
                  i32.const 1
                  i32.add
                  local.tee 7
                  local.get 14
                  i32.eq
                  br_if 2 (;@5;)
                  br 1 (;@6;)
                end
              end
              i32.const 0
              br 2 (;@3;)
            end
            local.get 8
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 9
            i32.load offset=4
            local.set 11
            local.get 13
            i32.const 1
            i32.sub
            local.set 5
            i32.const 0
            local.set 7
            loop  ;; label = @5
              local.get 5
              local.get 11
              local.get 7
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.tee 2
              i32.lt_s
              local.get 2
              local.get 15
              i32.le_s
              i32.and
              local.tee 12
              i32.eqz
              br_if 1 (;@4;)
              local.get 2
              local.set 5
              local.get 7
              i32.const 1
              i32.add
              local.tee 7
              local.get 8
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 12
        end
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 9
          local.get 3
          local.get 4
          local.get 10
          local.get 0
          i32.load
          i32.load offset=148
          call_indirect (type 11)
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=20
        local.set 5
        local.get 1
        i32.load offset=24
        local.set 2
        local.get 6
        i64.const 0
        i64.store offset=28 align=4
        local.get 6
        local.get 2
        f32.convert_i32_s
        local.tee 19
        f32.store offset=40
        local.get 6
        local.get 5
        f32.convert_i32_s
        local.tee 17
        f32.store offset=36
        local.get 6
        i32.const 0
        i32.store offset=24
        local.get 6
        local.get 4
        i32.store offset=20
        local.get 6
        i64.const 0
        i64.store offset=12 align=4
        local.get 6
        i32.const 0
        i32.store8 offset=8
        local.get 6
        i32.const 0
        i32.store offset=4
        local.get 3
        f32.load offset=12
        local.get 3
        f32.load offset=4
        f32.sub
        local.tee 16
        f32.const 0x0p+0 (;=0;)
        f32.gt
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        f32.load offset=8
        local.get 3
        f32.load
        f32.sub
        local.tee 18
        f32.const 0x0p+0 (;=0;)
        f32.gt
        i32.eqz
        br_if 0 (;@2;)
        local.get 18
        local.get 18
        f32.sub
        local.get 16
        f32.mul
        local.tee 16
        local.get 16
        f32.ne
        br_if 0 (;@2;)
        local.get 2
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 5
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 17
        local.get 17
        f32.sub
        local.get 19
        f32.mul
        local.tee 16
        local.get 16
        f32.ne
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        local.get 6
        i32.const 28
        i32.add
        local.get 3
        local.get 6
        i32.const 4
        i32.add
        local.get 10
        i32.const 0
        local.get 0
        i32.load
        i32.load offset=144
        call_indirect (type 13)
      end
      local.get 10
      call $fn_249
      drop
    end
    local.get 6
    i32.const 144
    i32.add
    global.set 0)
  ;; Function 2474
  ;; Public source: SkCanvas::setMatrix(SkM44 const&) | src/core/SkCanvas.cpp | match: close
  (func $fn_2474 (type 2) (param i32 i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=2596
    local.tee 2
    i32.load offset=76
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=52
      call_indirect (type 0)
      local.get 0
      i32.load offset=2596
      local.tee 2
      local.get 2
      i32.load offset=76
      i32.const 1
      i32.sub
      i32.store offset=76
      local.get 0
      i32.const 2564
      i32.add
      call $fn_670
      local.set 2
      local.get 0
      i32.load offset=2596
      local.set 3
      local.get 2
      i32.const 0
      i32.store
      local.get 3
      i32.load offset=4
      local.set 4
      local.get 2
      i32.const 0
      i32.store offset=8
      local.get 2
      local.get 4
      i32.store offset=4
      local.get 2
      local.get 3
      v128.load offset=12 align=4
      v128.store offset=12 align=4
      local.get 2
      local.get 3
      v128.load offset=28 align=4
      v128.store offset=28 align=4
      local.get 2
      local.get 3
      v128.load offset=44 align=4
      v128.store offset=44 align=4
      local.get 2
      local.get 3
      v128.load offset=60 align=4
      v128.store offset=60 align=4
      local.get 2
      i32.const 0
      i32.store offset=76
      local.get 0
      local.get 2
      i32.store offset=2596
      local.get 4
      local.get 4
      i32.load
      i32.load offset=20
      call_indirect (type 0)
      local.get 0
      i32.load offset=2596
      local.set 2
    end
    local.get 2
    local.get 1
    v128.load align=4
    v128.store offset=12 align=4
    local.get 2
    local.get 1
    v128.load offset=48 align=4
    v128.store offset=60 align=4
    local.get 2
    local.get 1
    v128.load offset=32 align=4
    v128.store offset=44 align=4
    local.get 2
    local.get 1
    v128.load offset=16 align=4
    v128.store offset=28 align=4
    local.get 0
    i32.load offset=2596
    local.tee 2
    i32.load offset=4
    local.get 2
    i32.const 12
    i32.add
    call $fn_1349
    local.get 0
    local.get 1
    local.get 0
    i32.load
    i32.load offset=76
    call_indirect (type 2))
  ;; Function 2475
  (func $fn_2475 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    i64.const 0
    i64.store align=4
    local.get 0
    i32.const 3
    i32.store offset=32
    local.get 0
    i32.const 362388
    i64.load align=4
    i64.store offset=8 align=4
    local.get 0
    i32.const 362396
    v128.load align=4
    v128.store offset=16 align=4
    local.get 1
    i64.const 69784829952
    i64.store offset=32
    local.get 1
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=16
    local.get 1
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store
    local.get 1
    f32.const 0x0p+0 (;=0;)
    f32.const 0x0p+0 (;=0;)
    call $fn_292
    local.get 0
    local.get 1
    i64.load offset=32
    i64.store offset=68 align=4
    local.get 0
    local.get 1
    v128.load offset=16
    v128.store offset=52 align=4
    local.get 0
    local.get 1
    v128.load
    v128.store offset=36 align=4
    local.get 0
    i32.const 0
    i32.store offset=76
    local.get 1
    local.get 0
    i32.load
    local.tee 3
    if (result i32)  ;; label = @1
      local.get 3
      i32.load offset=16
      local.get 3
      i32.load offset=8
      i32.sub
      local.set 2
      local.get 3
      i32.load offset=20
      local.get 3
      i32.load offset=12
      i32.sub
    else
      i32.const 0
    end
    i32.store offset=12
    local.get 1
    local.get 2
    i32.store offset=8
    local.get 1
    i64.const 0
    i64.store align=4
    local.get 0
    i32.const 80
    i32.add
    local.get 0
    i32.const 36
    i32.add
    local.get 1
    call $fn_583
    local.get 1
    i32.const 48
    i32.add
    global.set 0
    local.get 0)
  ;; Function 2476
  ;; Public source: skif::Context::~Context() | src/core/SkCanvas.cpp | match: likely
  (func $fn_2476 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=308
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      call $free
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=288
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=212
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end)
  ;; Function 2477
  ;; Public source: SkCanvas::saveLayer(SkCanvas::SaveLayerRec const&) | src/core/SkCanvas.cpp | match: close
  ;; Direct callers in the API: pencil_canvas_save_layer_rec
  (func $fn_2477 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=4
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=2596
        i32.load offset=4
        i32.load8_u offset=28
        i32.const 8
        i32.and
        br_if 0 (;@2;)
        local.get 2
        call $fn_1498
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load offset=2620
        i32.const 1
        i32.add
        i32.store offset=2620
        local.get 0
        i32.load offset=2596
        local.tee 1
        local.get 1
        i32.load offset=76
        local.tee 1
        i32.const 1
        i32.add
        i32.store offset=76
        local.get 1
        i32.const 0
        i32.ge_s
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          i32.load offset=52
          call_indirect (type 0)
          local.get 0
          i32.load offset=2596
          local.tee 1
          local.get 1
          i32.load offset=76
          i32.const 1
          i32.sub
          i32.store offset=76
          local.get 0
          i32.const 2564
          i32.add
          call $fn_670
          local.set 1
          local.get 0
          i32.load offset=2596
          local.set 2
          local.get 1
          i32.const 0
          i32.store
          local.get 2
          i32.load offset=4
          local.set 4
          local.get 1
          i32.const 0
          i32.store offset=8
          local.get 1
          local.get 4
          i32.store offset=4
          local.get 1
          local.get 2
          v128.load offset=12 align=4
          v128.store offset=12 align=4
          local.get 1
          local.get 2
          v128.load offset=28 align=4
          v128.store offset=28 align=4
          local.get 1
          local.get 2
          v128.load offset=44 align=4
          v128.store offset=44 align=4
          local.get 1
          local.get 2
          v128.load offset=60 align=4
          v128.store offset=60 align=4
          local.get 1
          i32.const 0
          i32.store offset=76
          local.get 0
          local.get 1
          i32.store offset=2596
          local.get 4
          local.get 4
          i32.load
          i32.load offset=20
          call_indirect (type 0)
        end
        local.get 3
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=8
        local.get 0
        local.get 3
        i32.const 1
        i32.const 0
        local.get 0
        i32.load
        i32.load offset=188
        call_indirect (type 6)
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      local.get 0
      i32.load
      i32.load offset=56
      call_indirect (type 3)
      local.set 2
      local.get 0
      local.get 0
      i32.load offset=2620
      i32.const 1
      i32.add
      i32.store offset=2620
      local.get 0
      local.get 1
      local.get 2
      i32.const 0
      call $fn_3308
    end
    local.get 0
    i32.load offset=2620
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    i32.const 1
    i32.sub)
  ;; Function 2478
  ;; Public source: SkCanvas::getTotalMatrix() const | src/core/SkCanvas.cpp | match: exact
  ;; Direct callers in the API: pencil_canvas_draw_shadow, pencil_canvas_get_total_matrix
  (func $fn_2478 (type 2) (param i32 i32)
    (local f32 f32 f32 f32 f32 f32 f32 f32 f32)
    local.get 1
    i32.load offset=2596
    local.tee 1
    f32.load offset=12
    local.set 2
    local.get 1
    f32.load offset=28
    local.set 3
    local.get 1
    f32.load offset=60
    local.set 4
    local.get 1
    f32.load offset=16
    local.set 5
    local.get 1
    f32.load offset=32
    local.set 6
    local.get 1
    f32.load offset=64
    local.set 7
    local.get 1
    f32.load offset=24
    local.set 8
    local.get 1
    f32.load offset=40
    local.set 9
    local.get 1
    f32.load offset=72
    local.set 10
    local.get 0
    i32.const 128
    i32.store offset=36
    local.get 0
    local.get 10
    f32.store offset=32
    local.get 0
    local.get 9
    f32.store offset=28
    local.get 0
    local.get 8
    f32.store offset=24
    local.get 0
    local.get 7
    f32.store offset=20
    local.get 0
    local.get 6
    f32.store offset=16
    local.get 0
    local.get 5
    f32.store offset=12
    local.get 0
    local.get 4
    f32.store offset=8
    local.get 0
    local.get 3
    f32.store offset=4
    local.get 0
    local.get 2
    f32.store)
  ;; Function 2479
  ;; Direct callers in the API: pencil_image_filter_make_dilate, pencil_image_filter_make_erode
  (func $fn_2479 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 f32 f32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        f32.load
        local.tee 7
        f32.const 0x0p+0 (;=0;)
        f32.lt
        i32.eqz
        if  ;; label = @3
          local.get 2
          f32.load offset=4
          local.tee 8
          f32.const 0x0p+0 (;=0;)
          f32.lt
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 3
      i32.load
      local.set 6
      local.get 3
      i32.const 0
      i32.store
      local.get 0
      local.get 6
      i32.store
      block  ;; label = @2
        local.get 7
        f32.const 0x0p+0 (;=0;)
        f32.gt
        local.get 8
        f32.const 0x0p+0 (;=0;)
        f32.gt
        i32.or
        i32.eqz
        br_if 0 (;@2;)
        i32.const 56
        call $allocate_or_abort_207
        local.get 2
        i64.load align=4
        local.set 9
        local.get 5
        local.get 6
        i32.store offset=8
        local.get 5
        i32.const 0
        i32.store16 offset=2
        local.get 5
        i32.const 0
        i32.store16 offset=12 align=1
        local.get 5
        i32.const 8
        i32.add
        i32.const 1
        local.get 5
        i32.const 2
        i32.add
        call $fn_582
        local.tee 2
        local.get 9
        i64.store offset=44 align=4
        local.get 2
        local.get 1
        i32.store offset=40
        local.get 2
        i32.const 941976
        i32.store
        local.get 0
        local.get 2
        i32.store
        local.get 5
        i32.load offset=8
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 4
      i32.load8_u offset=16
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.set 1
      local.get 0
      i32.const 0
      i32.store
      local.get 5
      local.get 1
      i32.store offset=12
      local.get 5
      i32.const 4
      i32.add
      local.get 4
      i32.const 3
      local.get 5
      i32.const 12
      i32.add
      call $fn_784
      block  ;; label = @2
        local.get 5
        i32.load offset=12
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 5
      i32.load offset=4
      local.set 2
      local.get 5
      i32.const 0
      i32.store offset=4
      local.get 0
      i32.load
      local.set 1
      local.get 0
      local.get 2
      i32.store
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 5
      i32.load offset=4
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2480
  ;; Public source: morphpoints(SkSpan<SkPoint, 4294967295ul>, SkSpan<SkPoint const, 4294967295ul>, SkPathMeasure&, float) | src/effects/Sk1DPathEffect.cpp | match: close
  (func $fn_2480 (type 78) (param i32 i32 i32 i32 f32) (result i32)
    (local i32 i32 i32 i32 i32 i32 f32 f32 i64)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.eqz
        if  ;; label = @3
          i32.const 1
          local.set 6
          br 1 (;@2;)
        end
        loop  ;; label = @3
          block  ;; label = @4
            local.get 1
            local.get 8
            i32.const 3
            i32.shl
            local.tee 10
            i32.add
            local.tee 6
            i32.load offset=4
            local.set 9
            local.get 3
            local.get 4
            local.get 6
            f32.load
            local.tee 11
            f32.add
            local.get 5
            i32.const -64
            i32.sub
            local.get 5
            i32.const 56
            i32.add
            call $fn_2511
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            i64.const 69784829952
            i64.store offset=48
            local.get 5
            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
            v128.store offset=32
            local.get 5
            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
            v128.store offset=16
            local.get 5
            i32.const 16
            i32.add
            local.tee 7
            local.get 5
            f32.load offset=60
            local.get 5
            f32.load offset=56
            f32.const 0x0p+0 (;=0;)
            f32.const 0x0p+0 (;=0;)
            call $via_shader_make_linear_gradient_2588
            local.get 7
            local.get 11
            f32.neg
            f32.const 0x0p+0 (;=0;)
            call $fn_867
            drop
            local.get 7
            local.get 5
            f32.load offset=64
            local.get 5
            f32.load offset=68
            call $fn_397
            local.get 5
            i32.load offset=52
            local.tee 6
            i32.const 192
            i32.and
            i32.const 128
            i32.eq
            if  ;; label = @5
              local.get 5
              i32.const 15
              i32.const 15
              i32.const 15
              i32.const 192
              local.get 7
              f32.load offset=32
              f32.const 0x1p+0 (;=1;)
              f32.ne
              select
              local.get 7
              f32.load offset=28
              f32.const 0x0p+0 (;=0;)
              f32.ne
              select
              local.get 7
              f32.load offset=24
              f32.const 0x0p+0 (;=0;)
              f32.ne
              select
              local.tee 6
              i32.store offset=52
            end
            block  ;; label = @5
              local.get 6
              i32.const 8
              i32.and
              if  ;; label = @6
                local.get 5
                local.get 11
                i32.reinterpret_f32
                i64.extend_i32_u
                local.get 9
                i64.extend_i32_u
                i64.const 32
                i64.shl
                i64.or
                local.tee 13
                i64.store
                local.get 5
                local.get 13
                i64.store offset=72
                local.get 5
                i32.const 8
                i32.add
                local.get 5
                i32.const 16
                i32.add
                local.get 5
                call $fn_377
                br 1 (;@5;)
              end
              local.get 5
              local.get 5
              f32.load offset=24
              local.get 11
              local.get 5
              f32.load offset=16
              f32.mul
              local.get 5
              f32.load offset=20
              local.get 9
              f32.reinterpret_i32
              local.tee 12
              f32.mul
              f32.add
              f32.add
              f32.store offset=8
              local.get 5
              local.get 5
              f32.load offset=36
              local.get 11
              local.get 5
              f32.load offset=28
              f32.mul
              local.get 5
              f32.load offset=32
              local.get 12
              f32.mul
              f32.add
              f32.add
              f32.store offset=12
            end
            local.get 8
            i32.const 3
            i32.eq
            br_if 3 (;@1;)
            local.get 0
            local.get 10
            i32.add
            local.get 5
            i64.load offset=8
            i64.store align=4
            i32.const 1
            local.set 6
            local.get 8
            i32.const 1
            i32.add
            local.tee 8
            local.get 2
            i32.ne
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
        end
        i32.const 0
        local.set 6
      end
      local.get 5
      i32.const 80
      i32.add
      global.set 0
      local.get 6
      return
    end
    unreachable)
  ;; Function 2481
  (func $fn_2481 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 1
    i32.const 0
    i32.const 956
    memory.fill
    local.get 1
    i32.const 1
    i32.store8 offset=948
    local.get 1
    i64.const 6366218643130761760
    i64.store offset=8 align=4
    local.get 1
    local.get 0
    i64.load offset=12 align=4
    i64.store offset=24 align=4
    local.get 1
    local.get 0
    v128.load offset=20 align=4
    v128.store offset=32 align=4
    local.get 1
    local.get 0
    i32.load offset=36
    i32.store offset=48
    local.get 1
    i32.const -64
    i32.sub
    local.get 0
    v128.load offset=20 align=4
    v128.store align=4
    local.get 1
    local.get 0
    i64.load offset=12 align=4
    i64.store offset=56 align=4
    local.get 0
    i32.load offset=36
    local.set 3
    local.get 1
    i32.const 0
    i32.store offset=84
    local.get 1
    local.get 3
    i32.store offset=80
    local.get 1
    local.get 0
    i64.load offset=12 align=4
    i64.store offset=88 align=4
    local.get 1
    local.get 0
    v128.load offset=20 align=4
    v128.store offset=96 align=4
    local.get 1
    local.get 0
    i32.load offset=36
    i32.store offset=112
    local.get 1
    i32.const 1
    i32.store8 offset=949
    local.get 1
    local.get 0
    i32.load offset=72
    i32.store offset=148
    local.get 1
    local.get 0
    v128.load offset=40 align=4
    v128.store offset=116 align=4
    local.get 1
    local.get 0
    v128.load offset=56 align=4
    v128.store offset=132 align=4
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.const 12
        i32.add
        i32.const 0
        i32.const 0
        call $fn_603
        i32.const 2
        i32.sub
        local.tee 3
        i32.const 4
        i32.le_u
        i32.const 27
        local.get 3
        i32.shr_u
        i32.const 1
        i32.and
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.load8_u offset=952
          i32.const 1
          i32.and
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 1
        i32.const 1
        i32.store8 offset=952
        local.get 1
        i64.const 77577851408
        local.get 3
        i32.const 3
        i32.shl
        i64.extend_i32_u
        i64.shr_u
        i64.store8 offset=937
      end
      local.get 1
      i32.const 256
      i32.store16 offset=938
      local.get 4
      i32.const 1
      i32.store8 offset=15
      local.get 0
      i32.const 40
      i32.add
      local.set 3
      global.get 0
      i32.const 48
      i32.sub
      local.tee 0
      global.set 0
      block  ;; label = @2
        local.get 4
        block (result i32)  ;; label = @3
          block  ;; label = @4
            f32.const 0x1.47ae14p-1 (;=0.64;)
            f32.const 0x1.51eb86p-2 (;=0.33;)
            f32.const 0x1.333334p-2 (;=0.3;)
            f32.const 0x1.333334p-1 (;=0.6;)
            f32.const 0x1.333334p-3 (;=0.15;)
            f32.const 0x1.eb851ep-5 (;=0.06;)
            f32.const 0x1.40346ep-2 (;=0.3127;)
            f32.const 0x1.50e56p-2 (;=0.329;)
            local.get 0
            i32.const 12
            i32.add
            local.tee 2
            call $via_images_deferred_from_encoded_data_642
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            local.get 2
            call $fn_910
            i32.eqz
            br_if 0 (;@4;)
            i32.const 909024
            br 1 (;@3;)
          end
          block  ;; label = @4
            f32.const 0x1.570a3ep-1 (;=0.67;)
            f32.const 0x1.51eb86p-2 (;=0.33;)
            f32.const 0x1.ae147ap-3 (;=0.21;)
            f32.const 0x1.6b851ep-1 (;=0.71;)
            f32.const 0x1.1eb852p-3 (;=0.14;)
            f32.const 0x1.47ae14p-4 (;=0.08;)
            f32.const 0x1.3d70a4p-2 (;=0.31;)
            f32.const 0x1.439582p-2 (;=0.316;)
            local.get 0
            i32.const 12
            i32.add
            local.tee 2
            call $via_images_deferred_from_encoded_data_642
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            local.get 2
            call $fn_910
            i32.eqz
            br_if 0 (;@4;)
            i32.const 909064
            br 1 (;@3;)
          end
          block  ;; label = @4
            f32.const 0x1.47ae14p-1 (;=0.64;)
            f32.const 0x1.51eb86p-2 (;=0.33;)
            f32.const 0x1.28f5c2p-2 (;=0.29;)
            f32.const 0x1.333334p-1 (;=0.6;)
            f32.const 0x1.333334p-3 (;=0.15;)
            f32.const 0x1.eb851ep-5 (;=0.06;)
            f32.const 0x1.40346ep-2 (;=0.3127;)
            f32.const 0x1.50e56p-2 (;=0.329;)
            local.get 0
            i32.const 12
            i32.add
            local.tee 2
            call $via_images_deferred_from_encoded_data_642
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            local.get 2
            call $fn_910
            i32.eqz
            br_if 0 (;@4;)
            i32.const 909104
            br 1 (;@3;)
          end
          block  ;; label = @4
            f32.const 0x1.428f5cp-1 (;=0.63;)
            f32.const 0x1.5c28f6p-2 (;=0.34;)
            f32.const 0x1.3d70a4p-2 (;=0.31;)
            f32.const 0x1.30a3d8p-1 (;=0.595;)
            f32.const 0x1.3d70a4p-3 (;=0.155;)
            f32.const 0x1.1eb852p-4 (;=0.07;)
            f32.const 0x1.40346ep-2 (;=0.3127;)
            f32.const 0x1.50e56p-2 (;=0.329;)
            local.get 0
            i32.const 12
            i32.add
            local.tee 2
            call $via_images_deferred_from_encoded_data_642
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            local.get 2
            call $fn_910
            i32.eqz
            br_if 0 (;@4;)
            i32.const 909144
            br 1 (;@3;)
          end
          block  ;; label = @4
            f32.const 0x1.428f5cp-1 (;=0.63;)
            f32.const 0x1.5c28f6p-2 (;=0.34;)
            f32.const 0x1.3d70a4p-2 (;=0.31;)
            f32.const 0x1.30a3d8p-1 (;=0.595;)
            f32.const 0x1.3d70a4p-3 (;=0.155;)
            f32.const 0x1.1eb852p-4 (;=0.07;)
            f32.const 0x1.40346ep-2 (;=0.3127;)
            f32.const 0x1.50e56p-2 (;=0.329;)
            local.get 0
            i32.const 12
            i32.add
            local.tee 2
            call $via_images_deferred_from_encoded_data_642
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            local.get 2
            call $fn_910
            i32.eqz
            br_if 0 (;@4;)
            i32.const 909184
            br 1 (;@3;)
          end
          block  ;; label = @4
            f32.const 0x1.5cac08p-1 (;=0.681;)
            f32.const 0x1.46a7fp-2 (;=0.319;)
            f32.const 0x1.f1a9fcp-3 (;=0.243;)
            f32.const 0x1.624dd2p-1 (;=0.692;)
            f32.const 0x1.28f5c2p-3 (;=0.145;)
            f32.const 0x1.916872p-5 (;=0.049;)
            f32.const 0x1.3d70a4p-2 (;=0.31;)
            f32.const 0x1.439582p-2 (;=0.316;)
            local.get 0
            i32.const 12
            i32.add
            local.tee 2
            call $via_images_deferred_from_encoded_data_642
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            local.get 2
            call $fn_910
            i32.eqz
            br_if 0 (;@4;)
            i32.const 909224
            br 1 (;@3;)
          end
          block  ;; label = @4
            f32.const 0x1.6a7efap-1 (;=0.708;)
            f32.const 0x1.2b020cp-2 (;=0.292;)
            f32.const 0x1.5c28f6p-3 (;=0.17;)
            f32.const 0x1.981062p-1 (;=0.797;)
            f32.const 0x1.0c49bap-3 (;=0.131;)
            f32.const 0x1.78d4fep-5 (;=0.046;)
            f32.const 0x1.40346ep-2 (;=0.3127;)
            f32.const 0x1.50e56p-2 (;=0.329;)
            local.get 0
            i32.const 12
            i32.add
            local.tee 2
            call $via_images_deferred_from_encoded_data_642
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            local.get 2
            call $fn_910
            i32.eqz
            br_if 0 (;@4;)
            i32.const 909264
            br 1 (;@3;)
          end
          block  ;; label = @4
            f32.const 0x1p+0 (;=1;)
            f32.const 0x0p+0 (;=0;)
            f32.const 0x0p+0 (;=0;)
            f32.const 0x1p+0 (;=1;)
            f32.const 0x0p+0 (;=0;)
            f32.const 0x0p+0 (;=0;)
            f32.const 0x1.555556p-2 (;=0.333333;)
            f32.const 0x1.555556p-2 (;=0.333333;)
            local.get 0
            i32.const 12
            i32.add
            local.tee 2
            call $via_images_deferred_from_encoded_data_642
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            local.get 2
            call $fn_910
            i32.eqz
            br_if 0 (;@4;)
            i32.const 909304
            br 1 (;@3;)
          end
          block  ;; label = @4
            f32.const 0x1.5c28f6p-1 (;=0.68;)
            f32.const 0x1.47ae14p-2 (;=0.32;)
            f32.const 0x1.0f5c28p-2 (;=0.265;)
            f32.const 0x1.6147aep-1 (;=0.69;)
            f32.const 0x1.333334p-3 (;=0.15;)
            f32.const 0x1.eb851ep-5 (;=0.06;)
            f32.const 0x1.418938p-2 (;=0.314;)
            f32.const 0x1.676c8cp-2 (;=0.351;)
            local.get 0
            i32.const 12
            i32.add
            local.tee 2
            call $via_images_deferred_from_encoded_data_642
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            local.get 2
            call $fn_910
            i32.eqz
            br_if 0 (;@4;)
            i32.const 909344
            br 1 (;@3;)
          end
          block  ;; label = @4
            f32.const 0x1.5c28f6p-1 (;=0.68;)
            f32.const 0x1.47ae14p-2 (;=0.32;)
            f32.const 0x1.0f5c28p-2 (;=0.265;)
            f32.const 0x1.6147aep-1 (;=0.69;)
            f32.const 0x1.333334p-3 (;=0.15;)
            f32.const 0x1.eb851ep-5 (;=0.06;)
            f32.const 0x1.40346ep-2 (;=0.3127;)
            f32.const 0x1.50e56p-2 (;=0.329;)
            local.get 0
            i32.const 12
            i32.add
            local.tee 2
            call $via_images_deferred_from_encoded_data_642
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            local.get 2
            call $fn_910
            i32.eqz
            br_if 0 (;@4;)
            i32.const 909384
            br 1 (;@3;)
          end
          i32.const 0
          local.set 2
          f32.const 0x1.428f5cp-1 (;=0.63;)
          f32.const 0x1.5c28f6p-2 (;=0.34;)
          f32.const 0x1.2e147ap-2 (;=0.295;)
          f32.const 0x1.35c29p-1 (;=0.605;)
          f32.const 0x1.3d70a4p-3 (;=0.155;)
          f32.const 0x1.3b645ap-4 (;=0.077;)
          f32.const 0x1.40346ep-2 (;=0.3127;)
          f32.const 0x1.50e56p-2 (;=0.329;)
          local.get 0
          i32.const 12
          i32.add
          local.tee 5
          call $via_images_deferred_from_encoded_data_642
          i32.eqz
          br_if 1 (;@2;)
          local.get 3
          local.get 5
          call $fn_910
          i32.eqz
          br_if 1 (;@2;)
          i32.const 909424
        end
        i32.load8_u
        i32.store8 offset=15
        i32.const 1
        local.set 2
      end
      local.get 0
      i32.const 48
      i32.add
      global.set 0
      local.get 1
      local.get 4
      i32.load8_u offset=15
      i32.const 2
      local.get 2
      select
      i32.store8 offset=936
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2482
  ;; Direct callers in the API: pencil_image_filter_make_color_filter
  (func $fn_2482 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.load
        local.set 1
        local.get 2
        i32.const 0
        i32.store
        local.get 0
        local.get 1
        i32.store
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 2
        i32.load
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 5
        i32.const 28
        i32.add
        local.get 4
        i32.load
        i32.load offset=32
        call_indirect (type 3)
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load
        local.set 4
        local.get 5
        local.get 5
        i32.load offset=28
        i32.store offset=20
        local.get 5
        i32.const 24
        i32.add
        local.get 4
        local.get 5
        i32.const 20
        i32.add
        call $fn_1386
        local.get 5
        i32.load offset=24
        local.set 6
        local.get 5
        i32.const 0
        i32.store offset=24
        local.get 1
        i32.load
        local.set 4
        local.get 1
        local.get 6
        i32.store
        block  ;; label = @3
          local.get 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 4
            local.get 4
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 5
          i32.load offset=24
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          local.get 4
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        block  ;; label = @3
          local.get 5
          i32.load offset=20
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          local.get 4
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 2
        i32.load
        local.tee 4
        i32.load offset=24
        i32.const 0
        i32.le_s
        if  ;; label = @3
          unreachable
        end
        local.get 4
        i32.load offset=8
        i32.load
        local.tee 6
        if  ;; label = @3
          local.get 6
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 2
        i32.load
        local.set 4
        local.get 2
        local.get 6
        i32.store
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 4
        local.get 4
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 1
      i32.load
      local.set 4
      local.get 2
      i32.load
      local.set 6
      local.get 2
      i32.const 0
      i32.store
      local.get 0
      local.get 6
      i32.store
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      i32.const 48
      call $allocate_or_abort_207
      local.get 1
      i32.const 0
      i32.store
      local.get 5
      local.get 6
      i32.store offset=16
      local.get 5
      i32.const 0
      i32.store16 offset=14
      local.get 5
      i32.const 0
      i32.store16 offset=28 align=1
      local.get 5
      i32.const 16
      i32.add
      i32.const 1
      local.get 5
      i32.const 14
      i32.add
      call $fn_582
      local.tee 1
      local.get 4
      i32.store offset=40
      local.get 1
      i32.const 940860
      i32.store
      local.get 0
      local.get 1
      i32.store
      local.get 5
      i32.load offset=16
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 3
      i32.load8_u offset=16
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.set 1
      local.get 0
      i32.const 0
      i32.store
      local.get 5
      local.get 1
      i32.store offset=28
      local.get 5
      i32.const 24
      i32.add
      local.get 3
      i32.const 3
      local.get 5
      i32.const 28
      i32.add
      call $fn_784
      block  ;; label = @2
        local.get 5
        i32.load offset=28
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 5
      i32.load offset=24
      local.set 2
      local.get 5
      i32.const 0
      i32.store offset=24
      local.get 0
      i32.load
      local.set 1
      local.get 0
      local.get 2
      i32.store
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 5
      i32.load offset=24
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 5
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 2483
  ;; Direct call path from pencil_surface_image_info
  ;; Initial table slot: 4882
  ;; Direct callers in the API: pencil_surface_image_info
  (func $via_surface_image_info_2483 (type 1) (param i32) (result i32)
    block  ;; label = @1
      i32.const 1853340
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853340
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1853336
      i32.const 129604
      call $fn_1210
      i32.store
      i32.const 1853340
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1853336
    i32.load
    local.get 0
    i32.eq)
  ;; Function 2484
  (func $fn_2484 (type 19) (result i32)
    block  ;; label = @1
      i32.const 1853348
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853348
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1853344
      i32.const 129660
      call $fn_1210
      i32.store
      i32.const 1853348
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1853344
    i32.load)
  ;; Function 2485
  ;; Initial table slot: 3328, 3377, 3481, 3541
  (func $fn_2485 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=40
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 0
    call $fn_1113
    call $free)
  ;; Function 2486
  ;; Initial table slot: 3327, 3376, 3480, 3540
  (func $fn_2486 (type 1) (param i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=40
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 0
    call $fn_1113)
  ;; Function 2487
  ;; Public source: SkShaderBase::appendRootStages(SkStageRec const&, SkMatrix const&) const | src/shaders/SkShaderBase.cpp | match: exact
  (func $fn_2487 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 2
    i64.load offset=32 align=4
    i64.store offset=32
    local.get 3
    local.get 2
    v128.load offset=16 align=4
    v128.store offset=16 align=8
    local.get 3
    local.get 2
    v128.load align=4
    v128.store align=8
    local.get 3
    i32.const 1
    i32.store16 offset=120
    local.get 3
    i64.const 69784829952
    i64.store offset=112
    local.get 3
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=96 align=8
    local.get 3
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=80 align=8
    local.get 3
    i64.const 69784829952
    i64.store offset=72
    local.get 3
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=56 align=8
    local.get 3
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=40 align=8
    local.get 0
    local.get 1
    local.get 3
    local.get 0
    i32.load
    i32.load offset=44
    call_indirect (type 5)
    local.get 3
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 2488
  ;; Public source: SkBlendMode_AppendStages(SkBlendMode, SkRasterPipeline*) | src/core/SkBlendMode.cpp | match: exact
  (func $fn_2488 (type 2) (param i32 i32)
    (local i32)
    i32.const 68
    local.set 2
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
                                                      block  ;; label = @26
                                                        block  ;; label = @27
                                                          block  ;; label = @28
                                                            block  ;; label = @29
                                                              local.get 0
                                                              br_table 27 (;@2;) 28 (;@1;) 0 (;@29;) 26 (;@3;) 1 (;@28;) 2 (;@27;) 3 (;@26;) 4 (;@25;) 5 (;@24;) 6 (;@23;) 7 (;@22;) 8 (;@21;) 9 (;@20;) 10 (;@19;) 11 (;@18;) 12 (;@17;) 13 (;@16;) 14 (;@15;) 15 (;@14;) 16 (;@13;) 17 (;@12;) 18 (;@11;) 19 (;@10;) 20 (;@9;) 21 (;@8;) 22 (;@7;) 23 (;@6;) 24 (;@5;) 25 (;@4;) 26 (;@3;)
                                                            end
                                                            i32.const 1
                                                            local.set 2
                                                            br 26 (;@2;)
                                                          end
                                                          i32.const 63
                                                          local.set 2
                                                          br 25 (;@2;)
                                                        end
                                                        i32.const 65
                                                        local.set 2
                                                        br 24 (;@2;)
                                                      end
                                                      i32.const 61
                                                      local.set 2
                                                      br 23 (;@2;)
                                                    end
                                                    i32.const 66
                                                    local.set 2
                                                    br 22 (;@2;)
                                                  end
                                                  i32.const 62
                                                  local.set 2
                                                  br 21 (;@2;)
                                                end
                                                i32.const 64
                                                local.set 2
                                                br 20 (;@2;)
                                              end
                                              i32.const 60
                                              local.set 2
                                              br 19 (;@2;)
                                            end
                                            i32.const 73
                                            local.set 2
                                            br 18 (;@2;)
                                          end
                                          i32.const 71
                                          local.set 2
                                          br 17 (;@2;)
                                        end
                                        i32.const 69
                                        local.set 2
                                        br 16 (;@2;)
                                      end
                                      i32.const 72
                                      local.set 2
                                      br 15 (;@2;)
                                    end
                                    i32.const 79
                                    local.set 2
                                    br 14 (;@2;)
                                  end
                                  i32.const 74
                                  local.set 2
                                  br 13 (;@2;)
                                end
                                i32.const 78
                                local.set 2
                                br 12 (;@2;)
                              end
                              i32.const 174
                              local.set 2
                              br 11 (;@2;)
                            end
                            i32.const 173
                            local.set 2
                            br 10 (;@2;)
                          end
                          i32.const 77
                          local.set 2
                          br 9 (;@2;)
                        end
                        i32.const 175
                        local.set 2
                        br 8 (;@2;)
                      end
                      i32.const 75
                      local.set 2
                      br 7 (;@2;)
                    end
                    i32.const 76
                    local.set 2
                    br 6 (;@2;)
                  end
                  i32.const 70
                  local.set 2
                  br 5 (;@2;)
                end
                i32.const 176
                local.set 2
                br 4 (;@2;)
              end
              i32.const 177
              local.set 2
              br 3 (;@2;)
            end
            i32.const 178
            local.set 2
            br 2 (;@2;)
          end
          i32.const 179
          local.set 2
          br 1 (;@2;)
        end
        i32.const 67
        local.set 2
      end
      local.get 1
      local.get 2
      i32.const 0
      call $via_image_encode_to_bytes_227
    end)
  ;; Function 2489
  ;; Public source: SkBlendMode_ShouldPreScaleCoverage(SkBlendMode, bool) | src/core/SkBlendMode.cpp | match: likely
  (func $fn_2489 (type 3) (param i32 i32) (result i32)
    block  ;; label = @1
      block (result i32)  ;; label = @2
        local.get 0
        i32.const 12
        i32.le_u
        if  ;; label = @3
          i32.const 1
          local.get 0
          i32.shl
          local.tee 0
          i32.const 2824
          i32.and
          br_if 2 (;@1;)
          i32.const 1
          local.get 0
          i32.const 4116
          i32.and
          br_if 1 (;@2;)
          drop
        end
        i32.const 0
      end
      return
    end
    local.get 1
    i32.const 1
    i32.xor)
  ;; Function 2490
  ;; Public source: skcms_Matrix3x3_concat | modules/skcms/skcms.cc | match: exact
  (func $fn_2490 (type 4) (param i32 i32 i32)
    (local f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32)
    local.get 0
    local.get 1
    f32.load
    local.tee 3
    local.get 2
    f32.load
    local.tee 6
    f32.mul
    local.get 1
    f32.load offset=4
    local.tee 4
    local.get 2
    f32.load offset=12
    local.tee 7
    f32.mul
    f32.add
    local.get 1
    f32.load offset=8
    local.tee 5
    local.get 2
    f32.load offset=24
    local.tee 8
    f32.mul
    f32.add
    f32.store
    local.get 0
    local.get 3
    local.get 2
    f32.load offset=4
    local.tee 9
    f32.mul
    local.get 4
    local.get 2
    f32.load offset=16
    local.tee 10
    f32.mul
    f32.add
    local.get 5
    local.get 2
    f32.load offset=28
    local.tee 11
    f32.mul
    f32.add
    f32.store offset=4
    local.get 0
    local.get 3
    local.get 2
    f32.load offset=8
    local.tee 3
    f32.mul
    local.get 4
    local.get 2
    f32.load offset=20
    local.tee 4
    f32.mul
    f32.add
    local.get 5
    local.get 2
    f32.load offset=32
    local.tee 5
    f32.mul
    f32.add
    f32.store offset=8
    local.get 0
    local.get 3
    local.get 1
    f32.load offset=12
    local.tee 12
    f32.mul
    local.get 4
    local.get 1
    f32.load offset=16
    local.tee 13
    f32.mul
    f32.add
    local.get 5
    local.get 1
    f32.load offset=20
    local.tee 14
    f32.mul
    f32.add
    f32.store offset=20
    local.get 0
    local.get 12
    local.get 9
    f32.mul
    local.get 13
    local.get 10
    f32.mul
    f32.add
    local.get 14
    local.get 11
    f32.mul
    f32.add
    f32.store offset=16
    local.get 0
    local.get 12
    local.get 6
    f32.mul
    local.get 13
    local.get 7
    f32.mul
    f32.add
    local.get 14
    local.get 8
    f32.mul
    f32.add
    f32.store offset=12
    local.get 0
    local.get 3
    local.get 1
    f32.load offset=24
    local.tee 3
    f32.mul
    local.get 4
    local.get 1
    f32.load offset=28
    local.tee 4
    f32.mul
    f32.add
    local.get 5
    local.get 1
    f32.load offset=32
    local.tee 5
    f32.mul
    f32.add
    f32.store offset=32
    local.get 0
    local.get 3
    local.get 9
    f32.mul
    local.get 4
    local.get 10
    f32.mul
    f32.add
    local.get 5
    local.get 11
    f32.mul
    f32.add
    f32.store offset=28
    local.get 0
    local.get 3
    local.get 6
    f32.mul
    local.get 4
    local.get 7
    f32.mul
    f32.add
    local.get 5
    local.get 8
    f32.mul
    f32.add
    f32.store offset=24)
  ;; Function 2491
  (func $fn_2491 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 f32 f32)
    global.get 0
    i32.const 192
    i32.sub
    local.tee 5
    global.set 0
    local.get 1
    i32.load
    local.tee 6
    i32.load offset=8
    local.set 7
    local.get 6
    i32.load offset=16
    local.set 8
    local.get 6
    i32.load offset=12
    local.set 9
    local.get 6
    i32.load offset=20
    local.set 6
    local.get 5
    i64.const 0
    i64.store offset=168 align=4
    local.get 5
    local.get 6
    local.get 9
    i32.sub
    f32.convert_i32_s
    local.tee 10
    f32.store offset=180
    local.get 5
    local.get 8
    local.get 7
    i32.sub
    f32.convert_i32_s
    local.tee 11
    f32.store offset=176
    local.get 5
    i64.const 69784829952
    i64.store offset=160
    local.get 5
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=144
    local.get 5
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=128
    local.get 5
    i64.const 69784829952
    i64.store offset=112
    local.get 5
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=96
    local.get 5
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=80
    local.get 1
    i32.const 36
    i32.add
    local.set 6
    local.get 1
    i32.load offset=72
    local.tee 7
    i32.const 128
    i32.and
    if  ;; label = @1
      local.get 1
      local.get 6
      call $fn_252
      local.tee 7
      i32.store offset=72
    end
    block  ;; label = @1
      local.get 7
      i32.const 16
      i32.and
      i32.const 1
      local.get 4
      i32.const 16
      i32.and
      local.tee 7
      select
      if  ;; label = @2
        local.get 5
        i32.const 908668
        i64.load align=4
        i64.store offset=160
        local.get 5
        i32.const 908652
        v128.load align=4
        v128.store offset=144
        local.get 5
        i32.const 908636
        v128.load align=4
        v128.store offset=128
        local.get 5
        local.get 6
        v128.load offset=24 align=4
        v128.store offset=104 align=8
        local.get 5
        local.get 6
        v128.load offset=8 align=4
        v128.store offset=88 align=8
        local.get 5
        local.get 6
        i64.load align=4
        i64.store offset=80
        br 1 (;@1;)
      end
      local.get 5
      local.get 10
      f32.const 0x1p-1 (;=0.5;)
      f32.mul
      f32.store offset=76
      local.get 5
      local.get 11
      f32.const 0x1p-1 (;=0.5;)
      f32.mul
      f32.store offset=72
      local.get 5
      local.get 5
      i64.load offset=72 align=4
      i64.store offset=16
      local.get 6
      local.get 5
      i32.const 16
      i32.add
      local.get 5
      i32.const 128
      i32.add
      local.get 5
      i32.const 80
      i32.add
      call $fn_5198
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=32
          local.tee 6
          i32.const 3
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          i32.const 24
          i32.and
          i32.const 8
          i32.ne
          br_if 0 (;@3;)
          local.get 5
          i32.const 80
          i32.add
          local.tee 8
          f32.const -0x1p+0 (;=-1;)
          f32.const -0x1p+0 (;=-1;)
          call $fn_867
          drop
          local.get 5
          local.get 1
          i32.load
          local.tee 4
          v128.load64_zero offset=8 align=4
          v128.const i32x4 0x80000002 0x80000002 0x80000002 0x80000002
          i32x4.max_s
          local.get 4
          v128.load64_zero offset=16 align=4
          v128.const i32x4 0x7ffffffe 0x7ffffffe 0x7ffffffe 0x7ffffffe
          i32x4.min_s
          i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
          v128.const i32x4 0xffffffff 0xffffffff 0x00000001 0x00000001
          i32x4.add
          v128.store offset=48
          local.get 5
          i32.const 32
          i32.add
          local.get 4
          local.get 5
          i32.const 48
          i32.add
          local.tee 9
          local.get 4
          i32.load
          i32.load offset=40
          call_indirect (type 4)
          i32.const 0
          local.set 6
          local.get 9
          local.get 5
          i32.load offset=32
          local.tee 4
          i32.const 0
          local.get 3
          local.get 8
          i32.const 1
          local.get 4
          i32.load
          i32.load offset=24
          call_indirect (type 11)
          local.get 5
          i32.load offset=48
          local.set 3
          local.get 5
          i32.const 0
          i32.store offset=48
          local.get 0
          local.get 3
          i32.store
          local.get 5
          i32.load offset=32
          local.tee 3
          i32.eqz
          br_if 1 (;@2;)
          local.get 3
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 1 (;@2;)
          local.get 3
          local.get 3
          i32.load
          i32.load offset=8
          call_indirect (type 0)
          br 1 (;@2;)
        end
        local.get 5
        i32.const 48
        i32.add
        local.get 1
        i32.load
        local.tee 8
        local.get 6
        i32.const 0
        local.get 4
        i32.const 17
        i32.and
        i32.const 1
        i32.eq
        select
        local.tee 6
        local.get 3
        local.get 5
        i32.const 80
        i32.add
        local.get 4
        i32.const 8
        i32.and
        local.tee 3
        i32.const 3
        i32.shr_u
        local.get 8
        i32.load
        i32.load offset=24
        call_indirect (type 11)
        local.get 0
        local.get 5
        i32.load offset=48
        i32.store
        local.get 3
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 2
      i32.load offset=312
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 16
      i32.const 12
      local.get 6
      select
      i32.add
      local.tee 2
      local.get 2
      i32.load
      i32.const 1
      i32.add
      i32.store
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 7
          i32.eqz
          br_if 0 (;@3;)
          i32.const 514
          call $fn_755
          local.tee 2
          if  ;; label = @4
            local.get 2
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 5
          local.get 2
          i32.store offset=48
          local.get 5
          i32.const 52
          i32.add
          local.get 2
          call $fn_361
          call $fn_964
          local.get 5
          i32.load offset=48
          local.tee 4
          i32.load offset=52
          local.set 2
          local.get 4
          i32.load offset=48
          local.set 3
          local.get 5
          i32.const 0
          i32.store offset=64
          local.get 5
          i64.const 0
          i64.store offset=56 align=4
          local.get 2
          local.get 3
          i32.ne
          if  ;; label = @4
            local.get 2
            local.get 3
            i32.sub
            local.tee 2
            i32.const 4
            i32.shr_s
            local.tee 6
            i32.const 1073741824
            i32.ge_u
            br_if 3 (;@1;)
            local.get 5
            local.get 2
            i32.const 2
            i32.shr_s
            local.tee 2
            call $allocate_or_abort_207
            local.tee 3
            i32.store offset=56
            local.get 5
            local.get 3
            local.get 6
            i32.const 2
            i32.shl
            i32.add
            i32.store offset=64
            local.get 2
            if  ;; label = @5
              local.get 3
              i32.const 0
              local.get 2
              memory.fill
            end
            local.get 5
            local.get 2
            local.get 3
            i32.add
            i32.store offset=60
          end
          local.get 0
          i32.load
          local.set 2
          local.get 0
          i32.const 0
          i32.store
          local.get 5
          i32.const 5
          i32.store offset=36
          local.get 5
          i32.const 62362
          i32.store offset=32
          local.get 5
          local.get 5
          i64.load offset=32 align=4
          i64.store offset=8
          block  ;; label = @4
            block  ;; label = @5
              local.get 4
              local.get 5
              i32.const 8
              i32.add
              call $fn_719
              local.tee 3
              if  ;; label = @6
                local.get 5
                i32.load offset=56
                local.get 3
                i32.load offset=12
                i32.const 2
                i32.shl
                i32.add
                local.tee 3
                i32.load
                local.set 6
                local.get 3
                local.get 2
                i32.store
                local.get 6
                i32.eqz
                br_if 2 (;@4;)
                local.get 6
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.eq
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
              local.get 2
              i32.eqz
              br_if 1 (;@4;)
              local.get 2
              local.tee 6
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 1 (;@4;)
            end
            local.get 6
            local.get 6
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 5
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=32 align=8
          local.get 5
          i32.const 80
          i32.add
          local.get 5
          i32.const 32
          i32.add
          local.get 5
          i32.const 168
          i32.add
          call $fn_259
          drop
          local.get 5
          i32.const 11
          i32.store offset=188
          local.get 5
          i32.const 37083
          i32.store offset=184
          local.get 5
          local.get 5
          i64.load offset=184 align=4
          i64.store
          block  ;; label = @4
            local.get 5
            i32.load offset=48
            local.get 5
            call $fn_529
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.load offset=12
            local.tee 3
            i32.const 11
            i32.ge_u
            if  ;; label = @5
              unreachable
            end
            local.get 2
            i32.load offset=16
            local.get 3
            i32.const 2
            i32.shl
            i32.const 361280
            i32.add
            i32.load
            i32.mul
            i32.const 16
            i32.ne
            br_if 0 (;@4;)
            local.get 5
            i32.const 48
            i32.add
            call $fn_528
            local.get 2
            i32.load offset=8
            i32.add
            local.get 5
            v128.load offset=32 align=8
            v128.store align=1
          end
          local.get 5
          i32.const 32
          i32.add
          local.get 5
          i32.const 48
          i32.add
          call $fn_965
          local.get 5
          i32.load offset=32
          local.set 3
          local.get 5
          i32.const 0
          i32.store offset=32
          local.get 0
          i32.load
          local.set 2
          local.get 0
          local.get 3
          i32.store
          block  ;; label = @4
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 2
              local.get 2
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 5
            i32.load offset=32
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            local.get 2
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 5
          i32.load offset=56
          local.tee 2
          if  ;; label = @4
            local.get 2
            local.tee 4
            local.get 5
            i32.load offset=60
            local.tee 6
            i32.ne
            if  ;; label = @5
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 6
                  i32.const 4
                  i32.sub
                  local.tee 6
                  i32.load
                  local.tee 3
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 3
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 3
                  local.get 3
                  i32.load
                  i32.load offset=8
                  call_indirect (type 0)
                end
                local.get 2
                local.get 6
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 5
              i32.load offset=56
              local.set 4
            end
            local.get 5
            local.get 2
            i32.store offset=60
            local.get 5
            i32.load offset=64
            drop
            local.get 4
            call $free
          end
          block  ;; label = @4
            local.get 5
            i32.load offset=52
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            i32.load offset=4
            local.tee 3
            if  ;; label = @5
              local.get 2
              i32.load offset=12
              local.get 2
              i32.load offset=8
              local.get 3
              call_indirect (type 2)
            end
            local.get 2
            call $free
          end
          block  ;; label = @4
            local.get 5
            i32.load offset=48
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            local.get 2
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 0
          i32.load
          local.tee 2
          i32.eqz
          br_if 1 (;@2;)
          local.get 5
          i32.const 48
          i32.add
          local.get 2
          local.get 5
          i32.const 128
          i32.add
          call $fn_701
          local.get 5
          i32.load offset=48
          local.set 3
          local.get 5
          i32.const 0
          i32.store offset=48
          local.get 0
          local.get 3
          i32.store
          local.get 2
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 2
            local.get 2
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 5
          i32.load offset=48
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 0
        i32.load
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=76
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
        local.get 5
        local.get 1
        i32.store offset=28
        local.get 5
        i32.const 48
        i32.add
        local.get 2
        local.get 5
        i32.const 28
        i32.add
        call $fn_3621
        local.get 5
        i32.load offset=48
        local.set 1
        local.get 5
        i32.const 0
        i32.store offset=48
        local.get 0
        local.get 1
        i32.store
        local.get 2
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        block  ;; label = @3
          local.get 5
          i32.load offset=48
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          local.get 0
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 5
        i32.load offset=28
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 5
      i32.const 192
      i32.add
      global.set 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 2492
  ;; Public source: skif::FilterResult::draw(skif::Context const&, SkDevice*, bool, SkBlender const*) const | src/core/SkImageFilterTypes.cpp | match: likely
  (func $fn_2492 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 i64 i64 v128)
    global.get 0
    i32.const 288
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 4
          if  ;; label = @4
            local.get 4
            call $fn_5092
            local.set 6
            local.get 0
            i32.load
            br_if 1 (;@3;)
            local.get 6
            i32.eqz
            br_if 3 (;@1;)
            local.get 5
            i32.const 160
            i32.add
            local.tee 0
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store align=4
            local.get 0
            i32.const 0
            i32.store offset=48
            local.get 0
            i64.const 4647714815446351872
            i64.store offset=40 align=4
            local.get 0
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=16 align=4
            local.get 0
            i64.const 4575657221408423936
            i64.store offset=32 align=4
            local.get 0
            local.tee 1
            i32.const 361712
            i32.const 0
            call $fn_686
            local.get 4
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
            local.get 5
            local.get 4
            i32.store offset=284
            local.get 0
            local.get 5
            i32.const 284
            i32.add
            call $fn_1499
            block  ;; label = @5
              local.get 5
              i32.load offset=284
              local.tee 0
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 0
              local.get 0
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 2
            local.get 1
            local.get 2
            i32.load
            i32.load offset=124
            call_indirect (type 2)
            local.get 1
            call $fn_249
            drop
            br 3 (;@1;)
          end
          local.get 0
          i32.load
          i32.eqz
          br_if 2 (;@1;)
          i32.const 1
          br 1 (;@2;)
        end
        i32.const 2
        i32.const 1
        local.get 6
        select
      end
      local.set 9
      local.get 5
      i32.const 160
      i32.add
      local.tee 7
      local.get 2
      local.get 2
      i32.load
      i32.load offset=16
      call_indirect (type 2)
      local.get 0
      local.get 2
      i32.const 236
      i32.add
      local.tee 10
      local.get 7
      local.get 9
      call $fn_1345
      local.tee 9
      i32.const 4
      i32.and
      local.tee 11
      if  ;; label = @2
        local.get 6
        if  ;; label = @3
          local.get 5
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=264 align=8
          local.get 5
          local.get 10
          i64.load offset=32 align=4
          i64.store offset=192
          local.get 5
          local.get 10
          v128.load offset=16 align=4
          v128.store offset=176 align=8
          local.get 5
          local.get 10
          v128.load align=4
          v128.store offset=160 align=8
          local.get 5
          i32.const 32
          i32.add
          local.get 2
          local.get 2
          i32.load
          i32.load offset=16
          call_indirect (type 2)
          local.get 5
          local.get 5
          v128.load offset=32 align=4
          v128.store offset=80 align=8
          local.get 7
          local.get 5
          i32.const 80
          i32.add
          local.get 5
          i32.const 264
          i32.add
          call $fn_2031
          i32.eqz
          br_if 2 (;@1;)
          local.get 5
          local.get 5
          v128.load offset=264 align=8
          v128.store offset=8 align=8
          local.get 7
          local.get 0
          local.get 1
          local.get 5
          i32.const 8
          i32.add
          i32.const 0
          call $fn_1506
          local.get 7
          local.get 1
          local.get 2
          local.get 3
          local.get 4
          call $fn_2492
          block  ;; label = @4
            local.get 5
            i32.load offset=236
            local.tee 0
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            local.get 0
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 5
          i32.load offset=160
          local.tee 0
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 2 (;@1;)
          local.get 0
          local.get 0
          i32.load
          i32.load offset=8
          call_indirect (type 0)
          br 2 (;@1;)
        end
        local.get 3
        if  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load offset=20
          call_indirect (type 0)
        end
        local.get 5
        local.get 0
        v128.load offset=80 align=4
        f32x4.convert_i32x4_s
        v128.store offset=160
        local.get 2
        local.get 5
        i32.const 160
        i32.add
        i32.const 1
        i32.const 1
        local.get 2
        i32.load
        i32.load offset=28
        call_indirect (type 6)
      end
      i32.const 0
      local.set 7
      block  ;; label = @2
        f32.const 0x1p+0 (;=1;)
        local.get 0
        f32.load offset=68
        f32.div
        local.tee 12
        local.get 0
        f32.load offset=60
        f32.mul
        f32.abs
        f32.const 0x1.0624dep-10 (;=0.001;)
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 12
        local.get 0
        f32.load offset=64
        f32.mul
        f32.abs
        f32.const 0x1.0624dep-10 (;=0.001;)
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        block (result i32)  ;; label = @3
          i32.const 0
          f32.const 0x1p+0 (;=1;)
          local.get 12
          local.get 0
          f32.load offset=36
          f32.mul
          f32.sub
          f32.abs
          f32.const 0x1.0624dep-10 (;=0.001;)
          f32.le
          i32.eqz
          br_if 0 (;@3;)
          drop
          i32.const 0
          f32.const 0x0p+0 (;=0;)
          local.get 12
          local.get 0
          f32.load offset=40
          f32.mul
          f32.sub
          f32.abs
          f32.const 0x1.0624dep-10 (;=0.001;)
          f32.le
          i32.eqz
          br_if 0 (;@3;)
          drop
          local.get 0
          f32.load offset=44
          local.get 12
          f32.mul
          local.tee 13
          f64.promote_f32
          f64.const 0x1p-1 (;=0.5;)
          f64.add
          f64.floor
          f32.demote_f64
          local.get 13
          f32.sub
          f32.abs
          f32.const 0x1.0624dep-10 (;=0.001;)
          f32.le
        end
        local.set 8
        f32.const 0x0p+0 (;=0;)
        local.get 12
        local.get 0
        f32.load offset=48
        f32.mul
        f32.sub
        f32.abs
        f32.const 0x1.0624dep-10 (;=0.001;)
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        f32.const 0x1p+0 (;=1;)
        local.get 12
        local.get 0
        f32.load offset=52
        f32.mul
        f32.sub
        f32.abs
        f32.const 0x1.0624dep-10 (;=0.001;)
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 12
        local.get 0
        f32.load offset=56
        f32.mul
        local.tee 12
        f64.promote_f32
        f64.const 0x1p-1 (;=0.5;)
        f64.add
        f64.floor
        f32.demote_f64
        local.get 12
        f32.sub
        f32.abs
        f32.const 0x1.0624dep-10 (;=0.001;)
        f32.le
        i32.eqz
        local.get 8
        i32.eqz
        i32.or
        br_if 0 (;@2;)
        i32.const 0
        local.set 8
        block  ;; label = @3
          local.get 2
          f32.load offset=260
          f32.const 0x1p+0 (;=1;)
          local.get 2
          f32.load offset=268
          f32.div
          local.tee 12
          f32.mul
          f32.abs
          f32.const 0x1.0624dep-10 (;=0.001;)
          f32.le
          i32.eqz
          br_if 0 (;@3;)
          local.get 12
          local.get 2
          f32.load offset=264
          f32.mul
          f32.abs
          f32.const 0x1.0624dep-10 (;=0.001;)
          f32.le
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          f32.load offset=248
          local.set 13
          block (result i32)  ;; label = @4
            i32.const 0
            f32.const 0x1p+0 (;=1;)
            local.get 2
            f32.load offset=236
            local.get 12
            f32.mul
            f32.sub
            f32.abs
            f32.const 0x1.0624dep-10 (;=0.001;)
            f32.le
            i32.eqz
            br_if 0 (;@4;)
            drop
            i32.const 0
            f32.const 0x0p+0 (;=0;)
            local.get 2
            f32.load offset=240
            local.get 12
            f32.mul
            f32.sub
            f32.abs
            f32.const 0x1.0624dep-10 (;=0.001;)
            f32.le
            i32.eqz
            br_if 0 (;@4;)
            drop
            local.get 2
            f32.load offset=244
            local.get 12
            f32.mul
            local.tee 14
            f64.promote_f32
            f64.const 0x1p-1 (;=0.5;)
            f64.add
            f64.floor
            f32.demote_f64
            local.get 14
            f32.sub
            f32.abs
            f32.const 0x1.0624dep-10 (;=0.001;)
            f32.le
          end
          local.set 8
          f32.const 0x0p+0 (;=0;)
          local.get 13
          local.get 12
          f32.mul
          f32.sub
          f32.abs
          f32.const 0x1.0624dep-10 (;=0.001;)
          f32.le
          i32.eqz
          br_if 0 (;@3;)
          f32.const 0x1p+0 (;=1;)
          local.get 2
          f32.load offset=252
          local.get 12
          f32.mul
          f32.sub
          f32.abs
          f32.const 0x1.0624dep-10 (;=0.001;)
          f32.le
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          f32.load offset=256
          local.get 12
          f32.mul
          local.tee 12
          f64.promote_f32
          f64.const 0x1p-1 (;=0.5;)
          f64.add
          f64.floor
          f32.demote_f64
          local.get 12
          f32.sub
          f32.abs
          f32.const 0x1.0624dep-10 (;=0.001;)
          f32.le
          local.set 7
        end
        local.get 7
        local.get 8
        i32.and
        local.set 7
      end
      local.get 5
      local.get 0
      i64.load offset=16 align=4
      i64.store offset=144
      local.get 5
      local.get 0
      i64.load offset=24 align=4
      local.tee 15
      i64.store offset=152
      local.get 5
      local.get 0
      i64.load offset=8 align=4
      local.tee 16
      i64.store offset=136
      block  ;; label = @2
        local.get 16
        i32.wrap_i64
        br_if 0 (;@2;)
        local.get 5
        i32.load8_u offset=140
        br_if 0 (;@2;)
        local.get 5
        f32.load offset=144
        f32.const 0x0p+0 (;=0;)
        f32.ne
        br_if 0 (;@2;)
        local.get 5
        f32.load offset=148
        f32.const 0x0p+0 (;=0;)
        f32.ne
        br_if 0 (;@2;)
        local.get 15
        i32.wrap_i64
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 5
        i32.load offset=156
        local.get 7
        i32.const 1
        i32.xor
        i32.or
        br_if 0 (;@2;)
        local.get 5
        i64.const 0
        i64.store offset=152
        local.get 5
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=136 align=8
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 9
          i32.const 2
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 9
            i32.const 1
            i32.and
            i32.eqz
            local.get 6
            i32.const 1
            i32.xor
            i32.or
            br_if 1 (;@3;)
          end
          local.get 5
          i32.const 160
          i32.add
          local.tee 6
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=4
          local.get 6
          i32.const 0
          i32.store offset=48
          local.get 6
          i64.const 4647714815446351872
          i64.store offset=40 align=4
          local.get 6
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=16 align=4
          local.get 6
          i64.const 4575657221408423936
          i64.store offset=32 align=4
          local.get 6
          local.set 7
          block  ;; label = @4
            block  ;; label = @5
              local.get 3
              br_if 0 (;@5;)
              local.get 4
              br_if 0 (;@5;)
              local.get 6
              i32.const 1
              call $fn_519
              br 1 (;@4;)
            end
            local.get 4
            if  ;; label = @5
              local.get 4
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
            end
            local.get 5
            local.get 4
            i32.store offset=132
            local.get 7
            local.get 5
            i32.const 132
            i32.add
            call $fn_1499
            local.get 5
            i32.load offset=132
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 4
            local.get 4
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 5
          i32.const 128
          i32.add
          local.tee 4
          local.get 0
          local.get 1
          local.get 5
          i32.const 136
          i32.add
          local.get 9
          call $fn_2491
          local.get 7
          local.get 4
          call $fn_436
          block  ;; label = @4
            local.get 5
            i32.load offset=128
            local.tee 0
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            local.get 0
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 2
          local.get 7
          local.get 2
          i32.load
          i32.load offset=124
          call_indirect (type 2)
          local.get 7
          call $fn_249
          drop
          br 1 (;@2;)
        end
        local.get 5
        i32.const 160
        i32.add
        local.tee 6
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=4
        local.get 6
        i32.const 0
        i32.store offset=48
        local.get 6
        i64.const 4647714815446351872
        i64.store offset=40 align=4
        local.get 6
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=16 align=4
        local.get 6
        i64.const 4575657221408423936
        i64.store offset=32 align=4
        local.get 4
        if  ;; label = @3
          local.get 4
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 5
        local.get 4
        i32.store offset=124
        local.get 6
        local.get 5
        i32.const 124
        i32.add
        call $fn_1499
        block  ;; label = @3
          local.get 5
          i32.load offset=124
          local.tee 8
          i32.eqz
          br_if 0 (;@3;)
          local.get 8
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 8
          local.get 8
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 0
        i32.load offset=76
        local.tee 8
        if  ;; label = @3
          local.get 8
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 5
        local.get 8
        i32.store offset=120
        local.get 6
        local.get 5
        i32.const 120
        i32.add
        call $fn_753
        block  ;; label = @3
          local.get 5
          i32.load offset=120
          local.tee 8
          i32.eqz
          br_if 0 (;@3;)
          local.get 8
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 8
          local.get 8
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 5
        i32.const -64
        i32.sub
        local.get 0
        i64.load offset=68 align=4
        i64.store
        local.get 5
        local.get 0
        v128.load offset=52 align=4
        v128.store offset=48 align=8
        local.get 0
        v128.load offset=36 align=4
        local.set 17
        local.get 5
        i64.const 69784829952
        i64.store offset=112
        local.get 5
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=96
        local.get 5
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=80
        local.get 5
        local.get 17
        v128.store offset=32 align=8
        local.get 5
        i32.const 80
        i32.add
        local.get 10
        local.get 5
        i32.const 32
        i32.add
        call $fn_406
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=32
            i32.const 3
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 9
            i32.const 15
            i32.gt_u
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=8
            br_if 0 (;@4;)
            local.get 0
            i32.load8_u offset=12
            br_if 0 (;@4;)
            local.get 0
            f32.load offset=16
            f32.const 0x0p+0 (;=0;)
            f32.ne
            br_if 0 (;@4;)
            local.get 0
            f32.load offset=20
            f32.const 0x0p+0 (;=0;)
            f32.ne
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=24
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=28
            br_if 0 (;@4;)
            block  ;; label = @5
              local.get 3
              br_if 0 (;@5;)
              local.get 4
              br_if 0 (;@5;)
              local.get 6
              i32.const 1
              call $fn_519
            end
            local.get 5
            i32.const 80
            i32.add
            local.tee 1
            f32.const -0x1p+0 (;=-1;)
            f32.const -0x1p+0 (;=-1;)
            call $fn_867
            drop
            local.get 5
            local.get 0
            i32.load
            local.tee 0
            v128.load64_zero offset=8 align=4
            v128.const i32x4 0x80000002 0x80000002 0x80000002 0x80000002
            i32x4.max_s
            local.get 0
            v128.load64_zero offset=16 align=4
            v128.const i32x4 0x7ffffffe 0x7ffffffe 0x7ffffffe 0x7ffffffe
            i32x4.min_s
            i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
            v128.const i32x4 0xffffffff 0xffffffff 0x00000001 0x00000001
            i32x4.add
            v128.store offset=32
            local.get 5
            i32.const 28
            i32.add
            local.get 0
            local.get 5
            i32.const 32
            i32.add
            local.get 0
            i32.load
            i32.load offset=40
            call_indirect (type 4)
            local.get 2
            local.get 5
            i32.load offset=28
            local.get 1
            local.get 5
            i32.const 136
            i32.add
            local.get 6
            local.get 7
            local.get 2
            i32.load
            i32.load offset=224
            call_indirect (type 11)
            local.get 5
            i32.load offset=28
            local.tee 0
            i32.eqz
            br_if 1 (;@3;)
            local.get 0
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 1 (;@3;)
            local.get 0
            local.get 0
            i32.load
            i32.load offset=8
            call_indirect (type 0)
            br 1 (;@3;)
          end
          i32.const 1
          local.set 4
          local.get 6
          local.get 6
          i32.load offset=48
          i32.const 1
          i32.or
          i32.store offset=48
          block  ;; label = @4
            local.get 9
            i32.const 8
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            i32.const 0
            local.set 4
            local.get 1
            i32.load offset=312
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            local.get 1
            i32.load offset=12
            i32.const 1
            i32.add
            i32.store offset=12
          end
          local.get 2
          local.get 0
          i32.load
          local.get 5
          i32.const 80
          i32.add
          local.get 5
          i32.const 136
          i32.add
          local.get 6
          local.get 4
          local.get 2
          i32.load
          i32.load offset=224
          call_indirect (type 11)
        end
        local.get 6
        call $fn_249
        drop
      end
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 11
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 2
      i32.load
      i32.load offset=24
      call_indirect (type 0)
    end
    local.get 5
    i32.const 288
    i32.add
    global.set 0)
  ;; Function 2493
  ;; Public source: read_curves(unsigned char const*, unsigned int, unsigned int, unsigned int, skcms_Curve*) | modules/skcms/skcms.cc | match: exact
  (func $fn_2493 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    local.get 3
    i32.eqz
    local.set 5
    block  ;; label = @1
      local.get 1
      local.get 2
      i32.lt_u
      br_if 0 (;@1;)
      local.get 5
      br_if 0 (;@1;)
      loop  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.get 2
          i32.add
          local.get 1
          local.get 2
          i32.sub
          local.get 4
          local.get 6
          i32.const 5
          i32.shl
          i32.add
          local.get 7
          i32.const 12
          i32.add
          call $fn_1507
          i32.eqz
          br_if 0 (;@3;)
          local.get 7
          i32.load offset=12
          local.tee 5
          i32.const -3
          i32.ge_u
          br_if 0 (;@3;)
          local.get 5
          i32.const 3
          i32.add
          i32.const -4
          i32.and
          i64.extend_i32_u
          local.get 2
          i64.extend_i32_u
          i64.add
          local.tee 8
          i64.const 4294967296
          i64.ge_u
          br_if 0 (;@3;)
          local.get 6
          i32.const 1
          i32.add
          local.tee 6
          local.get 3
          i32.ge_u
          local.set 5
          local.get 1
          local.get 8
          i32.wrap_i64
          local.tee 2
          i32.lt_u
          br_if 2 (;@1;)
          local.get 3
          local.get 6
          i32.gt_u
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      i32.const 0
      local.set 5
    end
    local.get 7
    i32.const 16
    i32.add
    global.set 0
    local.get 5)
  ;; Function 2494
  ;; Public source: (anonymous namespace)::TentPass::blurSegment(int, void const*, int, void*, int)::'lambda'(skvx::Vec<4, unsigned int> const&)::operator()(skvx::Vec<4, unsigned int> const&) const | src/core/SkBlurEngine.cpp | match: close
  (func $fn_2494 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 v128 i64)
    local.get 1
    i32.load offset=8
    local.set 4
    local.get 1
    i32.load
    local.tee 3
    local.get 2
    v128.load
    local.get 3
    v128.load align=4
    i32x4.add
    local.tee 10
    local.get 10
    i8x16.shuffle 4 5 6 7 0 1 2 3 12 13 14 15 0 1 2 3
    i32.const 32
    i64x2.shl
    local.get 10
    local.get 10
    i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
    i64x2.extend_low_i32x4_u
    v128.or
    v128.store
    local.get 1
    i32.load offset=4
    local.tee 3
    local.get 1
    i32.load
    v128.load align=4
    local.get 3
    v128.load align=4
    i32x4.add
    local.tee 10
    local.get 10
    i8x16.shuffle 4 5 6 7 0 1 2 3 12 13 14 15 0 1 2 3
    i32.const 32
    i64x2.shl
    local.get 10
    local.get 10
    i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
    i64x2.extend_low_i32x4_u
    v128.or
    v128.store
    local.get 4
    i64.load32_u offset=20
    local.set 11
    local.get 1
    i32.load offset=12
    i32.load
    local.tee 5
    i32.load
    local.set 6
    local.get 5
    i32.load offset=4
    local.set 7
    local.get 1
    i32.load offset=4
    local.tee 3
    local.get 3
    i32.load offset=8
    local.tee 8
    local.get 5
    i32.load offset=8
    i32.sub
    i64.extend_i32_u
    local.get 3
    i32.load offset=12
    local.tee 9
    local.get 5
    i32.load offset=12
    i32.sub
    i64.extend_i32_u
    i64.const 32
    i64.shl
    i64.or
    i64.store offset=8
    local.get 3
    local.get 3
    i32.load
    local.tee 5
    local.get 6
    i32.sub
    i64.extend_i32_u
    local.get 3
    i32.load offset=4
    local.tee 6
    local.get 7
    i32.sub
    i64.extend_i32_u
    i64.const 32
    i64.shl
    i64.or
    i64.store
    local.get 1
    i32.load offset=12
    i32.load
    local.get 1
    i32.load
    v128.load
    v128.store
    local.get 1
    i32.load offset=12
    local.tee 7
    i32.load
    i32.const 16
    i32.add
    local.tee 3
    local.get 4
    i32.load offset=16
    i32.ge_u
    if  ;; label = @1
      local.get 4
      i32.load offset=12
      local.set 3
    end
    local.get 7
    local.get 3
    i32.store
    local.get 1
    i32.load
    local.tee 3
    local.get 3
    v128.load align=4
    local.get 1
    i32.load offset=16
    i32.load
    v128.load align=4
    i32x4.sub
    local.tee 10
    local.get 10
    i8x16.shuffle 4 5 6 7 0 1 2 3 12 13 14 15 0 1 2 3
    i32.const 32
    i64x2.shl
    local.get 10
    local.get 10
    i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
    i64x2.extend_low_i32x4_u
    v128.or
    v128.store
    local.get 1
    i32.load offset=16
    i32.load
    local.get 2
    v128.load
    v128.store
    local.get 1
    i32.load offset=16
    local.tee 2
    i32.load
    i32.const 16
    i32.add
    local.tee 1
    local.get 4
    i32.load offset=12
    i32.ge_u
    if  ;; label = @1
      local.get 4
      i32.load offset=8
      local.set 1
    end
    local.get 2
    local.get 1
    i32.store
    local.get 0
    local.get 11
    local.get 9
    i64.extend_i32_u
    i64.mul
    i64.const 24
    i64.shr_u
    i32.wrap_i64
    i32.const 65280
    i32.and
    local.get 11
    local.get 8
    i64.extend_i32_u
    i64.mul
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    i32.const 255
    i32.and
    i32.or
    i32.store16 offset=2
    local.get 0
    local.get 11
    local.get 6
    i64.extend_i32_u
    i64.mul
    i64.const 24
    i64.shr_u
    i32.wrap_i64
    i32.const 65280
    i32.and
    local.get 11
    local.get 5
    i64.extend_i32_u
    i64.mul
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    i32.const 255
    i32.and
    i32.or
    i32.store16)
  ;; Function 2495
  ;; Public source: skcms_GetInputChannelCount | modules/skcms/skcms.cc | match: exact
  (func $fn_2495 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.load8_u offset=950
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 0
      i32.load offset=288
      local.tee 1
      i32.const 3
      local.get 1
      select
      local.set 2
    end
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=16
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 132
        i32.add
        local.set 3
        i32.const 0
        local.set 1
        i32.const 1
        local.set 5
        loop  ;; label = @3
          local.get 3
          local.get 1
          i32.const 12
          i32.mul
          i32.add
          i32.load align=1
          i32.const 1129469035
          i32.ne
          if  ;; label = @4
            local.get 4
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            i32.ne
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
        end
        i32.const 0
        br 1 (;@1;)
      end
      i32.const 3
      i32.const 0
      local.get 0
      i32.load8_u offset=948
      local.tee 1
      select
      local.set 5
      local.get 1
      i32.const 1
      i32.xor
    end
    local.set 4
    i32.const 4
    local.set 1
    i32.const -1
    local.set 3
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
                              local.get 0
                              i32.load offset=8
                              local.tee 0
                              i32.const 1129142602
                              i32.le_s
                              if  ;; label = @14
                                local.get 0
                                i32.const 943934545
                                i32.le_s
                                if  ;; label = @15
                                  local.get 0
                                  i32.const 893602897
                                  i32.le_s
                                  if  ;; label = @16
                                    local.get 0
                                    i32.const 843271250
                                    i32.eq
                                    br_if 4 (;@12;)
                                    local.get 0
                                    i32.const 860048466
                                    i32.eq
                                    br_if 3 (;@13;)
                                    local.get 0
                                    i32.const 876825682
                                    i32.eq
                                    br_if 14 (;@2;)
                                    br 15 (;@1;)
                                  end
                                  local.get 0
                                  i32.const 893602898
                                  i32.eq
                                  br_if 4 (;@11;)
                                  local.get 0
                                  i32.const 910380114
                                  i32.eq
                                  br_if 5 (;@10;)
                                  local.get 0
                                  i32.const 927157330
                                  i32.ne
                                  br_if 14 (;@1;)
                                  i32.const 7
                                  local.set 1
                                  br 13 (;@2;)
                                end
                                local.get 0
                                i32.const 1111706705
                                i32.le_s
                                if  ;; label = @15
                                  local.get 0
                                  i32.const 943934546
                                  i32.eq
                                  br_if 6 (;@9;)
                                  local.get 0
                                  i32.const 960711762
                                  i32.eq
                                  br_if 7 (;@8;)
                                  local.get 0
                                  i32.const 1094929490
                                  i32.ne
                                  br_if 14 (;@1;)
                                  i32.const 10
                                  local.set 1
                                  br 13 (;@2;)
                                end
                                local.get 0
                                i32.const 1111706706
                                i32.eq
                                br_if 7 (;@7;)
                                local.get 0
                                i32.const 1128483922
                                i32.eq
                                br_if 8 (;@6;)
                                local.get 0
                                i32.const 1129142560
                                i32.eq
                                br_if 1 (;@13;)
                                br 13 (;@1;)
                              end
                              local.get 0
                              i32.const 1213421087
                              i32.le_s
                              if  ;; label = @14
                                local.get 0
                                i32.const 1178815569
                                i32.le_s
                                if  ;; label = @15
                                  local.get 0
                                  i32.const 1129142603
                                  i32.eq
                                  br_if 13 (;@2;)
                                  local.get 0
                                  i32.const 1145261138
                                  i32.eq
                                  br_if 10 (;@5;)
                                  local.get 0
                                  i32.const 1162038354
                                  i32.ne
                                  br_if 14 (;@1;)
                                  i32.const 14
                                  local.set 1
                                  br 13 (;@2;)
                                end
                                local.get 0
                                i32.const 1178815570
                                i32.eq
                                br_if 10 (;@4;)
                                local.get 0
                                i32.const 1196573017
                                i32.eq
                                br_if 11 (;@3;)
                                local.get 0
                                i32.const 1212961568
                                i32.eq
                                br_if 1 (;@13;)
                                br 13 (;@1;)
                              end
                              local.get 0
                              i32.const 1380401695
                              i32.le_s
                              if  ;; label = @14
                                local.get 0
                                i32.const 1213421088
                                i32.eq
                                br_if 1 (;@13;)
                                local.get 0
                                i32.const 1281450528
                                i32.eq
                                br_if 1 (;@13;)
                                local.get 0
                                i32.const 1282766368
                                i32.eq
                                br_if 1 (;@13;)
                                br 13 (;@1;)
                              end
                              local.get 0
                              i32.const 1497588337
                              i32.le_s
                              if  ;; label = @14
                                local.get 0
                                i32.const 1380401696
                                i32.eq
                                br_if 1 (;@13;)
                                local.get 0
                                i32.const 1482250784
                                i32.eq
                                br_if 1 (;@13;)
                                br 13 (;@1;)
                              end
                              local.get 0
                              i32.const 1497588338
                              i32.eq
                              br_if 0 (;@13;)
                              local.get 0
                              i32.const 1501067552
                              i32.ne
                              br_if 12 (;@1;)
                            end
                            i32.const 3
                            local.set 1
                            br 10 (;@2;)
                          end
                          i32.const 2
                          local.set 1
                          br 9 (;@2;)
                        end
                        i32.const 5
                        local.set 1
                        br 8 (;@2;)
                      end
                      i32.const 6
                      local.set 1
                      br 7 (;@2;)
                    end
                    i32.const 8
                    local.set 1
                    br 6 (;@2;)
                  end
                  i32.const 9
                  local.set 1
                  br 5 (;@2;)
                end
                i32.const 11
                local.set 1
                br 4 (;@2;)
              end
              i32.const 12
              local.set 1
              br 3 (;@2;)
            end
            i32.const 13
            local.set 1
            br 2 (;@2;)
          end
          i32.const 15
          local.set 1
          br 1 (;@2;)
        end
        i32.const 1
        local.set 1
      end
      local.get 1
      local.get 2
      i32.ne
      local.get 2
      i32.const 0
      i32.gt_s
      i32.and
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      local.get 1
      local.get 1
      local.get 5
      i32.ne
      select
      local.get 4
      select
      local.set 3
    end
    local.get 3)
  ;; Function 2496
  ;; Public source: (anonymous namespace)::ThreeBoxApproxPass::blurSegment(int, void const*, int, void*, int)::'lambda'(skvx::Vec<4, unsigned int> const&)::operator()(skvx::Vec<4, unsigned int> const&) const | src/core/SkBlurEngine.cpp | match: close
  (func $fn_2496 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 v128 i64)
    local.get 1
    i32.load offset=12
    local.set 4
    local.get 1
    i32.load
    local.tee 3
    local.get 2
    v128.load
    local.get 3
    v128.load align=4
    i32x4.add
    local.tee 10
    local.get 10
    i8x16.shuffle 4 5 6 7 0 1 2 3 12 13 14 15 0 1 2 3
    i32.const 32
    i64x2.shl
    local.get 10
    local.get 10
    i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
    i64x2.extend_low_i32x4_u
    v128.or
    v128.store
    local.get 1
    i32.load offset=4
    local.tee 3
    local.get 1
    i32.load
    v128.load align=4
    local.get 3
    v128.load align=4
    i32x4.add
    local.tee 10
    local.get 10
    i8x16.shuffle 4 5 6 7 0 1 2 3 12 13 14 15 0 1 2 3
    i32.const 32
    i64x2.shl
    local.get 10
    local.get 10
    i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
    i64x2.extend_low_i32x4_u
    v128.or
    v128.store
    local.get 1
    i32.load offset=8
    local.tee 3
    local.get 1
    i32.load offset=4
    v128.load align=4
    local.get 3
    v128.load align=4
    i32x4.add
    local.tee 10
    local.get 10
    i8x16.shuffle 4 5 6 7 0 1 2 3 12 13 14 15 0 1 2 3
    i32.const 32
    i64x2.shl
    local.get 10
    local.get 10
    i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
    i64x2.extend_low_i32x4_u
    v128.or
    v128.store
    local.get 4
    i64.load32_u offset=24
    local.set 11
    local.get 1
    i32.load offset=16
    i32.load
    local.tee 5
    i32.load
    local.set 7
    local.get 5
    i32.load offset=4
    local.set 6
    local.get 1
    i32.load offset=8
    local.tee 3
    local.get 3
    i32.load offset=8
    local.tee 8
    local.get 5
    i32.load offset=8
    i32.sub
    i64.extend_i32_u
    local.get 3
    i32.load offset=12
    local.tee 9
    local.get 5
    i32.load offset=12
    i32.sub
    i64.extend_i32_u
    i64.const 32
    i64.shl
    i64.or
    i64.store offset=8
    local.get 3
    local.get 3
    i32.load
    local.tee 5
    local.get 7
    i32.sub
    i64.extend_i32_u
    local.get 3
    i32.load offset=4
    local.tee 7
    local.get 6
    i32.sub
    i64.extend_i32_u
    i64.const 32
    i64.shl
    i64.or
    i64.store
    local.get 1
    i32.load offset=16
    i32.load
    local.get 1
    i32.load offset=4
    v128.load
    v128.store
    local.get 1
    i32.load offset=16
    local.tee 6
    i32.load
    i32.const 16
    i32.add
    local.tee 3
    local.get 4
    i32.load offset=20
    i32.ge_u
    if  ;; label = @1
      local.get 4
      i32.load offset=16
      local.set 3
    end
    local.get 6
    local.get 3
    i32.store
    local.get 1
    i32.load offset=4
    local.tee 3
    local.get 3
    v128.load align=4
    local.get 1
    i32.load offset=20
    i32.load
    v128.load align=4
    i32x4.sub
    local.tee 10
    local.get 10
    i8x16.shuffle 4 5 6 7 0 1 2 3 12 13 14 15 0 1 2 3
    i32.const 32
    i64x2.shl
    local.get 10
    local.get 10
    i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
    i64x2.extend_low_i32x4_u
    v128.or
    v128.store
    local.get 1
    i32.load offset=20
    i32.load
    local.get 1
    i32.load
    v128.load
    v128.store
    local.get 1
    i32.load offset=20
    local.tee 6
    i32.load
    i32.const 16
    i32.add
    local.tee 3
    local.get 4
    i32.load offset=16
    i32.ge_u
    if  ;; label = @1
      local.get 4
      i32.load offset=12
      local.set 3
    end
    local.get 6
    local.get 3
    i32.store
    local.get 1
    i32.load
    local.tee 3
    local.get 3
    v128.load align=4
    local.get 1
    i32.load offset=24
    i32.load
    v128.load align=4
    i32x4.sub
    local.tee 10
    local.get 10
    i8x16.shuffle 4 5 6 7 0 1 2 3 12 13 14 15 0 1 2 3
    i32.const 32
    i64x2.shl
    local.get 10
    local.get 10
    i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
    i64x2.extend_low_i32x4_u
    v128.or
    v128.store
    local.get 1
    i32.load offset=24
    i32.load
    local.get 2
    v128.load
    v128.store
    local.get 1
    i32.load offset=24
    local.tee 2
    i32.load
    i32.const 16
    i32.add
    local.tee 1
    local.get 4
    i32.load offset=12
    i32.ge_u
    if  ;; label = @1
      local.get 4
      i32.load offset=8
      local.set 1
    end
    local.get 2
    local.get 1
    i32.store
    local.get 0
    local.get 11
    local.get 9
    i64.extend_i32_u
    i64.mul
    i64.const 24
    i64.shr_u
    i32.wrap_i64
    i32.const 65280
    i32.and
    local.get 11
    local.get 8
    i64.extend_i32_u
    i64.mul
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    i32.const 255
    i32.and
    i32.or
    i32.store16 offset=2
    local.get 0
    local.get 11
    local.get 7
    i64.extend_i32_u
    i64.mul
    i64.const 24
    i64.shr_u
    i32.wrap_i64
    i32.const 65280
    i32.and
    local.get 11
    local.get 5
    i64.extend_i32_u
    i64.mul
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    i32.const 255
    i32.and
    i32.or
    i32.store16)
  ;; Function 2497
  ;; Public source: skcms_TransferFunction_isHLG | modules/skcms/skcms.cc | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_2497 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 0
    i32.const 0
    call $fn_603
    i32.const 6
    i32.eq)
  ;; Function 2498
  ;; Public source: skcms_TransferFunction_isHLGish | modules/skcms/skcms.cc | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_2498 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 0
    i32.const 0
    call $fn_603
    i32.const 3
    i32.eq)
  ;; Function 2499
  (func $fn_2499 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 11
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=12
          i32.const 0
          i32.lt_s
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=16
          i32.const 0
          i32.lt_s
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=4
          local.tee 5
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 1
      i64.load offset=12 align=4
      local.set 14
      local.get 5
      i32.const 30
      i32.ge_u
      if  ;; label = @2
        unreachable
      end
      local.get 11
      i32.const 12
      i32.add
      local.tee 4
      local.get 1
      i32.const 1
      local.get 1
      i32.load offset=8
      i32.const 862604837
      local.get 5
      i32.shr_u
      i32.const 1
      i32.and
      select
      call $fn_858
      local.get 4
      i32.load
      local.set 1
      local.get 4
      i32.const 0
      i32.store
      local.get 11
      i32.const 44
      i32.add
      local.tee 6
      local.get 1
      i32.store
      local.get 6
      local.get 4
      i64.load offset=4 align=4
      i64.store offset=4 align=4
      local.get 6
      local.get 14
      i64.store offset=12 align=4
      local.get 4
      call $fn_211
      drop
      local.get 4
      i32.const 0
      i32.store offset=8
      local.get 4
      i64.const 0
      i64.store align=4
      local.get 4
      i64.const 0
      i64.store offset=16 align=4
      local.get 4
      i32.const 0
      i32.store offset=12
      local.get 4
      i64.const 0
      i64.store offset=24 align=4
      block  ;; label = @2
        block  ;; label = @3
          local.get 6
          i32.load offset=4
          local.tee 1
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 3
            local.get 4
            local.get 6
            i32.const 0
            call $fn_960
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 3
          if  ;; label = @4
            i32.const 0
            local.set 1
            global.get 0
            i32.const 32
            i32.sub
            local.tee 5
            global.set 0
            block  ;; label = @5
              local.get 3
              local.get 6
              local.get 5
              i32.const 12
              i32.add
              local.get 3
              i32.load
              i32.load offset=8
              call_indirect (type 5)
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              local.get 6
              local.get 5
              i32.load offset=20
              local.get 5
              i32.load offset=24
              local.get 5
              i32.load offset=12
              local.get 5
              i32.load offset=16
              call $fn_714
              i32.eqz
              br_if 0 (;@5;)
              local.get 5
              i32.load offset=28
              local.set 1
            end
            local.get 5
            i32.const 32
            i32.add
            global.set 0
            local.get 1
            local.tee 13
            br_if 1 (;@3;)
            i32.const 0
            local.set 3
            br 2 (;@2;)
          end
          block  ;; label = @4
            local.get 6
            i32.load offset=8
            i32.const 1
            i32.ne
            if  ;; label = @5
              local.get 1
              i32.const 30
              i32.ge_u
              if  ;; label = @6
                unreachable
              end
              i32.const 862604837
              local.get 1
              i32.shr_u
              i32.const 1
              i32.and
              i32.eqz
              br_if 1 (;@4;)
            end
            i32.const 0
            local.set 3
            local.get 6
            i32.load offset=4
            local.tee 1
            i32.const 30
            i32.ge_u
            if  ;; label = @5
              unreachable
            end
            local.get 4
            local.get 6
            local.get 6
            i64.load32_s offset=12
            local.get 1
            i32.const 2
            i32.shl
            i32.const 129996
            i32.add
            i64.load32_s
            i64.mul
            local.tee 14
            i32.wrap_i64
            i32.const 0
            local.get 14
            i64.const 2147483648
            i64.lt_u
            select
            call $via_image_encode_to_bytes_623
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          i32.const 0
          local.set 3
          global.get 0
          i32.const 16
          i32.sub
          local.tee 8
          global.set 0
          block  ;; label = @4
            local.get 4
            local.get 6
            i32.const 0
            call $fn_960
            i32.eqz
            if  ;; label = @5
              local.get 4
              i32.load
              local.set 1
              local.get 4
              i32.const 0
              i32.store
              block  ;; label = @6
                local.get 1
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 1
                local.get 1
                i32.load
                i32.load offset=8
                call_indirect (type 0)
              end
              local.get 4
              i32.const 4
              i32.add
              call $fn_762
              i32.const 0
              local.set 5
              br 1 (;@4;)
            end
            local.get 8
            i32.const 12
            i32.add
            local.get 4
            i32.const 12
            i32.add
            local.tee 12
            local.get 12
            i32.load offset=4
            local.tee 1
            i32.const 30
            i32.ge_u
            if  ;; label = @5
              unreachable
            end
            local.get 4
            i64.load32_s offset=24
            local.get 1
            i32.const 2
            i32.shl
            i32.const 129996
            i32.add
            i64.load32_s
            i64.mul
            local.tee 14
            i32.wrap_i64
            i32.const 0
            local.get 14
            i64.const 2147483648
            i64.lt_u
            select
            call $fn_2037
            block (result i32)  ;; label = @5
              block  ;; label = @6
                local.get 8
                i32.load offset=12
                local.tee 9
                i32.eqz
                if  ;; label = @7
                  local.get 4
                  i32.load
                  local.set 1
                  local.get 4
                  i32.const 0
                  i32.store
                  block  ;; label = @8
                    local.get 1
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 1
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 1
                    local.get 1
                    i32.load
                    i32.load offset=8
                    call_indirect (type 0)
                  end
                  local.get 4
                  i32.const 4
                  i32.add
                  local.set 1
                  br 1 (;@6;)
                end
                i32.const 0
                local.set 5
                local.get 8
                i32.const 0
                i32.store offset=12
                local.get 4
                i32.load
                local.set 7
                local.get 4
                local.get 9
                i32.const 0
                local.get 4
                i32.load offset=16
                local.tee 10
                select
                local.tee 1
                i32.store
                local.get 7
                if  ;; label = @7
                  local.get 7
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.eq
                  if  ;; label = @8
                    local.get 7
                    local.get 7
                    i32.load
                    i32.load offset=8
                    call_indirect (type 0)
                  end
                  local.get 4
                  i32.load
                  local.set 1
                end
                i32.const 0
                local.get 9
                local.get 10
                select
                local.set 7
                block  ;; label = @7
                  local.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 4
                    i32.load offset=8
                    local.set 10
                    br 1 (;@7;)
                  end
                  local.get 1
                  i32.load offset=44
                  local.set 10
                  local.get 1
                  i32.load offset=40
                  local.tee 1
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 12
                  i32.load offset=4
                  local.tee 5
                  i32.const 30
                  i32.ge_u
                  if  ;; label = @8
                    unreachable
                  end
                  local.get 5
                  i32.const 2
                  i32.shl
                  i32.const 129996
                  i32.add
                  i32.load
                  drop
                  local.get 1
                  local.set 5
                end
                local.get 4
                i32.const 4
                i32.add
                local.tee 1
                local.get 12
                local.get 5
                local.get 10
                call $fn_628
                block  ;; label = @7
                  local.get 7
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 7
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 9
                  local.get 9
                  i32.load
                  i32.load offset=8
                  call_indirect (type 0)
                end
                i32.const 1
                local.get 1
                i32.load
                br_if 1 (;@5;)
                drop
                local.get 4
                i32.load
                local.set 5
                local.get 4
                i32.const 0
                i32.store
                local.get 5
                i32.eqz
                br_if 0 (;@6;)
                local.get 5
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 5
                local.get 5
                i32.load
                i32.load offset=8
                call_indirect (type 0)
              end
              local.get 1
              call $fn_762
              i32.const 0
            end
            local.set 5
            local.get 8
            i32.load offset=12
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            local.get 1
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 8
          i32.const 16
          i32.add
          global.set 0
          local.get 5
          i32.eqz
          br_if 1 (;@2;)
        end
        i32.const 1264
        call $allocate_or_abort_207
        call $fn_1811
        local.set 5
        local.get 4
        i32.const 12
        i32.add
        local.get 2
        call $fn_2040
        local.tee 3
        local.get 5
        i32.store offset=284
        local.get 3
        local.get 13
        i32.store offset=280
        local.get 3
        i32.const 938752
        i32.store
        local.get 3
        i32.const 288
        i32.add
        local.get 4
        call $fn_320
        drop
        local.get 3
        i32.const 320
        i32.add
        local.get 4
        i32.load offset=24
        local.get 4
        i32.load offset=28
        call $fn_3334
        local.get 3
        i32.const 1224
        i32.add
        local.get 3
        i32.const 28
        i32.add
        local.get 4
        i32.load offset=16
        local.get 4
        i32.load offset=12
        call $fn_3544
      end
      local.get 0
      local.get 3
      i32.store
      local.get 4
      call $fn_246
      local.get 6
      call $fn_211
      drop
    end
    local.get 11
    i32.const -64
    i32.sub
    global.set 0)

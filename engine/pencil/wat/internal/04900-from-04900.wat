  ;; Function 4900
  ;; Public source: icu::ICUService::clearServiceCache() | third_party/externals/icu/source/common/serv.cpp | match: exact
  (func $fn_4900 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.load offset=80
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.load
      local.tee 2
      if  ;; label = @2
        local.get 2
        call $fn_367
      end
      local.get 1
      call $fn_222
    end
    local.get 0
    i32.const 0
    i32.store offset=80)
  ;; Function 4901
  ;; Public source: SkReadPixelsRec::trim(int, int) | src/core/SkReadPixelsRec.cpp | match: close
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_4901 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i64.load32_s offset=20
    local.set 10
    local.get 0
    i32.const 8
    i32.add
    local.tee 6
    i32.load offset=4
    local.tee 4
    i32.const 30
    i32.ge_u
    if  ;; label = @1
      unreachable
    end
    local.get 4
    i32.const 2
    i32.shl
    i32.const 129996
    i32.add
    i32.load
    local.set 4
    block  ;; label = @1
      local.get 0
      i32.load
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i64.extend_i32_s
      local.get 10
      i64.mul
      local.tee 10
      i64.const 2147483647
      i64.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.get 10
      i32.wrap_i64
      i32.const 1
      i32.sub
      i32.le_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=20
      local.tee 7
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=24
      local.tee 8
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=28
      local.tee 4
      i32.const -2147483648
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=32
      local.tee 5
      i32.const -2147483648
      i32.eq
      br_if 0 (;@1;)
      local.get 3
      local.get 5
      i32.store offset=36
      local.get 3
      i64.const 2147483647
      local.get 5
      i64.extend_i32_s
      local.get 8
      i64.extend_i32_u
      i64.add
      local.tee 10
      local.get 10
      i64.const 2147483647
      i64.ge_s
      select
      i64.store32 offset=44
      local.get 3
      local.get 4
      i32.store offset=32
      local.get 3
      i64.const 2147483647
      local.get 4
      i64.extend_i32_s
      local.get 7
      i64.extend_i32_u
      i64.add
      local.tee 10
      local.get 10
      i64.const 2147483647
      i64.ge_s
      select
      i64.store32 offset=40
      local.get 3
      local.get 2
      i32.store offset=24
      local.get 3
      local.get 1
      i32.store offset=20
      local.get 3
      i64.const 0
      i64.store offset=12 align=4
      local.get 3
      i32.const 32
      i32.add
      local.tee 1
      local.get 1
      local.get 3
      i32.const 12
      i32.add
      local.tee 1
      call $fn_248
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i64.load32_u offset=4
      local.get 6
      i32.load offset=4
      local.tee 2
      i32.const 30
      i32.ge_u
      if  ;; label = @2
        unreachable
      end
      local.get 2
      i32.const 2
      i32.shl
      i32.const 129996
      i32.add
      i32.load
      local.set 2
      i32.const 0
      local.get 5
      i32.const 31
      i32.shr_s
      local.get 5
      i32.and
      i32.sub
      i64.extend_i32_u
      i64.mul
      local.tee 10
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      br_if 0 (;@1;)
      i32.const 0
      local.get 4
      i32.const 31
      i32.shr_s
      local.get 4
      i32.and
      i32.sub
      i64.extend_i32_u
      local.get 2
      i64.extend_i32_u
      i64.mul
      local.tee 11
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      br_if 0 (;@1;)
      local.get 11
      i32.wrap_i64
      local.tee 2
      local.get 10
      i32.wrap_i64
      i32.add
      local.tee 4
      local.get 2
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      local.get 4
      i32.add
      i32.store
      local.get 3
      i32.load offset=36
      local.set 4
      local.get 3
      i32.load offset=44
      local.set 5
      local.get 3
      i32.load offset=32
      local.set 7
      local.get 3
      i32.load offset=40
      local.set 8
      local.get 6
      i32.load
      local.tee 2
      if  ;; label = @2
        local.get 2
        i32.const 1
        i32.atomic.rmw.add
        drop
      end
      local.get 1
      local.get 2
      i32.store
      local.get 1
      local.get 6
      i64.load offset=4 align=4
      i64.store offset=4 align=4
      local.get 1
      local.get 8
      local.get 7
      i32.sub
      i64.extend_i32_u
      local.get 5
      local.get 4
      i32.sub
      i64.extend_i32_u
      i64.const 32
      i64.shl
      i64.or
      i64.store offset=12 align=4
      local.get 6
      local.get 1
      call $fn_390
      local.get 0
      local.get 1
      i64.load offset=12 align=4
      i64.store offset=20 align=4
      local.get 1
      call $fn_211
      drop
      local.get 0
      local.get 3
      i32.load offset=32
      i32.store offset=28
      local.get 0
      local.get 3
      i32.load offset=36
      i32.store offset=32
      i32.const 1
      local.set 9
    end
    local.get 3
    i32.const 48
    i32.add
    global.set 0
    local.get 9)
  ;; Function 4902
  (func $fn_4902 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 1
    call $fn_780
    local.get 2
    i32.load
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 1
      i32.load offset=16
      local.get 1
      i32.const 3850
      i32.store offset=16
      local.set 8
      i32.const 1858264
      call $fn_409
      block  ;; label = @2
        block (result i32)  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.load
              i32.const 0
              i32.gt_s
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=84
              local.tee 3
              br_if 0 (;@5;)
              i32.const 56
              call $fn_228
              local.tee 3
              i32.eqz
              br_if 1 (;@4;)
              local.get 3
              i32.const 0
              i32.store
              block  ;; label = @6
                local.get 2
                i32.load
                i32.const 0
                i32.gt_s
                br_if 0 (;@6;)
                local.get 3
                i32.const 4
                i32.add
                local.tee 4
                i32.const 4091
                i32.const 3849
                i32.const 0
                local.get 2
                call $fn_1483
                local.get 2
                i32.load
                i32.const 0
                i32.gt_s
                br_if 0 (;@6;)
                local.get 3
                local.get 4
                i32.store
                local.get 3
                i32.load offset=20
                drop
                local.get 3
                i32.const 3850
                i32.store offset=20
              end
              local.get 0
              local.get 3
              i32.store offset=84
              local.get 0
              i32.load offset=76
              local.tee 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              i32.load offset=4
              local.tee 4
              i32.const 0
              i32.gt_s
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 0
                  i32.load offset=76
                  local.set 7
                  i32.const 0
                  local.set 5
                  block  ;; label = @8
                    local.get 4
                    i32.const 1
                    i32.sub
                    local.tee 3
                    i32.const 0
                    i32.lt_s
                    br_if 0 (;@8;)
                    local.get 3
                    local.get 7
                    i32.load offset=4
                    i32.ge_s
                    br_if 0 (;@8;)
                    local.get 7
                    i32.load offset=12
                    local.get 3
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    local.set 5
                  end
                  local.get 5
                  local.get 0
                  i32.load offset=84
                  local.get 2
                  local.get 5
                  i32.load
                  i32.load offset=16
                  call_indirect (type 4)
                  local.get 4
                  i32.const 1
                  i32.gt_u
                  local.get 3
                  local.set 4
                  br_if 0 (;@7;)
                end
                local.get 0
                i32.load offset=84
                local.set 3
              end
              local.get 2
              i32.load
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              local.get 3
              if  ;; label = @6
                local.get 3
                i32.load
                local.tee 4
                if  ;; label = @7
                  local.get 4
                  call $fn_367
                end
                local.get 3
                call $fn_222
              end
              i32.const 0
              local.set 3
              local.get 0
              i32.const 0
              i32.store offset=84
            end
            local.get 3
            br 1 (;@3;)
          end
          local.get 0
          i32.const 0
          i32.store offset=84
          local.get 2
          i32.const 7
          i32.store
          i32.const 0
        end
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const 0
        local.get 2
        local.get 0
        i32.load
        i32.load offset=52
        call_indirect (type 5)
        local.set 0
        local.get 6
        i32.const -1
        i32.store offset=12
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.load
            i32.const 0
            i32.gt_s
            br_if 0 (;@4;)
            local.get 0
            i32.eqz
            if  ;; label = @5
              loop  ;; label = @6
                local.get 4
                i32.load
                local.get 6
                i32.const 12
                i32.add
                call $fn_1482
                local.tee 3
                i32.eqz
                br_if 2 (;@4;)
                block  ;; label = @7
                  local.get 3
                  i32.load offset=8
                  local.tee 3
                  local.get 3
                  i32.load
                  i32.load offset=28
                  call_indirect (type 1)
                  local.tee 3
                  br_if 0 (;@7;)
                  local.get 2
                  i32.load
                  i32.const 0
                  i32.gt_s
                  br_if 0 (;@7;)
                  local.get 2
                  i32.const 7
                  i32.store
                end
                local.get 1
                local.get 3
                local.get 2
                call $fn_902
                local.get 2
                i32.load
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                br 2 (;@4;)
              end
              unreachable
            end
            loop  ;; label = @5
              local.get 4
              i32.load
              local.get 6
              i32.const 12
              i32.add
              call $fn_1482
              local.tee 3
              i32.eqz
              br_if 1 (;@4;)
              local.get 0
              local.get 3
              i32.load offset=8
              local.tee 3
              local.get 0
              i32.load
              i32.load offset=32
              call_indirect (type 3)
              if  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  local.get 3
                  i32.load
                  i32.load offset=28
                  call_indirect (type 1)
                  local.tee 3
                  br_if 0 (;@7;)
                  local.get 2
                  i32.load
                  i32.const 0
                  i32.gt_s
                  br_if 0 (;@7;)
                  local.get 2
                  i32.const 7
                  i32.store
                end
                local.get 1
                local.get 3
                local.get 2
                call $fn_902
              end
              local.get 2
              i32.load
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          local.get 0
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 0
        local.get 0
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      i32.const 1858288
      i32.atomic.load
      drop
      local.get 2
      i32.load
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 1
        call $fn_780
      end
      local.get 1
      i32.load offset=16
      drop
      local.get 1
      local.get 8
      i32.store offset=16
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 4903
  ;; Public source: icu::ICUService::~ICUService() | third_party/externals/icu/source/common/serv.cpp | match: close
  ;; Initial table slot: 4209
  (func $fn_4903 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1822028
    i32.store
    i32.const 1858264
    call $fn_409
    local.get 0
    local.get 0
    i32.load
    i32.load offset=72
    call_indirect (type 0)
    local.get 0
    i32.load offset=76
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.const 0
    i32.store offset=76
    i32.const 1858288
    i32.atomic.load
    drop
    local.get 0
    i32.const 8
    i32.add
    call $fn_268
    drop
    local.get 0
    call $fn_4907)
  ;; Function 4904
  (func $fn_4904 (type 6) (param i32 i32 i32 i32)
    (local i32)
    local.get 0
    i32.load
    i32.const 64
    call $fn_228
    local.tee 0
    if  ;; label = @1
      local.get 0
      local.get 1
      call $fn_622
      drop
    end
    local.get 0
    local.get 2
    local.get 3
    call $fn_621)
  ;; Function 4905
  (func $fn_4905 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 47
    i32.const 0
    local.get 0
    i32.load offset=8
    local.get 0
    i32.load16_s offset=4
    local.tee 1
    i32.const 5
    i32.shr_s
    local.get 1
    i32.const 0
    i32.lt_s
    select
    call $fn_1107
    local.tee 1
    i32.const 0
    i32.ge_s
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.add
      local.tee 1
      i32.const 2147483647
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.const 2
        local.get 0
        i32.load16_u offset=4
        local.tee 0
        i32.const 30
        i32.and
        local.get 0
        i32.const 1
        i32.and
        select
        i32.store16 offset=4
        return
      end
      local.get 0
      i32.const 0
      local.get 1
      i32.const 0
      i32.const 0
      i32.const 0
      call $fn_854
      drop
    end)
  ;; Function 4906
  ;; Public source: SkFloatToHalf(float) | src/core/SkHalf.cpp | match: close
  (func $fn_4906 (type 63) (param f32) (result i32)
    (local i32 i32 f32)
    local.get 0
    local.get 0
    f32.ne
    if (result i32)  ;; label = @1
      i32.const 31745
    else
      f32.const 0x1p-1 (;=0.5;)
      i32.const 1199570944
      local.get 0
      i32.reinterpret_f32
      local.tee 2
      i32.const 2147483647
      i32.and
      local.tee 1
      local.get 1
      i32.const 1199570944
      i32.ge_u
      select
      f32.reinterpret_i32
      local.tee 0
      f32.const 0x1p+13 (;=8192;)
      f32.mul
      local.tee 3
      local.get 3
      f32.const 0x1p-1 (;=0.5;)
      f32.lt
      select
      i32.reinterpret_f32
      i32.const 2139095040
      i32.and
      local.tee 1
      i32.const 13
      i32.shr_u
      local.get 0
      local.get 1
      f32.reinterpret_i32
      f32.add
      i32.reinterpret_f32
      i32.add
      i32.const 2048
      i32.add
      local.get 2
      i32.const 16
      i32.shr_u
      i32.const 32768
      i32.and
      i32.or
    end
    i32.const 65535
    i32.and)
  ;; Function 4907
  ;; Public source: icu::ICUNotifier::~ICUNotifier() | third_party/externals/icu/source/common/servnotf.cpp | match: likely
  ;; Initial table slot: 4187
  (func $fn_4907 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1821888
    i32.store
    i32.const 1858228
    call $fn_409
    local.get 0
    i32.load offset=4
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.const 0
    i32.store offset=4
    i32.const 1858252
    i32.atomic.load
    drop
    local.get 0)
  ;; Function 4908
  ;; Public source: icu::RuleBasedBreakIterator::handleSafePrevious(int) | third_party/externals/icu/source/common/rbbi.cpp | match: exact
  (func $fn_4908 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64 i64)
    local.get 0
    i32.load offset=224
    local.tee 5
    local.tee 2
    i32.load offset=8
    local.set 7
    local.get 2
    i32.load offset=24
    i32.load8_s offset=23
    local.set 3
    local.get 1
    i64.extend_i32_s
    local.tee 9
    local.get 0
    i64.load offset=144
    i64.sub
    local.tee 8
    i64.const 0
    i64.ge_s
    local.get 8
    local.get 0
    i32.load offset=140
    local.tee 1
    i64.extend_i32_s
    i64.lt_s
    i32.and
    local.set 2
    local.get 0
    i32.const 112
    i32.add
    local.set 4
    local.get 5
    i32.load offset=8
    local.set 6
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 7
          i32.load8_u offset=16
          i32.const 4
          i32.and
          if  ;; label = @4
            local.get 3
            i32.const 2
            i32.eq
            if  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load offset=160
                  local.get 8
                  i32.wrap_i64
                  local.tee 2
                  i32.const 1
                  i32.shl
                  i32.add
                  i32.load16_u
                  i32.const 56319
                  i32.gt_u
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 2
                  i32.store offset=152
                  br 1 (;@6;)
                end
                local.get 4
                local.get 9
                call $fn_297
                local.get 0
                i32.load offset=224
                i32.eqz
                br_if 3 (;@3;)
                local.get 0
                i32.load offset=140
                local.set 1
                local.get 0
                i32.load offset=152
                local.set 2
              end
              block (result i64)  ;; label = @6
                local.get 1
                local.get 2
                i32.ge_s
                if  ;; label = @7
                  local.get 0
                  i64.load offset=144
                  local.get 2
                  i64.extend_i32_s
                  i64.add
                  br 1 (;@6;)
                end
                local.get 4
                local.get 0
                i32.load offset=164
                i32.load offset=40
                call_indirect (type 16)
              end
              i64.eqz
              br_if 2 (;@3;)
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    i32.load offset=152
                    local.tee 2
                    i32.const 0
                    i32.le_s
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load offset=160
                    local.get 2
                    i32.const 1
                    i32.shl
                    i32.add
                    i32.const 2
                    i32.sub
                    i32.load16_u
                    local.tee 1
                    i32.const 55295
                    i32.gt_u
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 2
                    i32.const 1
                    i32.sub
                    i32.store offset=152
                    br 1 (;@7;)
                  end
                  local.get 4
                  call $fn_956
                  local.tee 1
                  i32.const -1
                  i32.eq
                  br_if 1 (;@6;)
                end
                local.get 6
                i32.const 23
                i32.add
                local.set 7
                local.get 6
                i32.load offset=4
                local.set 2
                loop  ;; label = @7
                  local.get 0
                  i32.load offset=224
                  i32.load offset=24
                  local.tee 3
                  i32.load offset=4
                  local.set 5
                  block (result i32)  ;; label = @8
                    local.get 1
                    i32.const 65535
                    i32.le_u
                    if  ;; label = @9
                      local.get 3
                      i32.load
                      local.get 1
                      i32.const 5
                      i32.shr_u
                      i32.const 134217726
                      i32.and
                      i32.add
                      i32.load16_u
                      local.get 1
                      i32.const 63
                      i32.and
                      i32.add
                      br 1 (;@8;)
                    end
                    local.get 1
                    i32.const 1114111
                    i32.le_u
                    if  ;; label = @9
                      local.get 3
                      i32.load offset=16
                      local.get 1
                      i32.le_s
                      if  ;; label = @10
                        local.get 3
                        i32.load offset=12
                        i32.const 2
                        i32.sub
                        br 2 (;@8;)
                      end
                      local.get 3
                      local.get 1
                      call $fn_359
                      br 1 (;@8;)
                    end
                    local.get 3
                    i32.load offset=12
                    i32.const 1
                    i32.sub
                  end
                  local.get 5
                  i32.add
                  i32.load8_u
                  local.get 2
                  local.get 7
                  i32.add
                  i32.add
                  i32.load8_u
                  local.tee 3
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 6
                  i32.load offset=4
                  local.set 5
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 0
                      i32.load offset=152
                      local.tee 2
                      i32.const 0
                      i32.le_s
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=160
                      local.get 2
                      i32.const 1
                      i32.shl
                      i32.add
                      i32.const 2
                      i32.sub
                      i32.load16_u
                      local.tee 1
                      i32.const 55295
                      i32.gt_u
                      br_if 0 (;@9;)
                      local.get 0
                      local.get 2
                      i32.const 1
                      i32.sub
                      i32.store offset=152
                      br 1 (;@8;)
                    end
                    local.get 4
                    call $fn_956
                    local.set 1
                  end
                  local.get 3
                  local.get 5
                  i32.mul
                  local.set 2
                  local.get 1
                  i32.const -1
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 0
              i32.load offset=152
              local.tee 1
              local.get 0
              i32.load offset=140
              i32.le_s
              br_if 3 (;@2;)
              br 4 (;@1;)
            end
            block  ;; label = @5
              block  ;; label = @6
                local.get 2
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=160
                local.get 8
                i32.wrap_i64
                local.tee 2
                i32.const 1
                i32.shl
                i32.add
                i32.load16_u
                i32.const 56319
                i32.gt_u
                br_if 0 (;@6;)
                local.get 0
                local.get 2
                i32.store offset=152
                br 1 (;@5;)
              end
              local.get 4
              local.get 9
              call $fn_297
              local.get 0
              i32.load offset=224
              i32.eqz
              br_if 2 (;@3;)
              local.get 0
              i32.load offset=140
              local.set 1
              local.get 0
              i32.load offset=152
              local.set 2
            end
            block (result i64)  ;; label = @5
              local.get 1
              local.get 2
              i32.ge_s
              if  ;; label = @6
                local.get 0
                i64.load offset=144
                local.get 2
                i64.extend_i32_s
                i64.add
                br 1 (;@5;)
              end
              local.get 4
              local.get 0
              i32.load offset=164
              i32.load offset=40
              call_indirect (type 16)
            end
            i64.eqz
            br_if 1 (;@3;)
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.load offset=152
                  local.tee 2
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load offset=160
                  local.get 2
                  i32.const 1
                  i32.shl
                  i32.add
                  i32.const 2
                  i32.sub
                  i32.load16_u
                  local.tee 1
                  i32.const 55295
                  i32.gt_u
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 2
                  i32.const 1
                  i32.sub
                  i32.store offset=152
                  br 1 (;@6;)
                end
                local.get 4
                call $fn_956
                local.tee 1
                i32.const -1
                i32.eq
                br_if 1 (;@5;)
              end
              local.get 6
              i32.const 23
              i32.add
              local.set 7
              local.get 6
              i32.load offset=4
              local.set 2
              loop  ;; label = @6
                local.get 0
                i32.load offset=224
                i32.load offset=24
                local.tee 3
                i32.load offset=4
                block (result i32)  ;; label = @7
                  local.get 1
                  i32.const 65535
                  i32.le_u
                  if  ;; label = @8
                    local.get 3
                    i32.load
                    local.get 1
                    i32.const 5
                    i32.shr_u
                    i32.const 134217726
                    i32.and
                    i32.add
                    i32.load16_u
                    local.get 1
                    i32.const 63
                    i32.and
                    i32.add
                    br 1 (;@7;)
                  end
                  local.get 1
                  i32.const 1114111
                  i32.le_u
                  if  ;; label = @8
                    local.get 3
                    i32.load offset=16
                    local.get 1
                    i32.le_s
                    if  ;; label = @9
                      local.get 3
                      i32.load offset=12
                      i32.const 2
                      i32.sub
                      br 2 (;@7;)
                    end
                    local.get 3
                    local.get 1
                    call $fn_359
                    br 1 (;@7;)
                  end
                  local.get 3
                  i32.load offset=12
                  i32.const 1
                  i32.sub
                end
                i32.const 1
                i32.shl
                i32.add
                i32.load16_u
                local.get 2
                local.get 7
                i32.add
                i32.add
                i32.load8_u
                local.tee 3
                i32.eqz
                br_if 1 (;@5;)
                local.get 6
                i32.load offset=4
                local.set 5
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    i32.load offset=152
                    local.tee 2
                    i32.const 0
                    i32.le_s
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load offset=160
                    local.get 2
                    i32.const 1
                    i32.shl
                    i32.add
                    i32.const 2
                    i32.sub
                    i32.load16_u
                    local.tee 1
                    i32.const 55295
                    i32.gt_u
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 2
                    i32.const 1
                    i32.sub
                    i32.store offset=152
                    br 1 (;@7;)
                  end
                  local.get 4
                  call $fn_956
                  local.set 1
                end
                local.get 3
                local.get 5
                i32.mul
                local.set 2
                local.get 1
                i32.const -1
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 0
            i32.load offset=152
            local.tee 1
            local.get 0
            i32.load offset=140
            i32.le_s
            br_if 2 (;@2;)
            br 3 (;@1;)
          end
          local.get 3
          i32.const 2
          i32.eq
          if  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 2
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=160
                local.get 8
                i32.wrap_i64
                local.tee 2
                i32.const 1
                i32.shl
                i32.add
                i32.load16_u
                i32.const 56319
                i32.gt_u
                br_if 0 (;@6;)
                local.get 0
                local.get 2
                i32.store offset=152
                br 1 (;@5;)
              end
              local.get 4
              local.get 9
              call $fn_297
              local.get 0
              i32.load offset=224
              i32.eqz
              br_if 2 (;@3;)
              local.get 0
              i32.load offset=140
              local.set 1
              local.get 0
              i32.load offset=152
              local.set 2
            end
            block (result i64)  ;; label = @5
              local.get 1
              local.get 2
              i32.ge_s
              if  ;; label = @6
                local.get 0
                i64.load offset=144
                local.get 2
                i64.extend_i32_s
                i64.add
                br 1 (;@5;)
              end
              local.get 4
              local.get 0
              i32.load offset=164
              i32.load offset=40
              call_indirect (type 16)
            end
            i64.eqz
            br_if 1 (;@3;)
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.load offset=152
                  local.tee 2
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load offset=160
                  local.get 2
                  i32.const 1
                  i32.shl
                  i32.add
                  i32.const 2
                  i32.sub
                  i32.load16_u
                  local.tee 1
                  i32.const 55295
                  i32.gt_u
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 2
                  i32.const 1
                  i32.sub
                  i32.store offset=152
                  br 1 (;@6;)
                end
                local.get 4
                call $fn_956
                local.tee 1
                i32.const -1
                i32.eq
                br_if 1 (;@5;)
              end
              local.get 6
              i32.const 26
              i32.add
              local.set 7
              local.get 6
              i32.load offset=4
              local.set 2
              loop  ;; label = @6
                local.get 0
                i32.load offset=224
                i32.load offset=24
                local.tee 3
                i32.load offset=4
                local.set 5
                local.get 2
                local.get 7
                i32.add
                block (result i32)  ;; label = @7
                  local.get 1
                  i32.const 65535
                  i32.le_u
                  if  ;; label = @8
                    local.get 3
                    i32.load
                    local.get 1
                    i32.const 5
                    i32.shr_u
                    i32.const 134217726
                    i32.and
                    i32.add
                    i32.load16_u
                    local.get 1
                    i32.const 63
                    i32.and
                    i32.add
                    br 1 (;@7;)
                  end
                  local.get 1
                  i32.const 1114111
                  i32.le_u
                  if  ;; label = @8
                    local.get 3
                    i32.load offset=16
                    local.get 1
                    i32.le_s
                    if  ;; label = @9
                      local.get 3
                      i32.load offset=12
                      i32.const 2
                      i32.sub
                      br 2 (;@7;)
                    end
                    local.get 3
                    local.get 1
                    call $fn_359
                    br 1 (;@7;)
                  end
                  local.get 3
                  i32.load offset=12
                  i32.const 1
                  i32.sub
                end
                local.get 5
                i32.add
                i32.load8_u
                i32.const 1
                i32.shl
                i32.add
                i32.load16_u
                local.tee 3
                i32.eqz
                br_if 1 (;@5;)
                local.get 6
                i32.load offset=4
                local.set 5
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    i32.load offset=152
                    local.tee 2
                    i32.const 0
                    i32.le_s
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load offset=160
                    local.get 2
                    i32.const 1
                    i32.shl
                    i32.add
                    i32.const 2
                    i32.sub
                    i32.load16_u
                    local.tee 1
                    i32.const 55295
                    i32.gt_u
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 2
                    i32.const 1
                    i32.sub
                    i32.store offset=152
                    br 1 (;@7;)
                  end
                  local.get 4
                  call $fn_956
                  local.set 1
                end
                local.get 3
                local.get 5
                i32.mul
                local.set 2
                local.get 1
                i32.const -1
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 0
            i32.load offset=152
            local.tee 1
            local.get 0
            i32.load offset=140
            i32.le_s
            br_if 2 (;@2;)
            br 3 (;@1;)
          end
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=160
              local.get 8
              i32.wrap_i64
              local.tee 2
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u
              i32.const 56319
              i32.gt_u
              br_if 0 (;@5;)
              local.get 0
              local.get 2
              i32.store offset=152
              br 1 (;@4;)
            end
            local.get 4
            local.get 9
            call $fn_297
            local.get 0
            i32.load offset=224
            i32.eqz
            br_if 1 (;@3;)
            local.get 0
            i32.load offset=140
            local.set 1
            local.get 0
            i32.load offset=152
            local.set 2
          end
          block (result i64)  ;; label = @4
            local.get 1
            local.get 2
            i32.ge_s
            if  ;; label = @5
              local.get 0
              i64.load offset=144
              local.get 2
              i64.extend_i32_s
              i64.add
              br 1 (;@4;)
            end
            local.get 4
            local.get 0
            i32.load offset=164
            i32.load offset=40
            call_indirect (type 16)
          end
          i64.eqz
          br_if 0 (;@3;)
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load offset=152
                local.tee 2
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=160
                local.get 2
                i32.const 1
                i32.shl
                i32.add
                i32.const 2
                i32.sub
                i32.load16_u
                local.tee 1
                i32.const 55295
                i32.gt_u
                br_if 0 (;@6;)
                local.get 0
                local.get 2
                i32.const 1
                i32.sub
                i32.store offset=152
                br 1 (;@5;)
              end
              local.get 4
              call $fn_956
              local.tee 1
              i32.const -1
              i32.eq
              br_if 1 (;@4;)
            end
            local.get 6
            i32.const 26
            i32.add
            local.set 7
            local.get 6
            i32.load offset=4
            local.set 2
            loop  ;; label = @5
              local.get 0
              i32.load offset=224
              i32.load offset=24
              local.tee 3
              i32.load offset=4
              local.set 5
              local.get 2
              local.get 7
              i32.add
              local.get 5
              block (result i32)  ;; label = @6
                local.get 1
                i32.const 65535
                i32.le_u
                if  ;; label = @7
                  local.get 3
                  i32.load
                  local.get 1
                  i32.const 5
                  i32.shr_u
                  i32.const 134217726
                  i32.and
                  i32.add
                  i32.load16_u
                  local.get 1
                  i32.const 63
                  i32.and
                  i32.add
                  br 1 (;@6;)
                end
                local.get 1
                i32.const 1114111
                i32.le_u
                if  ;; label = @7
                  local.get 3
                  i32.load offset=16
                  local.get 1
                  i32.le_s
                  if  ;; label = @8
                    local.get 3
                    i32.load offset=12
                    i32.const 2
                    i32.sub
                    br 2 (;@6;)
                  end
                  local.get 3
                  local.get 1
                  call $fn_359
                  br 1 (;@6;)
                end
                local.get 3
                i32.load offset=12
                i32.const 1
                i32.sub
              end
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u
              local.tee 3
              i32.eqz
              br_if 1 (;@4;)
              local.get 6
              i32.load offset=4
              local.set 5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.load offset=152
                  local.tee 2
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load offset=160
                  local.get 2
                  i32.const 1
                  i32.shl
                  i32.add
                  i32.const 2
                  i32.sub
                  i32.load16_u
                  local.tee 1
                  i32.const 55295
                  i32.gt_u
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 2
                  i32.const 1
                  i32.sub
                  i32.store offset=152
                  br 1 (;@6;)
                end
                local.get 4
                call $fn_956
                local.set 1
              end
              local.get 3
              local.get 5
              i32.mul
              local.set 2
              local.get 1
              i32.const -1
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 0
          i32.load offset=152
          local.tee 1
          local.get 0
          i32.load offset=140
          i32.le_s
          br_if 1 (;@2;)
          local.get 4
          local.get 0
          i32.load offset=164
          i32.load offset=40
          call_indirect (type 16)
          i32.wrap_i64
          return
        end
        i32.const -1
        return
      end
      local.get 0
      i64.load offset=144
      local.get 1
      i64.extend_i32_u
      i64.add
      i32.wrap_i64
      return
    end
    local.get 4
    local.get 0
    i32.load offset=164
    i32.load offset=40
    call_indirect (type 16)
    i32.wrap_i64)

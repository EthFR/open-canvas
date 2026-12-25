  ;; Function 1000
  (func $fn_1000 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64 i64 v128)
    local.get 0
    local.get 1
    i64.load align=4
    local.tee 10
    i64.store align=4
    local.get 1
    v128.load offset=8 align=4
    local.set 12
    local.get 1
    i64.load offset=24 align=4
    local.set 11
    local.get 0
    local.get 3
    i32.store offset=36
    local.get 0
    local.get 2
    i32.store offset=32
    local.get 0
    local.get 11
    i64.store offset=24 align=4
    local.get 0
    local.get 12
    v128.store offset=8 align=4
    block  ;; label = @1
      local.get 10
      i32.wrap_i64
      local.tee 1
      i32.const 1
      i32.sub
      i32.const 1
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=24
      local.set 3
      loop  ;; label = @2
        local.get 0
        i32.load offset=8
        local.tee 5
        local.get 0
        i32.load offset=4
        local.tee 4
        i32.load16_u offset=2 align=1
        local.tee 2
        i32.const 8
        i32.shl
        local.get 2
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        i32.ge_u
        br_if 1 (;@1;)
        local.get 3
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=32
        local.set 2
        block (result i32)  ;; label = @3
          local.get 1
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 4
            local.get 5
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u offset=4 align=1
            local.tee 1
            i32.const 8
            i32.shl
            local.get 1
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=16
        end
        local.tee 5
        i32.const 9
        i32.shr_u
        local.set 4
        local.get 2
        i32.load offset=32
        local.set 7
        block (result i32)  ;; label = @3
          i32.const 0
          block (result i32)  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.load offset=28
              local.tee 1
              local.get 2
              i32.atomic.load offset=20
              local.tee 3
              i32.le_u
              br_if 0 (;@5;)
              local.get 7
              local.get 3
              i32.const 3
              i32.shl
              i32.add
              local.tee 3
              i32.load
              local.get 4
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              i32.load offset=44
              local.get 3
              i32.load offset=4
              i32.const 72
              i32.mul
              i32.add
              br 1 (;@4;)
            end
            i32.const 0
            local.get 1
            i32.const 0
            i32.le_s
            br_if 1 (;@3;)
            drop
            local.get 1
            i32.const 1
            i32.sub
            local.set 1
            i32.const 0
            local.set 3
            block  ;; label = @5
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 7
                  local.get 1
                  local.get 3
                  i32.add
                  i32.const 1
                  i32.shr_u
                  local.tee 6
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 8
                  i32.load
                  local.tee 9
                  local.get 4
                  i32.gt_s
                  if  ;; label = @8
                    local.get 6
                    i32.const 1
                    i32.sub
                    local.set 1
                    br 1 (;@7;)
                  end
                  local.get 4
                  local.get 9
                  i32.eq
                  br_if 2 (;@5;)
                  local.get 6
                  i32.const 1
                  i32.add
                  local.set 3
                end
                local.get 1
                local.get 3
                i32.ge_s
                br_if 0 (;@6;)
              end
              i32.const 0
              br 2 (;@3;)
            end
            local.get 2
            local.get 6
            i32.atomic.store offset=20
            local.get 2
            i32.load offset=44
            local.get 8
            i32.load offset=4
            i32.const 72
            i32.mul
            i32.add
          end
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          drop
          local.get 1
          local.get 5
          i32.const 3
          i32.shr_u
          i32.const 56
          i32.and
          i32.add
          i64.load offset=8
          local.get 5
          i32.const 63
          i32.and
          i64.extend_i32_u
          i64.shr_u
          i32.wrap_i64
          i32.const 1
          i32.and
        end
        local.get 2
        i32.load8_u offset=48
        i32.ne
        br_if 1 (;@1;)
        local.get 0
        call $fn_638
        block  ;; label = @3
          local.get 0
          i32.load offset=24
          local.tee 1
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 3
            br 1 (;@3;)
          end
          local.get 0
          local.get 1
          i32.const 1
          i32.sub
          local.tee 3
          i32.store offset=24
          local.get 0
          local.get 0
          i32.load offset=28
          i32.const 1
          i32.add
          i32.store offset=28
          local.get 0
          local.get 0
          i32.load offset=20
          i32.const 2
          i32.add
          i32.store offset=20
        end
        local.get 0
        i32.load
        local.tee 1
        i32.const 1
        i32.sub
        i32.const 2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0)
  ;; Function 1001
  (func $fn_1001 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=108
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=112
      local.get 0
      i32.load offset=116
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=116
    local.get 0
    i64.const 0
    i64.store offset=108 align=4
    local.get 0
    i32.load offset=96
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=100
      local.get 0
      i32.load offset=104
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=104
    local.get 0
    i64.const 0
    i64.store offset=96 align=4
    local.get 0
    i32.load offset=84
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=88
      local.get 0
      i32.load offset=92
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=92
    local.get 0
    i64.const 0
    i64.store offset=84 align=4
    local.get 0
    i32.load offset=72
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=76
      local.get 0
      i32.load offset=80
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=80
    local.get 0
    i64.const 0
    i64.store offset=72 align=4
    local.get 0
    i32.load offset=60
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=64
      local.get 0
      i32.load offset=68
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=68
    local.get 0
    i64.const 0
    i64.store offset=60 align=4
    local.get 0
    i32.load offset=48
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=52
      local.get 0
      i32.load offset=56
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=56
    local.get 0
    i64.const 0
    i64.store offset=48 align=4
    local.get 0
    i32.load offset=36
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=40
      local.get 0
      i32.load offset=44
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=44
    local.get 0
    i64.const 0
    i64.store offset=36 align=4
    local.get 0
    i32.const -57005
    i32.atomic.store
    local.get 0
    i32.atomic.load offset=8
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 24
      i32.add
      local.get 1
      call $via_font_collection_clear_caches_258
      local.get 1
      call $free
      local.get 0
      i32.const 0
      i32.atomic.store offset=8
    end
    local.get 0
    i32.load offset=32
    local.tee 1
    if  ;; label = @1
      local.get 1
      call $free
      local.get 0
      i32.const 0
      i32.store offset=32
    end
    local.get 0
    i64.const 0
    i64.store offset=16 align=4
    local.get 0)
  ;; Function 1002
  ;; Public source: hb_hashmap_t<unsigned int, Triple, false>::hash() const | third_party/externals/harfbuzz/src/hb-subset-table-color.cc (shared by several files) | match: exact
  (func $fn_1002 (type 1) (param i32) (result i32)
    (local i64 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=24
      i32.const 1
      i32.add
      local.tee 2
      i32.const 2
      i32.ge_u
      if  ;; label = @2
        local.get 0
        i32.load offset=32
        local.set 0
        loop  ;; label = @3
          local.get 0
          i32.load offset=4
          local.tee 4
          i32.const 1
          i32.and
          if  ;; label = @4
            loop  ;; label = @5
              local.get 0
              i64.load offset=24
              local.tee 1
              i64.const 23
              i64.shr_u
              local.get 1
              i64.xor
              i64.const 2388976653695081527
              i64.mul
              local.tee 1
              local.get 1
              i64.const 47
              i64.shr_u
              i64.xor
              i64.const 4619197400955696334
              i64.xor
              i64.const -8645972361240307355
              i64.mul
              local.tee 1
              i64.const 23
              i64.shr_u
              local.get 1
              i64.xor
              i64.const 2388976653695081527
              i64.mul
              local.tee 1
              i64.const 47
              i64.shr_u
              local.get 1
              i64.xor
              local.get 1
              i64.const 32
              i64.shr_u
              i64.sub
              i32.wrap_i64
              local.get 0
              i64.load offset=16
              local.tee 1
              i64.const 23
              i64.shr_u
              local.get 1
              i64.xor
              i64.const 2388976653695081527
              i64.mul
              local.tee 1
              local.get 1
              i64.const 47
              i64.shr_u
              i64.xor
              i64.const 4619197400955696334
              i64.xor
              i64.const -8645972361240307355
              i64.mul
              local.tee 1
              i64.const 23
              i64.shr_u
              local.get 1
              i64.xor
              i64.const 2388976653695081527
              i64.mul
              local.tee 1
              i64.const 47
              i64.shr_u
              local.get 1
              i64.xor
              local.get 1
              i64.const 32
              i64.shr_u
              i64.sub
              i32.wrap_i64
              local.get 0
              i64.load offset=8
              local.tee 1
              i64.const 23
              i64.shr_u
              local.get 1
              i64.xor
              i64.const 2388976653695081527
              i64.mul
              local.tee 1
              local.get 1
              i64.const 47
              i64.shr_u
              i64.xor
              i64.const 4619197400955696334
              i64.xor
              i64.const -8645972361240307355
              i64.mul
              local.tee 1
              i64.const 23
              i64.shr_u
              local.get 1
              i64.xor
              i64.const 2388976653695081527
              i64.mul
              local.tee 1
              i64.const 47
              i64.shr_u
              local.get 1
              i64.xor
              local.get 1
              i64.const 32
              i64.shr_u
              i64.sub
              i32.wrap_i64
              i32.const -2078137563
              i32.xor
              i32.const 16777619
              i32.mul
              i32.xor
              i32.const 16777619
              i32.mul
              i32.xor
              i32.const 16777619
              i32.mul
              local.get 4
              i32.const 2
              i32.shr_u
              i32.const 31
              i32.mul
              i32.add
              local.get 3
              i32.xor
              local.set 3
              loop  ;; label = @6
                local.get 2
                i32.const 1
                i32.sub
                local.tee 2
                i32.eqz
                br_if 5 (;@1;)
                local.get 0
                i32.load offset=36
                local.set 4
                local.get 0
                i32.const 32
                i32.add
                local.set 0
                local.get 4
                i32.const 1
                i32.and
                i32.eqz
                br_if 0 (;@6;)
              end
              br 0 (;@5;)
            end
            unreachable
          end
          local.get 0
          i32.const 32
          i32.add
          local.set 0
          local.get 2
          i32.const 1
          i32.sub
          local.tee 2
          br_if 0 (;@3;)
        end
      end
    end
    local.get 3)
  ;; Function 1003
  ;; Public source: SkClipStack::isEmpty(SkIRect const&) const | src/core/SkClipStack.cpp | match: exact
  (func $fn_1003 (type 3) (param i32 i32) (result i32)
    (local i32 v128)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    block (result v128)  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        local.tee 0
        if  ;; label = @3
          local.get 2
          local.get 0
          v128.load offset=88 align=4
          v128.store offset=16
          local.get 0
          i32.load offset=84
          i32.const 1
          i32.ne
          br_if 1 (;@2;)
        end
        local.get 1
        v128.load align=4
        f32x4.convert_i32x4_s
        br 1 (;@1;)
      end
      local.get 2
      local.get 1
      v128.load align=4
      f32x4.convert_i32x4_s
      v128.store
      local.get 2
      i32.const 16
      i32.add
      local.get 2
      call $fn_329
      local.set 0
      local.get 2
      v128.load offset=16
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      local.get 0
      select
    end
    local.set 3
    local.get 2
    i32.const 32
    i32.add
    global.set 0
    local.get 3
    f32x4.extract_lane 0
    local.get 3
    f32x4.extract_lane 2
    f32.lt
    i32.eqz
    local.get 3
    f32x4.extract_lane 1
    local.get 3
    f32x4.extract_lane 3
    f32.lt
    i32.eqz
    i32.or)
  ;; Function 1004
  ;; Public source: SkPDFArray::appendName(char const*) | src/pdf/SkPDFTypes.cpp | match: exact
  (func $fn_1004 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 4
    i32.add
    local.get 4
    i32.const 12
    i32.add
    local.get 4
    local.get 1
    call $fn_236
    local.tee 5
    call $fn_234
    local.tee 2
    call $fn_234
    local.tee 1
    i32.const 9
    i32.store8 offset=4
    local.get 2
    call $fn_209
    drop
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 2
      local.get 0
      i32.load offset=12
      i32.lt_u
      if  ;; label = @2
        local.get 2
        local.get 1
        i32.load8_u offset=4
        local.tee 3
        i32.store8 offset=4
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 3
                      i32.const 1
                      i32.sub
                      br_table 0 (;@9;) 0 (;@9;) 2 (;@7;) 1 (;@8;) 2 (;@7;) 3 (;@6;) 3 (;@6;) 3 (;@6;) 4 (;@5;) 4 (;@5;) 4 (;@5;) 5 (;@4;) 0 (;@9;) 6 (;@3;)
                    end
                    local.get 2
                    local.get 1
                    i32.load
                    i32.store
                    br 5 (;@3;)
                  end
                  local.get 2
                  local.get 1
                  i32.load8_u
                  i32.store8
                  br 4 (;@3;)
                end
                local.get 2
                local.get 1
                f32.load
                f32.store
                br 3 (;@3;)
              end
              local.get 2
              local.get 1
              i32.load
              i32.store
              br 2 (;@3;)
            end
            local.get 2
            local.get 1
            call $fn_234
            drop
            br 1 (;@3;)
          end
          local.get 1
          i32.load
          local.set 3
          local.get 1
          i32.const 0
          i32.store
          local.get 2
          local.get 3
          i32.store
        end
        local.get 1
        i32.const 0
        i32.store8 offset=4
        local.get 0
        local.get 2
        i32.const 8
        i32.add
        i32.store offset=8
        br 1 (;@1;)
      end
      local.get 0
      i32.const 4
      i32.add
      local.get 1
      call $fn_1173
      local.set 2
      local.get 1
      i32.load8_u offset=4
      local.set 3
      local.get 0
      local.get 2
      i32.store offset=8
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 9
          i32.sub
          br_table 0 (;@3;) 0 (;@3;) 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        local.get 1
        call $fn_209
        drop
        br 1 (;@1;)
      end
      local.get 1
      i32.load
      local.set 0
      local.get 1
      i32.const 0
      i32.store
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 5
    call $fn_209
    drop
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1005
  ;; Public source: SkOpContourBuilder::flush() | src/pathops/SkOpContour.cpp | match: exact
  (func $fn_1005 (type 0) (param i32)
    (local i32 i32 i32)
    local.get 0
    i32.load8_u offset=20
    i32.const 1
    i32.eq
    if  ;; label = @1
      i32.const 0
      local.get 0
      i32.load
      i32.load
      i32.load
      local.tee 1
      i32.load offset=4
      local.tee 2
      i32.sub
      i32.const 3
      i32.and
      local.tee 3
      i32.const 16
      i32.or
      local.get 1
      i32.load offset=8
      local.get 2
      i32.sub
      i32.gt_u
      if  ;; label = @2
        local.get 1
        i32.const 16
        i32.const 4
        call $fn_232
        i32.const 0
        local.get 1
        i32.load offset=4
        local.tee 2
        i32.sub
        i32.const 3
        i32.and
        local.set 3
      end
      local.get 1
      local.get 2
      local.get 3
      i32.add
      local.tee 1
      i32.const 16
      i32.add
      i32.store offset=4
      local.get 1
      local.get 0
      v128.load offset=4 align=4
      v128.store align=4
      local.get 0
      i32.load
      local.get 1
      call $fn_1175
      local.get 0
      i32.const 0
      i32.store8 offset=20
    end)
  ;; Function 1006
  ;; Public source: SkOpSpanBase::contains(SkOpSegment const*) const | src/pathops/SkOpSpan.cpp | match: exact
  (func $fn_1006 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=20
      local.tee 2
      local.get 0
      i32.eq
      br_if 0 (;@1;)
      loop  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load8_u offset=24
          i32.const 1
          i32.eq
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=16
          local.tee 4
          local.get 2
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          i32.load offset=32
          local.get 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          local.set 3
          br 2 (;@1;)
        end
        local.get 2
        i32.load offset=20
        local.tee 2
        local.get 0
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 3)
  ;; Function 1007
  ;; Public source: SkPointPriv::DistanceToLineSegmentBetweenSqd(SkPoint const&, SkPoint const&, SkPoint const&) | src/core/SkPoint.cpp | match: exact
  (func $fn_1007 (type 49) (param i32 i32 i32) (result f32)
    (local f32 f32 f32 f32 f32 f32 f32 f32 f32)
    local.get 2
    f32.load
    local.tee 8
    local.get 1
    f32.load
    local.tee 3
    f32.sub
    local.tee 4
    local.get 0
    f32.load
    local.tee 9
    local.get 3
    f32.sub
    local.tee 3
    f32.mul
    local.get 2
    f32.load offset=4
    local.tee 10
    local.get 1
    f32.load offset=4
    local.tee 5
    f32.sub
    local.tee 6
    local.get 0
    f32.load offset=4
    local.tee 11
    local.get 5
    f32.sub
    local.tee 5
    f32.mul
    f32.add
    local.tee 7
    f32.const 0x0p+0 (;=0;)
    f32.le
    if  ;; label = @1
      local.get 3
      local.get 3
      f32.mul
      local.get 5
      local.get 5
      f32.mul
      f32.add
      return
    end
    local.get 7
    local.get 4
    local.get 4
    f32.mul
    local.get 6
    local.get 6
    f32.mul
    f32.add
    local.tee 7
    f32.gt
    if  ;; label = @1
      local.get 8
      local.get 9
      f32.sub
      local.tee 3
      local.get 3
      f32.mul
      local.get 10
      local.get 11
      f32.sub
      local.tee 3
      local.get 3
      f32.mul
      f32.add
      return
    end
    local.get 4
    local.get 5
    f32.mul
    local.get 6
    local.get 3
    f32.mul
    f32.sub
    local.tee 4
    local.get 4
    local.get 7
    f32.div
    f32.mul
    local.tee 4
    local.get 4
    f32.sub
    local.tee 6
    local.get 6
    f32.ne
    if (result f32)  ;; label = @1
      local.get 3
      local.get 3
      f32.mul
      local.get 5
      local.get 5
      f32.mul
      f32.add
    else
      local.get 4
    end)
  ;; Function 1008
  ;; Public source: ChunkAssignData | third_party/externals/libwebp/src/mux/muxinternal.c | match: close
  ;; Direct call path from pencil_image_encode_to_bytes
  ;; Direct callers in the API: pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_1008 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32)
    local.get 0
    if  ;; label = @1
      local.get 0
      i32.load offset=4
      if  ;; label = @2
        local.get 0
        i32.load offset=8
        call $free
      end
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      local.get 0
      i32.const 0
      i32.store offset=16
    end
    local.get 2
    i32.const 1
    local.get 3
    i32.const 1480085590
    i32.ne
    local.get 3
    i32.const 1296649793
    i32.ne
    i32.and
    select
    local.set 2
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      if  ;; label = @2
        local.get 0
        i64.const 0
        i64.store offset=8 align=4
        block  ;; label = @3
          local.get 1
          i32.load
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=4
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          i32.const 2147418112
          i32.le_u
          if (result i32)  ;; label = @4
            local.get 2
            call $malloc
          else
            i32.const 0
          end
          local.tee 2
          i32.store offset=8
          local.get 2
          i32.eqz
          if  ;; label = @4
            i32.const -3
            return
          end
          local.get 1
          i32.load offset=4
          local.tee 4
          if  ;; label = @4
            local.get 2
            local.get 1
            i32.load
            local.get 4
            memory.copy
          end
          local.get 0
          local.get 1
          i32.load offset=4
          i32.store offset=12
        end
        local.get 0
        i32.const 1
        i32.store offset=4
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      i64.load align=4
      i64.store offset=8 align=4
    end
    local.get 0
    local.get 3
    i32.store
    i32.const 1)
  ;; Function 1009
  ;; Direct call path from pencil_image_encode_to_bytes
  ;; Direct callers in the API: pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_1009 (type 25)
    (local i32)
    i32.const 1827888
    i32.load
    local.tee 0
    i32.const 1827892
    i32.load
    i32.ne
    if  ;; label = @1
      i32.const 1859632
      i32.const 5126
      i32.store
      i32.const 1859628
      i32.const 5127
      i32.store
      i32.const 1859640
      i32.const 5128
      i32.store
      i32.const 1859660
      i32.const 5129
      i32.store
      i32.const 1859636
      i32.const 5130
      i32.store
      i32.const 1859644
      i32.const 5131
      i32.store
      i32.const 1859648
      i32.const 5132
      i32.store
      i32.const 1859652
      i32.const 5133
      i32.store
      i32.const 1859656
      i32.const 5134
      i32.store
      i32.const 1859664
      i32.const 5135
      i32.store
      i32.const 1859668
      i32.const 5136
      i32.store
      i32.const 1859672
      i32.const 5137
      i32.store
      i32.const 1827892
      local.get 0
      i32.store
    end)
  ;; Function 1010
  (func $fn_1010 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    i32.const 0
    i32.store16 offset=14
    local.get 5
    i32.const 0
    i32.store offset=8
    local.get 5
    i32.const 0
    i32.store offset=4
    block  ;; label = @1
      local.get 0
      local.get 1
      local.get 5
      i32.const 14
      i32.add
      local.get 5
      i32.const 8
      i32.add
      local.get 5
      i32.const 4
      i32.add
      i32.const 0
      call $fn_4543
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 5
      i32.load16_u offset=14
      i32.ne
      br_if 0 (;@1;)
      local.get 5
      i32.load offset=8
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=4
      local.set 6
      i32.const 0
      local.set 1
      local.get 5
      i32.load offset=4
      local.set 0
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 2
                i32.const 3
                i32.sub
                br_table 0 (;@6;) 1 (;@5;) 3 (;@3;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 2 (;@4;) 5 (;@1;)
              end
              local.get 6
              i32.const 1
              i32.and
              i32.eqz
              br_if 3 (;@2;)
              i32.const 1
              local.set 4
              local.get 3
              local.get 0
              i32.load16_u align=1
              i32.store16
              br 4 (;@1;)
            end
            block  ;; label = @5
              local.get 6
              i32.const 1
              i32.and
              i32.eqz
              if  ;; label = @6
                i32.const 0
                local.set 2
                br 1 (;@5;)
              end
              i32.const 0
              local.set 2
              loop  ;; label = @6
                local.get 3
                local.get 1
                i32.const 2
                i32.shl
                local.tee 4
                i32.add
                local.get 0
                local.get 4
                i32.add
                i32.load align=1
                i32.store
                local.get 1
                i32.const 1
                i32.add
                local.set 1
                local.get 2
                i32.const 1
                i32.add
                local.tee 2
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
              end
              i32.const 1
              local.set 4
              br 4 (;@1;)
            end
            loop  ;; label = @5
              local.get 3
              local.get 2
              i32.const 2
              i32.shl
              local.tee 1
              i32.add
              local.get 0
              local.get 1
              i32.add
              i32.load align=1
              local.tee 1
              i32.const 24
              i32.shl
              local.get 1
              i32.const 65280
              i32.and
              i32.const 8
              i32.shl
              i32.or
              local.get 1
              i32.const 8
              i32.shr_u
              i32.const 65280
              i32.and
              local.get 1
              i32.const 24
              i32.shr_u
              i32.or
              i32.or
              i32.store
              i32.const 1
              local.set 4
              local.get 2
              i32.const 1
              i32.add
              local.tee 2
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
            end
            br 3 (;@1;)
          end
          loop  ;; label = @4
            local.get 0
            local.get 1
            i32.const 2
            i32.shl
            i32.add
            local.set 4
            block (result i32)  ;; label = @5
              local.get 6
              i32.const 1
              i32.and
              i32.eqz
              if  ;; label = @6
                local.get 4
                i32.load offset=4 align=1
                local.tee 2
                i32.const 24
                i32.shl
                local.get 2
                i32.const 65280
                i32.and
                i32.const 8
                i32.shl
                i32.or
                local.get 2
                i32.const 8
                i32.shr_u
                i32.const 65280
                i32.and
                local.get 2
                i32.const 24
                i32.shr_u
                i32.or
                i32.or
                local.set 2
                local.get 4
                i32.load align=1
                local.tee 4
                i32.const 24
                i32.shl
                local.get 4
                i32.const 65280
                i32.and
                i32.const 8
                i32.shl
                i32.or
                local.get 4
                i32.const 8
                i32.shr_u
                i32.const 65280
                i32.and
                local.get 4
                i32.const 24
                i32.shr_u
                i32.or
                i32.or
                br 1 (;@5;)
              end
              local.get 4
              i32.load offset=4 align=1
              local.set 2
              local.get 4
              i32.load align=1
            end
            local.set 4
            local.get 3
            local.get 1
            i32.const 2
            i32.shl
            i32.add
            local.get 2
            if (result f32)  ;; label = @5
              local.get 4
              f32.convert_i32_u
              local.get 2
              f32.convert_i32_u
              f32.div
            else
              f32.const 0x0p+0 (;=0;)
            end
            f32.store
            i32.const 1
            local.set 4
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        local.get 6
        i32.const 1
        i32.and
        if  ;; label = @3
          loop  ;; label = @4
            local.get 0
            local.get 1
            i32.const 2
            i32.shl
            local.tee 2
            i32.add
            local.tee 4
            i32.load offset=4 align=1
            local.tee 6
            if (result f32)  ;; label = @5
              local.get 4
              i32.load align=1
              f32.convert_i32_u
              local.get 6
              f32.convert_i32_u
              f32.div
            else
              f32.const 0x0p+0 (;=0;)
            end
            local.set 8
            local.get 2
            local.get 3
            i32.add
            local.get 8
            f32.store
            i32.const 1
            local.set 4
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            br 3 (;@1;)
          end
          unreachable
        end
        loop  ;; label = @3
          local.get 0
          local.get 1
          i32.const 2
          i32.shl
          local.tee 4
          i32.add
          local.tee 6
          i32.load offset=4 align=1
          local.tee 2
          i32.const 24
          i32.shl
          local.get 2
          i32.const 65280
          i32.and
          i32.const 8
          i32.shl
          i32.or
          local.get 2
          i32.const 8
          i32.shr_u
          i32.const 65280
          i32.and
          local.get 2
          i32.const 24
          i32.shr_u
          i32.or
          i32.or
          local.tee 7
          if (result f32)  ;; label = @4
            local.get 6
            i32.load align=1
            local.tee 2
            i32.const 24
            i32.shl
            local.get 2
            i32.const 65280
            i32.and
            i32.const 8
            i32.shl
            i32.or
            local.get 2
            i32.const 8
            i32.shr_u
            i32.const 65280
            i32.and
            local.get 2
            i32.const 24
            i32.shr_u
            i32.or
            i32.or
            f32.convert_i32_u
            local.get 7
            f32.convert_i32_u
            f32.div
          else
            f32.const 0x0p+0 (;=0;)
          end
          local.set 8
          local.get 3
          local.get 4
          i32.add
          local.get 8
          f32.store
          i32.const 1
          local.set 4
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      i32.const 1
      local.set 4
      local.get 3
      local.get 0
      i32.load16_u align=1
      local.tee 0
      i32.const 8
      i32.shl
      local.get 0
      i32.const 8
      i32.shr_u
      i32.or
      i32.store16
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 1011
  ;; Public source: hb_blob_t* hb_data_wrapper_t<hb_face_t, 6u>::call_create<hb_blob_t, hb_table_lazy_loader_t<OT::OS2, 6u, true>>() const | third_party/externals/harfbuzz/src/hb-face.cc (shared by several files) | match: exact
  (func $fn_1011 (type 1) (param i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    i32.const 24
    i32.sub
    i32.load
    local.set 0
    local.get 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=8 align=8
    local.get 1
    i64.const 0
    i64.store offset=21 align=1
    local.get 1
    i64.const 0
    i64.store
    local.get 1
    i64.const 0
    i64.store offset=32
    local.get 1
    i32.const 1
    i32.store16 offset=40
    block  ;; label = @1
      local.get 0
      i32.load offset=24
      local.tee 2
      if  ;; label = @2
        local.get 0
        i32.const 1330851634
        local.get 0
        i32.load offset=28
        local.get 2
        call_indirect (type 5)
        local.tee 0
        br_if 1 (;@1;)
      end
      i32.const 810032
      local.set 0
    end
    local.get 1
    local.get 0
    call $fn_4608
    local.get 1
    i32.load offset=32
    local.tee 2
    if  ;; label = @1
      local.get 2
      call $via_font_collection_clear_caches_210
    end
    local.get 1
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 1012
  ;; Public source: OT::ClassDefFormat2_4<OT::Layout::SmallTypes>::intersects_class(hb_set_t const*, unsigned short) const | third_party/externals/harfbuzz/src/hb-ot-layout.cc (shared by several files) | match: close
  (func $fn_1012 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          br_if 0 (;@3;)
          local.get 3
          i32.const -1
          i32.store offset=4
          local.get 0
          i32.load16_u offset=2 align=1
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          local.get 4
          i32.const 8
          i32.shl
          local.get 4
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          local.tee 7
          i32.const 6
          i32.mul
          i32.add
          i32.const 4
          i32.add
          local.set 10
          local.get 1
          i32.const 12
          i32.add
          local.set 8
          i32.const -1
          local.set 4
          local.get 0
          i32.const 4
          i32.add
          local.tee 6
          local.set 9
          loop  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 4
                i32.const 1
                i32.add
                local.tee 5
                local.get 9
                i32.const 810682
                local.get 7
                select
                i32.load16_u align=1
                local.tee 11
                i32.const 8
                i32.shl
                local.get 11
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                i32.eq
                if  ;; label = @7
                  local.get 7
                  i32.eqz
                  if  ;; label = @8
                    i32.const 0
                    local.set 7
                    br 2 (;@6;)
                  end
                  local.get 9
                  i32.const 6
                  i32.add
                  local.set 9
                  local.get 7
                  i32.const 1
                  i32.sub
                  local.set 7
                  br 1 (;@6;)
                end
                block  ;; label = @7
                  local.get 1
                  i32.load8_u offset=48
                  i32.eqz
                  if  ;; label = @8
                    local.get 8
                    local.get 3
                    i32.const 4
                    i32.add
                    call $fn_221
                    local.get 3
                    i32.load offset=4
                    local.set 4
                    br_if 1 (;@7;)
                    br 3 (;@5;)
                  end
                  local.get 3
                  local.get 4
                  i32.store offset=12
                  local.get 3
                  local.get 4
                  i32.store offset=8
                  local.get 8
                  local.get 3
                  i32.const 8
                  i32.add
                  call $fn_221
                  drop
                  local.get 3
                  i32.load offset=8
                  local.get 5
                  i32.gt_u
                  if  ;; label = @8
                    local.get 5
                    local.set 4
                    br 1 (;@7;)
                  end
                  local.get 3
                  local.get 4
                  i32.store offset=8
                  local.get 8
                  local.get 3
                  i32.const 12
                  i32.add
                  local.get 3
                  i32.const 8
                  i32.add
                  call $fn_256
                  local.get 3
                  i32.load offset=8
                  i32.const 1
                  i32.add
                  local.tee 4
                  i32.const -1
                  i32.eq
                  br_if 4 (;@3;)
                end
                local.get 4
                local.get 6
                i32.load16_u align=1
                local.tee 5
                i32.const 8
                i32.shl
                local.get 5
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                i32.lt_u
                br_if 4 (;@2;)
                local.get 3
                local.get 6
                i32.load16_u offset=2 align=1
                local.tee 4
                i32.const 8
                i32.shl
                local.get 4
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                local.tee 4
                i32.store offset=4
              end
              local.get 6
              i32.const 6
              i32.add
              local.tee 6
              local.get 10
              i32.ne
              br_if 1 (;@4;)
            end
          end
          local.get 4
          i32.const -1
          i32.eq
          br_if 0 (;@3;)
          local.get 1
          i32.const 12
          i32.add
          local.set 5
          local.get 1
          i32.load8_u offset=48
          i32.eqz
          if  ;; label = @4
            local.get 5
            local.get 3
            i32.const 4
            i32.add
            call $fn_221
            br_if 2 (;@2;)
            br 1 (;@3;)
          end
          local.get 3
          local.get 4
          i32.store offset=12
          local.get 4
          i32.const -2
          i32.eq
          br_if 0 (;@3;)
          local.get 3
          local.get 4
          i32.store offset=8
          local.get 5
          local.get 3
          i32.const 8
          i32.add
          local.tee 6
          call $fn_221
          drop
          local.get 3
          i32.load offset=8
          local.get 4
          i32.const 1
          i32.add
          i32.gt_u
          br_if 1 (;@2;)
          local.get 3
          local.get 4
          i32.store offset=8
          local.get 5
          local.get 3
          i32.const 12
          i32.add
          local.get 6
          call $fn_256
          local.get 3
          i32.load offset=8
          i32.const -2
          i32.ne
          br_if 1 (;@2;)
        end
        i32.const 0
        local.set 8
        local.get 0
        i32.load16_u offset=2 align=1
        local.tee 4
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 4
        i32.const 8
        i32.shl
        local.get 4
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        i32.const 6
        i32.mul
        i32.add
        i32.const 4
        i32.add
        local.set 10
        local.get 1
        i32.const 12
        i32.add
        local.set 5
        local.get 0
        i32.const 4
        i32.add
        local.set 6
        loop  ;; label = @3
          block  ;; label = @4
            local.get 6
            i32.load16_u offset=4 align=1
            local.tee 0
            i32.const 8
            i32.shl
            local.get 0
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            local.get 2
            i32.ne
            br_if 0 (;@4;)
            local.get 6
            i32.load16_u offset=2 align=1
            local.set 9
            local.get 3
            local.get 6
            i32.load16_u align=1
            local.tee 0
            i32.const 8
            i32.shl
            local.get 0
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            local.tee 4
            i32.const 1
            i32.sub
            local.tee 0
            i32.store offset=4
            block  ;; label = @5
              local.get 1
              i32.load8_u offset=48
              i32.eqz
              if  ;; label = @6
                local.get 5
                local.get 3
                i32.const 4
                i32.add
                call $fn_221
                local.set 7
                local.get 3
                i32.load offset=4
                local.set 4
                br 1 (;@5;)
              end
              local.get 3
              local.get 0
              i32.store offset=12
              local.get 3
              local.get 0
              i32.store offset=8
              local.get 5
              local.get 3
              i32.const 8
              i32.add
              local.tee 11
              call $fn_221
              drop
              i32.const 1
              local.set 7
              local.get 3
              i32.load offset=8
              local.get 4
              i32.gt_u
              br_if 0 (;@5;)
              local.get 3
              local.get 0
              i32.store offset=8
              local.get 5
              local.get 3
              i32.const 12
              i32.add
              local.get 11
              call $fn_256
              local.get 3
              i32.load offset=8
              i32.const 1
              i32.add
              local.tee 4
              i32.const -1
              i32.ne
              local.set 7
            end
            local.get 7
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            local.get 9
            i32.const 8
            i32.shl
            local.get 9
            i32.const 65280
            i32.and
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            i32.le_u
            br_if 2 (;@2;)
          end
          local.get 6
          i32.const 6
          i32.add
          local.tee 6
          local.get 10
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      i32.const 1
      local.set 8
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 8)
  ;; Function 1013
  ;; Public source: OT::ClassDefFormat1_3<OT::Layout::SmallTypes>::intersects_class(hb_set_t const*, unsigned short) const | third_party/externals/harfbuzz/src/hb-ot-layout.cc (shared by several files) | match: close
  (func $fn_1013 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load16_u offset=4 align=1
    local.tee 9
    i32.const 8
    i32.shl
    local.get 9
    i32.const 8
    i32.shr_u
    i32.or
    i32.const 65535
    i32.and
    local.set 7
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          br_if 0 (;@3;)
          local.get 3
          i32.const -1
          i32.store offset=4
          local.get 1
          i32.const 12
          i32.add
          local.set 4
          block  ;; label = @4
            local.get 1
            i32.load8_u offset=48
            i32.eqz
            if  ;; label = @5
              local.get 4
              local.get 3
              i32.const 4
              i32.add
              call $fn_221
              i32.eqz
              br_if 3 (;@2;)
              local.get 3
              i32.load offset=4
              local.set 6
              br 1 (;@4;)
            end
            local.get 3
            i32.const -1
            i32.store offset=12
            local.get 3
            i32.const -1
            i32.store offset=8
            local.get 4
            local.get 3
            i32.const 8
            i32.add
            call $fn_221
            drop
            local.get 3
            i32.load offset=8
            if  ;; label = @5
              br 1 (;@4;)
            end
            local.get 3
            i32.const -1
            i32.store offset=8
            local.get 4
            local.get 3
            i32.const 12
            i32.add
            local.get 3
            i32.const 8
            i32.add
            call $fn_256
            local.get 3
            i32.load offset=8
            i32.const 1
            i32.add
            local.tee 6
            i32.const -1
            i32.eq
            br_if 2 (;@2;)
          end
          i32.const 1
          local.set 5
          local.get 6
          local.get 0
          i32.load16_u offset=2 align=1
          local.tee 8
          i32.const 8
          i32.shl
          local.get 8
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          local.tee 8
          i32.lt_u
          br_if 2 (;@1;)
          local.get 3
          local.get 7
          local.get 8
          i32.add
          local.tee 8
          i32.const 1
          i32.sub
          local.tee 6
          i32.store offset=4
          local.get 1
          i32.load8_u offset=48
          i32.eqz
          if  ;; label = @4
            local.get 4
            local.get 3
            i32.const 4
            i32.add
            call $fn_221
            i32.eqz
            br_if 1 (;@3;)
            br 3 (;@1;)
          end
          local.get 3
          local.get 6
          i32.store offset=12
          local.get 3
          local.get 6
          i32.store offset=8
          local.get 4
          local.get 3
          i32.const 8
          i32.add
          local.tee 10
          call $fn_221
          drop
          local.get 8
          local.get 3
          i32.load offset=8
          i32.lt_u
          br_if 2 (;@1;)
          local.get 3
          local.get 6
          i32.store offset=8
          local.get 4
          local.get 3
          i32.const 12
          i32.add
          local.get 10
          call $fn_256
          local.get 3
          i32.load offset=8
          i32.const -2
          i32.eq
          br_if 0 (;@3;)
          br 2 (;@1;)
        end
        local.get 9
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const 6
        i32.add
        local.set 11
        i32.const 1
        local.get 7
        local.get 7
        i32.const 1
        i32.le_u
        select
        local.set 12
        i32.const 0
        local.set 7
        loop  ;; label = @3
          block  ;; label = @4
            local.get 11
            local.get 7
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u align=1
            local.tee 4
            i32.const 8
            i32.shl
            local.get 4
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            local.get 2
            i32.ne
            br_if 0 (;@4;)
            local.get 7
            local.get 0
            i32.load16_u offset=2 align=1
            local.tee 4
            i32.const 8
            i32.shl
            local.get 4
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            i32.add
            local.tee 8
            i32.const 9
            i32.shr_u
            local.set 6
            local.get 1
            i32.load offset=32
            local.set 10
            block (result i32)  ;; label = @5
              i32.const 0
              block (result i32)  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  i32.load offset=28
                  local.tee 4
                  local.get 1
                  i32.atomic.load offset=20
                  local.tee 5
                  i32.le_u
                  br_if 0 (;@7;)
                  local.get 10
                  local.get 5
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 5
                  i32.load
                  local.get 6
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 1
                  i32.load offset=44
                  local.get 5
                  i32.load offset=4
                  i32.const 72
                  i32.mul
                  i32.add
                  br 1 (;@6;)
                end
                i32.const 0
                local.get 4
                i32.const 0
                i32.le_s
                br_if 1 (;@5;)
                drop
                local.get 4
                i32.const 1
                i32.sub
                local.set 4
                i32.const 0
                local.set 5
                block  ;; label = @7
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 10
                      local.get 4
                      local.get 5
                      i32.add
                      i32.const 1
                      i32.shr_u
                      local.tee 9
                      i32.const 3
                      i32.shl
                      i32.add
                      local.tee 13
                      i32.load
                      local.tee 14
                      local.get 6
                      i32.gt_s
                      if  ;; label = @10
                        local.get 9
                        i32.const 1
                        i32.sub
                        local.set 4
                        br 1 (;@9;)
                      end
                      local.get 6
                      local.get 14
                      i32.eq
                      br_if 2 (;@7;)
                      local.get 9
                      i32.const 1
                      i32.add
                      local.set 5
                    end
                    local.get 4
                    local.get 5
                    i32.ge_s
                    br_if 0 (;@8;)
                  end
                  i32.const 0
                  br 2 (;@5;)
                end
                local.get 1
                local.get 9
                i32.atomic.store offset=20
                local.get 1
                i32.load offset=44
                local.get 13
                i32.load offset=4
                i32.const 72
                i32.mul
                i32.add
              end
              local.tee 4
              i32.eqz
              br_if 0 (;@5;)
              drop
              local.get 4
              local.get 8
              i32.const 3
              i32.shr_u
              i32.const 56
              i32.and
              i32.add
              i64.load offset=8
              local.get 8
              i32.const 63
              i32.and
              i64.extend_i32_u
              i64.shr_u
              i32.wrap_i64
              i32.const 1
              i32.and
            end
            local.get 1
            i32.load8_u offset=48
            i32.eq
            br_if 0 (;@4;)
            i32.const 1
            local.set 5
            br 3 (;@1;)
          end
          local.get 7
          i32.const 1
          i32.add
          local.tee 7
          local.get 12
          i32.ne
          br_if 0 (;@3;)
        end
      end
      i32.const 0
      local.set 5
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 5)
  ;; Function 1014
  (func $fn_1014 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 13
    global.set 0
    local.get 0
    i32.const 160
    i32.add
    local.set 5
    block  ;; label = @1
      local.get 0
      i32.atomic.load offset=160
      local.tee 10
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        i32.load offset=56
        i32.eqz
        if  ;; label = @3
          i32.const 810032
          local.set 10
          br 2 (;@1;)
        end
        block  ;; label = @3
          local.get 5
          call $fn_1188
          local.tee 10
          if  ;; label = @4
            local.get 5
            i32.const 0
            local.get 10
            i32.atomic.rmw.cmpxchg
            i32.eqz
            br_if 3 (;@1;)
            local.get 10
            i32.const 810032
            i32.eq
            br_if 1 (;@3;)
            local.get 10
            call $via_font_collection_clear_caches_816
            br 1 (;@3;)
          end
          local.get 5
          i32.const 0
          i32.const 810032
          local.tee 10
          i32.atomic.rmw.cmpxchg
          i32.eqz
          br_if 2 (;@1;)
        end
        local.get 5
        i32.atomic.load
        local.tee 10
        i32.eqz
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 10
      i32.load offset=4
      local.get 1
      i32.le_u
      if  ;; label = @2
        i32.const 0
        local.set 0
        br 1 (;@1;)
      end
      local.get 13
      local.get 3
      i32.store offset=24
      local.get 13
      local.get 2
      i32.store offset=20
      local.get 13
      i32.const 0
      i32.store offset=12
      local.get 13
      local.get 4
      i32.const 0
      i32.ne
      i32.store8 offset=28
      local.get 13
      local.get 0
      i32.store offset=16
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=160
        local.tee 4
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 0
          i32.load offset=56
          i32.eqz
          if  ;; label = @4
            i32.const 810032
            local.set 4
            br 2 (;@2;)
          end
          block  ;; label = @4
            local.get 5
            call $fn_1188
            local.tee 4
            if  ;; label = @5
              local.get 5
              i32.const 0
              local.get 4
              i32.atomic.rmw.cmpxchg
              i32.eqz
              br_if 3 (;@2;)
              local.get 4
              i32.const 810032
              i32.eq
              br_if 1 (;@4;)
              local.get 4
              call $via_font_collection_clear_caches_816
              br 1 (;@4;)
            end
            local.get 5
            i32.const 0
            i32.const 810032
            local.tee 4
            i32.atomic.rmw.cmpxchg
            i32.eqz
            br_if 2 (;@2;)
          end
          local.get 5
          i32.atomic.load
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
        end
      end
      block  ;; label = @2
        i32.const 810032
        local.tee 10
        local.get 4
        i32.load
        local.tee 2
        i32.const 810032
        local.get 2
        select
        local.tee 2
        i32.load offset=12
        local.get 2
        i32.load offset=16
        i32.const 4
        i32.lt_u
        select
        local.tee 2
        i32.load16_u align=1
        i32.const 256
        i32.ne
        br_if 0 (;@2;)
        local.get 2
        i32.load16_u offset=8 align=1
        local.tee 3
        if (result i32)  ;; label = @3
          local.get 2
          local.get 3
          i32.const 8
          i32.shl
          local.get 3
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          i32.add
        else
          i32.const 810032
        end
        local.tee 2
        i32.load16_u align=1
        local.tee 3
        i32.const 8
        i32.shl
        local.get 3
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        local.get 1
        i32.le_u
        br_if 0 (;@2;)
        local.get 2
        local.get 1
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u offset=2 align=1
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 3
        i32.const 8
        i32.shl
        local.get 3
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        i32.add
        local.set 10
      end
      block  ;; label = @2
        local.get 5
        i32.atomic.load
        local.tee 4
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 0
          i32.load offset=56
          i32.eqz
          if  ;; label = @4
            i32.const 810032
            local.set 4
            br 2 (;@2;)
          end
          block  ;; label = @4
            local.get 5
            call $fn_1188
            local.tee 4
            if  ;; label = @5
              local.get 5
              i32.const 0
              local.get 4
              i32.atomic.rmw.cmpxchg
              i32.eqz
              br_if 3 (;@2;)
              local.get 4
              i32.const 810032
              i32.eq
              br_if 1 (;@4;)
              local.get 4
              call $via_font_collection_clear_caches_816
              br 1 (;@4;)
            end
            local.get 5
            i32.const 0
            i32.const 810032
            local.tee 4
            i32.atomic.rmw.cmpxchg
            i32.eqz
            br_if 2 (;@2;)
          end
          local.get 5
          i32.atomic.load
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
        end
      end
      local.get 4
      i32.load offset=4
      local.get 1
      i32.le_u
      if  ;; label = @2
        i32.const 0
        local.set 0
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 1
        i32.const 2
        i32.shl
        local.tee 3
        local.get 4
        i32.load offset=8
        i32.add
        i32.atomic.load
        local.tee 2
        br_if 0 (;@2;)
        i32.const 0
        local.set 0
        loop  ;; label = @3
          i32.const 810032
          local.get 4
          i32.load
          local.tee 2
          i32.const 810032
          local.get 2
          select
          local.tee 2
          i32.load offset=12
          local.get 2
          i32.load offset=16
          i32.const 4
          i32.lt_u
          select
          local.get 1
          call $fn_3124
          call $fn_2374
          local.tee 2
          i32.eqz
          br_if 2 (;@1;)
          local.get 4
          i32.load offset=8
          local.get 3
          i32.add
          i32.const 0
          local.get 2
          i32.atomic.rmw.cmpxchg
          i32.eqz
          br_if 1 (;@2;)
          local.get 2
          call $fn_1952
          local.get 2
          call $free
          local.get 4
          i32.load offset=8
          local.get 3
          i32.add
          i32.atomic.load
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
        end
      end
      i32.const 0
      local.set 1
      block  ;; label = @2
        local.get 13
        i32.const 12
        i32.add
        local.tee 3
        i32.load offset=12
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i64.load
        local.get 3
        i32.load offset=8
        i32.load
        local.tee 0
        i32.const 4
        i32.shr_u
        i32.const 63
        i32.and
        i64.extend_i32_u
        i64.shr_u
        i64.const 1
        i64.and
        i64.eqz
        br_if 0 (;@2;)
        local.get 2
        i64.load offset=8
        local.get 0
        i32.const 63
        i32.and
        i64.extend_i32_u
        i64.shr_u
        i64.const 1
        i64.and
        i64.eqz
        br_if 0 (;@2;)
        local.get 2
        i64.load offset=16
        local.get 0
        i32.const 6
        i32.shr_u
        i32.const 63
        i32.and
        i64.extend_i32_u
        i64.shr_u
        i64.const 1
        i64.and
        i64.eqz
        br_if 0 (;@2;)
        local.get 10
        i32.load16_u offset=4 align=1
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 10
        i32.load16_u align=1
        local.tee 1
        i32.const 8
        i32.shl
        local.get 1
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        local.set 4
        i32.const 1
        local.get 0
        i32.const 8
        i32.shl
        local.get 0
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        local.tee 0
        local.get 0
        i32.const 1
        i32.le_u
        select
        local.set 21
        local.get 10
        i32.const 6
        i32.add
        local.set 22
        i32.const 0
        local.set 0
        loop  ;; label = @3
          block (result i32)  ;; label = @4
            i32.const 810032
            local.get 22
            local.get 0
            i32.const 1
            i32.shl
            i32.add
            local.get 10
            i32.load16_u offset=4 align=1
            local.tee 1
            i32.const 8
            i32.shl
            local.get 1
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            local.get 0
            i32.le_u
            select
            i32.load16_u align=1
            local.tee 1
            if (result i32)  ;; label = @5
              local.get 10
              local.get 1
              i32.const 8
              i32.shl
              local.get 1
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              i32.add
            else
              i32.const 810032
            end
            local.set 2
            local.get 4
            local.set 1
            block  ;; label = @5
              block  ;; label = @6
                loop  ;; label = @7
                  block  ;; label = @8
                    i32.const 0
                    local.set 5
                    local.get 1
                    i32.const 7
                    i32.ne
                    if  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 1
                                  i32.const 1
                                  i32.sub
                                  br_table 0 (;@15;) 1 (;@14;) 2 (;@13;) 3 (;@12;) 4 (;@11;) 5 (;@10;) 9 (;@6;) 7 (;@8;) 9 (;@6;)
                                end
                                block (result i32)  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      local.get 2
                                      i32.load16_u align=1
                                      local.tee 1
                                      i32.const 8
                                      i32.shl
                                      local.get 1
                                      i32.const 8
                                      i32.shr_u
                                      i32.or
                                      i32.const 65535
                                      i32.and
                                      i32.const 1
                                      i32.sub
                                      br_table 0 (;@17;) 1 (;@16;) 11 (;@6;)
                                    end
                                    local.get 3
                                    i32.load offset=12
                                    i32.const 1
                                    i32.ne
                                    br_if 10 (;@6;)
                                    i32.const 810032
                                    local.get 2
                                    i32.load16_u offset=2 align=1
                                    local.tee 1
                                    i32.eqz
                                    br_if 1 (;@15;)
                                    drop
                                    local.get 2
                                    local.get 1
                                    i32.const 8
                                    i32.shl
                                    local.get 1
                                    i32.const 8
                                    i32.shr_u
                                    i32.or
                                    i32.const 65535
                                    i32.and
                                    i32.add
                                    br 1 (;@15;)
                                  end
                                  local.get 3
                                  i32.load offset=12
                                  i32.const 1
                                  i32.ne
                                  br_if 9 (;@6;)
                                  i32.const 810032
                                  local.get 2
                                  i32.load16_u offset=2 align=1
                                  local.tee 1
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  drop
                                  local.get 2
                                  local.get 1
                                  i32.const 8
                                  i32.shl
                                  local.get 1
                                  i32.const 8
                                  i32.shr_u
                                  i32.or
                                  i32.const 65535
                                  i32.and
                                  i32.add
                                end
                                local.get 3
                                i32.load offset=8
                                i32.load
                                call $fn_301
                                i32.const -1
                                i32.ne
                                br 10 (;@4;)
                              end
                              local.get 2
                              i32.load16_u align=1
                              i32.const 256
                              i32.ne
                              br_if 7 (;@6;)
                              local.get 3
                              i32.load offset=12
                              i32.const 1
                              i32.ne
                              br_if 7 (;@6;)
                              br 8 (;@5;)
                            end
                            local.get 2
                            i32.load16_u align=1
                            i32.const 256
                            i32.ne
                            br_if 6 (;@6;)
                            local.get 3
                            i32.load offset=12
                            i32.const 1
                            i32.ne
                            br_if 6 (;@6;)
                            br 7 (;@5;)
                          end
                          local.get 2
                          i32.load16_u align=1
                          i32.const 256
                          i32.ne
                          br_if 5 (;@6;)
                          local.get 2
                          i32.load16_u offset=2 align=1
                          local.tee 1
                          if (result i32)  ;; label = @12
                            local.get 2
                            local.get 1
                            i32.const 8
                            i32.shl
                            local.get 1
                            i32.const 8
                            i32.shr_u
                            i32.or
                            i32.const 65535
                            i32.and
                            i32.add
                          else
                            i32.const 810032
                          end
                          local.get 3
                          i32.load offset=8
                          i32.load
                          call $fn_301
                          local.tee 1
                          i32.const -1
                          i32.eq
                          br_if 5 (;@6;)
                          local.get 2
                          i32.load16_u offset=4 align=1
                          local.tee 5
                          i32.const 8
                          i32.shl
                          local.get 5
                          i32.const 8
                          i32.shr_u
                          i32.or
                          i32.const 65535
                          i32.and
                          local.get 1
                          i32.le_u
                          if (result i32)  ;; label = @12
                            i32.const 810032
                          else
                            local.get 2
                            local.get 1
                            i32.const 1
                            i32.shl
                            i32.add
                            i32.const 6
                            i32.add
                          end
                          i32.load16_u align=1
                          local.tee 1
                          i32.eqz
                          if  ;; label = @12
                            i32.const 810032
                            local.get 3
                            call $fn_4688
                            br 8 (;@4;)
                          end
                          local.get 2
                          local.get 1
                          i32.const 8
                          i32.shl
                          local.get 1
                          i32.const 8
                          i32.shr_u
                          i32.or
                          i32.const 65535
                          i32.and
                          i32.add
                          local.get 3
                          call $fn_4688
                          br 7 (;@4;)
                        end
                        block (result i32)  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 2
                                  i32.load16_u align=1
                                  local.tee 1
                                  i32.const 8
                                  i32.shl
                                  local.get 1
                                  i32.const 8
                                  i32.shr_u
                                  i32.or
                                  i32.const 65535
                                  i32.and
                                  i32.const 1
                                  i32.sub
                                  br_table 0 (;@15;) 1 (;@14;) 2 (;@13;) 3 (;@12;)
                                end
                                block (result i32)  ;; label = @15
                                  block  ;; label = @16
                                    local.get 2
                                    i32.load16_u offset=2 align=1
                                    local.tee 1
                                    if (result i32)  ;; label = @17
                                      local.get 2
                                      local.get 1
                                      i32.const 8
                                      i32.shl
                                      local.get 1
                                      i32.const 8
                                      i32.shr_u
                                      i32.or
                                      i32.const 65535
                                      i32.and
                                      i32.add
                                    else
                                      i32.const 810032
                                    end
                                    local.get 3
                                    i32.load offset=8
                                    i32.load
                                    call $fn_301
                                    local.tee 1
                                    local.get 2
                                    i32.load16_u offset=4 align=1
                                    local.tee 5
                                    i32.const 8
                                    i32.shl
                                    local.get 5
                                    i32.const 8
                                    i32.shr_u
                                    i32.or
                                    i32.const 65535
                                    i32.and
                                    i32.ge_u
                                    if (result i32)  ;; label = @17
                                      i32.const 810032
                                    else
                                      local.get 2
                                      local.get 1
                                      i32.const 1
                                      i32.shl
                                      i32.add
                                      i32.const 6
                                      i32.add
                                    end
                                    i32.load16_u align=1
                                    local.tee 1
                                    if (result i32)  ;; label = @17
                                      local.get 2
                                      local.get 1
                                      i32.const 8
                                      i32.shl
                                      local.get 1
                                      i32.const 8
                                      i32.shr_u
                                      i32.or
                                      i32.const 65535
                                      i32.and
                                      i32.add
                                    else
                                      i32.const 810032
                                    end
                                    local.tee 2
                                    i32.load16_u align=1
                                    local.tee 1
                                    if  ;; label = @17
                                      local.get 1
                                      i32.const 8
                                      i32.shl
                                      local.get 1
                                      i32.const 8
                                      i32.shr_u
                                      i32.or
                                      i32.const 65535
                                      i32.and
                                      local.set 7
                                      local.get 3
                                      i32.load offset=12
                                      local.set 6
                                      local.get 2
                                      local.set 1
                                      loop  ;; label = @18
                                        block  ;; label = @19
                                          local.get 6
                                          local.get 1
                                          i32.load16_u offset=2 align=1
                                          local.tee 5
                                          if (result i32)  ;; label = @20
                                            local.get 2
                                            local.get 5
                                            i32.const 8
                                            i32.shl
                                            local.get 5
                                            i32.const 8
                                            i32.shr_u
                                            i32.or
                                            i32.const 65535
                                            i32.and
                                            i32.add
                                          else
                                            i32.const 810032
                                          end
                                          local.tee 5
                                          i32.load16_u align=1
                                          local.tee 8
                                          i32.const 8
                                          i32.shl
                                          local.get 8
                                          i32.const 8
                                          i32.shr_u
                                          i32.or
                                          i32.const 65535
                                          i32.and
                                          local.tee 8
                                          i32.ne
                                          br_if 0 (;@19;)
                                          i32.const 1
                                          local.get 8
                                          i32.const 2
                                          i32.lt_u
                                          br_if 4 (;@15;)
                                          drop
                                          local.get 5
                                          i32.const 2
                                          i32.add
                                          local.set 9
                                          local.get 3
                                          i32.load offset=8
                                          local.set 11
                                          i32.const 1
                                          local.set 5
                                          loop  ;; label = @20
                                            local.get 11
                                            local.get 5
                                            i32.const 2
                                            i32.shl
                                            i32.add
                                            i32.load
                                            local.get 9
                                            local.get 5
                                            i32.const 1
                                            i32.shl
                                            i32.add
                                            i32.load16_u align=1
                                            local.tee 8
                                            i32.const 8
                                            i32.shl
                                            local.get 8
                                            i32.const 8
                                            i32.shr_u
                                            i32.or
                                            i32.const 65535
                                            i32.and
                                            i32.ne
                                            br_if 1 (;@19;)
                                            i32.const 1
                                            local.set 8
                                            local.get 6
                                            local.get 5
                                            i32.const 1
                                            i32.add
                                            local.tee 5
                                            i32.ne
                                            br_if 0 (;@20;)
                                          end
                                          br 3 (;@16;)
                                        end
                                        local.get 1
                                        i32.const 2
                                        i32.add
                                        local.set 1
                                        local.get 7
                                        i32.const 1
                                        i32.sub
                                        local.tee 7
                                        br_if 0 (;@18;)
                                      end
                                    end
                                    i32.const 0
                                    local.set 8
                                  end
                                  local.get 8
                                end
                                br 3 (;@11;)
                              end
                              block (result i32)  ;; label = @14
                                local.get 3
                                i32.load offset=8
                                i32.load
                                local.set 1
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      local.get 2
                                      i32.load16_u offset=4 align=1
                                      local.tee 7
                                      if (result i32)  ;; label = @18
                                        local.get 2
                                        local.get 7
                                        i32.const 8
                                        i32.shl
                                        local.get 7
                                        i32.const 8
                                        i32.shr_u
                                        i32.or
                                        i32.const 65535
                                        i32.and
                                        i32.add
                                      else
                                        i32.const 810032
                                      end
                                      local.tee 7
                                      i32.load16_u align=1
                                      local.tee 6
                                      i32.const 8
                                      i32.shl
                                      local.get 6
                                      i32.const 8
                                      i32.shr_u
                                      i32.or
                                      i32.const 65535
                                      i32.and
                                      i32.const 1
                                      i32.sub
                                      br_table 0 (;@17;) 1 (;@16;) 2 (;@15;)
                                    end
                                    local.get 1
                                    local.get 7
                                    i32.load16_u offset=2 align=1
                                    local.tee 1
                                    i32.const 8
                                    i32.shl
                                    local.get 1
                                    i32.const 8
                                    i32.shr_u
                                    i32.or
                                    i32.const 65535
                                    i32.and
                                    i32.sub
                                    local.tee 1
                                    local.get 7
                                    i32.load16_u offset=4 align=1
                                    local.tee 5
                                    i32.const 8
                                    i32.shl
                                    local.get 5
                                    i32.const 8
                                    i32.shr_u
                                    i32.or
                                    i32.const 65535
                                    i32.and
                                    i32.ge_u
                                    if (result i32)  ;; label = @17
                                      i32.const 810032
                                    else
                                      local.get 7
                                      local.get 1
                                      i32.const 1
                                      i32.shl
                                      i32.add
                                      i32.const 6
                                      i32.add
                                    end
                                    i32.load16_u align=1
                                    local.tee 1
                                    i32.const 8
                                    i32.shl
                                    local.get 1
                                    i32.const 8
                                    i32.shr_u
                                    i32.or
                                    local.set 5
                                    br 1 (;@15;)
                                  end
                                  block (result i32)  ;; label = @16
                                    i32.const 810682
                                    local.get 7
                                    i32.load16_u offset=2 align=1
                                    local.tee 5
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    drop
                                    local.get 7
                                    i32.const 4
                                    i32.add
                                    local.set 9
                                    local.get 5
                                    i32.const 8
                                    i32.shl
                                    local.get 5
                                    i32.const 8
                                    i32.shr_u
                                    i32.or
                                    i32.const 65535
                                    i32.and
                                    i32.const 1
                                    i32.sub
                                    local.set 5
                                    i32.const 0
                                    local.set 6
                                    loop  ;; label = @17
                                      block  ;; label = @18
                                        local.get 9
                                        local.get 5
                                        local.get 6
                                        i32.add
                                        i32.const 1
                                        i32.shr_u
                                        local.tee 8
                                        i32.const 6
                                        i32.mul
                                        i32.add
                                        local.tee 11
                                        i32.load16_u align=1
                                        local.tee 12
                                        i32.const 8
                                        i32.shl
                                        local.get 12
                                        i32.const 8
                                        i32.shr_u
                                        i32.or
                                        i32.const 65535
                                        i32.and
                                        local.get 1
                                        i32.le_u
                                        if  ;; label = @19
                                          local.get 11
                                          i32.load16_u offset=2 align=1
                                          local.tee 6
                                          i32.const 8
                                          i32.shl
                                          local.get 6
                                          i32.const 8
                                          i32.shr_u
                                          i32.or
                                          i32.const 65535
                                          i32.and
                                          local.get 1
                                          i32.lt_u
                                          if  ;; label = @20
                                            local.get 8
                                            i32.const 1
                                            i32.add
                                            local.set 6
                                            br 2 (;@18;)
                                          end
                                          local.get 9
                                          local.get 8
                                          i32.const 6
                                          i32.mul
                                          i32.add
                                          br 3 (;@16;)
                                        end
                                        local.get 8
                                        i32.const 1
                                        i32.sub
                                        local.set 5
                                      end
                                      local.get 5
                                      local.get 6
                                      i32.ge_s
                                      br_if 0 (;@17;)
                                    end
                                    i32.const 810682
                                  end
                                  i32.load16_u offset=4 align=1
                                  local.tee 1
                                  i32.const 8
                                  i32.shl
                                  local.get 1
                                  i32.const 8
                                  i32.shr_u
                                  i32.or
                                  local.set 5
                                end
                                block  ;; label = @15
                                  local.get 5
                                  i32.const 65535
                                  i32.and
                                  local.get 2
                                  i32.load16_u offset=6 align=1
                                  local.tee 1
                                  i32.const 8
                                  i32.shl
                                  local.get 1
                                  i32.const 8
                                  i32.shr_u
                                  i32.or
                                  i32.const 65535
                                  i32.and
                                  i32.ge_u
                                  if (result i32)  ;; label = @16
                                    i32.const 810032
                                  else
                                    local.get 2
                                    local.get 5
                                    i32.const 65535
                                    i32.and
                                    i32.const 1
                                    i32.shl
                                    i32.add
                                    i32.const 8
                                    i32.add
                                  end
                                  i32.load16_u align=1
                                  local.tee 1
                                  if (result i32)  ;; label = @16
                                    local.get 2
                                    local.get 1
                                    i32.const 8
                                    i32.shl
                                    local.get 1
                                    i32.const 8
                                    i32.shr_u
                                    i32.or
                                    i32.const 65535
                                    i32.and
                                    i32.add
                                  else
                                    i32.const 810032
                                  end
                                  local.tee 2
                                  i32.load16_u align=1
                                  local.tee 1
                                  if  ;; label = @16
                                    local.get 1
                                    i32.const 8
                                    i32.shl
                                    local.get 1
                                    i32.const 8
                                    i32.shr_u
                                    i32.or
                                    i32.const 65535
                                    i32.and
                                    local.set 12
                                    local.get 7
                                    i32.const 6
                                    i32.add
                                    local.set 16
                                    local.get 7
                                    i32.const 4
                                    i32.add
                                    local.set 17
                                    local.get 2
                                    local.set 1
                                    loop  ;; label = @17
                                      block  ;; label = @18
                                        local.get 1
                                        i32.load16_u offset=2 align=1
                                        local.tee 5
                                        if (result i32)  ;; label = @19
                                          local.get 2
                                          local.get 5
                                          i32.const 8
                                          i32.shl
                                          local.get 5
                                          i32.const 8
                                          i32.shr_u
                                          i32.or
                                          i32.const 65535
                                          i32.and
                                          i32.add
                                        else
                                          i32.const 810032
                                        end
                                        local.tee 5
                                        i32.load16_u align=1
                                        local.tee 6
                                        i32.const 8
                                        i32.shl
                                        local.get 6
                                        i32.const 8
                                        i32.shr_u
                                        i32.or
                                        i32.const 65535
                                        i32.and
                                        local.tee 14
                                        local.get 3
                                        i32.load offset=12
                                        i32.ne
                                        br_if 0 (;@18;)
                                        i32.const 1
                                        local.set 8
                                        block  ;; label = @19
                                          local.get 14
                                          i32.const 2
                                          i32.ge_u
                                          if  ;; label = @20
                                            local.get 5
                                            i32.const 2
                                            i32.add
                                            local.set 18
                                            br 1 (;@19;)
                                          end
                                          i32.const 1
                                          br 5 (;@14;)
                                        end
                                        loop  ;; label = @19
                                          local.get 18
                                          local.get 8
                                          i32.const 1
                                          i32.shl
                                          i32.add
                                          i32.load16_u align=1
                                          local.tee 5
                                          i32.const 8
                                          i32.shl
                                          local.get 5
                                          i32.const 8
                                          i32.shr_u
                                          i32.or
                                          local.get 3
                                          i32.load offset=8
                                          local.get 8
                                          i32.const 2
                                          i32.shl
                                          i32.add
                                          i32.load
                                          local.set 11
                                          i32.const 0
                                          local.set 5
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                local.get 7
                                                i32.load16_u align=1
                                                local.tee 6
                                                i32.const 8
                                                i32.shl
                                                local.get 6
                                                i32.const 8
                                                i32.shr_u
                                                i32.or
                                                i32.const 65535
                                                i32.and
                                                i32.const 1
                                                i32.sub
                                                br_table 0 (;@22;) 1 (;@21;) 2 (;@20;)
                                              end
                                              local.get 11
                                              local.get 7
                                              i32.load16_u offset=2 align=1
                                              local.tee 5
                                              i32.const 8
                                              i32.shl
                                              local.get 5
                                              i32.const 8
                                              i32.shr_u
                                              i32.or
                                              i32.const 65535
                                              i32.and
                                              i32.sub
                                              local.tee 5
                                              local.get 7
                                              i32.load16_u offset=4 align=1
                                              local.tee 6
                                              i32.const 8
                                              i32.shl
                                              local.get 6
                                              i32.const 8
                                              i32.shr_u
                                              i32.or
                                              i32.const 65535
                                              i32.and
                                              i32.ge_u
                                              if (result i32)  ;; label = @22
                                                i32.const 810032
                                              else
                                                local.get 16
                                                local.get 5
                                                i32.const 1
                                                i32.shl
                                                i32.add
                                              end
                                              i32.load16_u align=1
                                              local.tee 5
                                              i32.const 8
                                              i32.shl
                                              local.get 5
                                              i32.const 8
                                              i32.shr_u
                                              i32.or
                                              local.set 5
                                              br 1 (;@20;)
                                            end
                                            block  ;; label = @21
                                              local.get 7
                                              i32.load16_u offset=2 align=1
                                              local.tee 5
                                              i32.eqz
                                              if  ;; label = @22
                                                i32.const 810682
                                                local.set 9
                                                br 1 (;@21;)
                                              end
                                              local.get 5
                                              i32.const 8
                                              i32.shl
                                              local.get 5
                                              i32.const 8
                                              i32.shr_u
                                              i32.or
                                              i32.const 65535
                                              i32.and
                                              i32.const 1
                                              i32.sub
                                              local.set 5
                                              i32.const 0
                                              local.set 6
                                              loop  ;; label = @22
                                                block  ;; label = @23
                                                  local.get 17
                                                  local.get 5
                                                  local.get 6
                                                  i32.add
                                                  i32.const 1
                                                  i32.shr_u
                                                  local.tee 15
                                                  i32.const 6
                                                  i32.mul
                                                  i32.add
                                                  local.tee 9
                                                  i32.load16_u align=1
                                                  local.tee 20
                                                  i32.const 8
                                                  i32.shl
                                                  local.get 20
                                                  i32.const 8
                                                  i32.shr_u
                                                  i32.or
                                                  i32.const 65535
                                                  i32.and
                                                  local.get 11
                                                  i32.le_u
                                                  if  ;; label = @24
                                                    local.get 11
                                                    local.get 9
                                                    i32.load16_u offset=2 align=1
                                                    local.tee 6
                                                    i32.const 8
                                                    i32.shl
                                                    local.get 6
                                                    i32.const 8
                                                    i32.shr_u
                                                    i32.or
                                                    i32.const 65535
                                                    i32.and
                                                    i32.le_u
                                                    br_if 3 (;@21;)
                                                    local.get 15
                                                    i32.const 1
                                                    i32.add
                                                    local.set 6
                                                    br 1 (;@23;)
                                                  end
                                                  local.get 15
                                                  i32.const 1
                                                  i32.sub
                                                  local.set 5
                                                end
                                                local.get 5
                                                local.get 6
                                                i32.ge_s
                                                br_if 0 (;@22;)
                                              end
                                              i32.const 810682
                                              local.set 9
                                            end
                                            local.get 9
                                            i32.load16_u offset=4 align=1
                                            local.tee 5
                                            i32.const 8
                                            i32.shl
                                            local.get 5
                                            i32.const 8
                                            i32.shr_u
                                            i32.or
                                            local.set 5
                                          end
                                          i32.const 65535
                                          i32.and
                                          local.get 5
                                          i32.const 65535
                                          i32.and
                                          i32.ne
                                          br_if 1 (;@18;)
                                          i32.const 1
                                          local.set 5
                                          local.get 14
                                          local.get 8
                                          i32.const 1
                                          i32.add
                                          local.tee 8
                                          i32.ne
                                          br_if 0 (;@19;)
                                        end
                                        br 3 (;@15;)
                                      end
                                      local.get 1
                                      i32.const 2
                                      i32.add
                                      local.set 1
                                      local.get 12
                                      i32.const 1
                                      i32.sub
                                      local.tee 12
                                      br_if 0 (;@17;)
                                    end
                                  end
                                  i32.const 0
                                  local.set 5
                                end
                                local.get 5
                              end
                              br 2 (;@11;)
                            end
                            local.get 2
                            i32.load16_u offset=2 align=1
                            local.tee 1
                            i32.const 8
                            i32.shl
                            local.get 1
                            i32.const 8
                            i32.shr_u
                            i32.or
                            local.tee 1
                            i32.const 65535
                            i32.and
                            local.tee 7
                            local.get 3
                            i32.load offset=12
                            i32.ne
                            br_if 0 (;@12;)
                            i32.const 1
                            local.set 5
                            local.get 1
                            i32.const 65535
                            i32.and
                            i32.const 2
                            i32.lt_u
                            br_if 0 (;@12;)
                            local.get 2
                            i32.const 6
                            i32.add
                            local.set 6
                            i32.const 1
                            local.set 1
                            loop  ;; label = @13
                              local.get 2
                              local.get 6
                              local.get 1
                              i32.const 1
                              i32.shl
                              i32.add
                              i32.load16_u align=1
                              local.tee 5
                              i32.const 8
                              i32.shl
                              local.get 5
                              i32.const 8
                              i32.shr_u
                              i32.or
                              i32.const 65535
                              i32.and
                              i32.add
                              i32.const 810032
                              local.get 5
                              select
                              local.get 3
                              i32.load offset=8
                              local.get 1
                              i32.const 2
                              i32.shl
                              i32.add
                              i32.load
                              call $fn_301
                              local.tee 8
                              i32.const -1
                              i32.ne
                              local.set 5
                              local.get 8
                              i32.const -1
                              i32.eq
                              br_if 1 (;@12;)
                              local.get 1
                              i32.const 1
                              i32.add
                              local.tee 1
                              local.get 7
                              i32.ne
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 5
                        end
                        br 6 (;@4;)
                      end
                      block (result i32)  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 2
                                i32.load16_u align=1
                                local.tee 1
                                i32.const 8
                                i32.shl
                                local.get 1
                                i32.const 8
                                i32.shr_u
                                i32.or
                                i32.const 65535
                                i32.and
                                i32.const 1
                                i32.sub
                                br_table 0 (;@14;) 1 (;@13;) 2 (;@12;) 3 (;@11;)
                              end
                              block (result i32)  ;; label = @14
                                block  ;; label = @15
                                  local.get 2
                                  i32.load16_u offset=2 align=1
                                  local.tee 1
                                  if (result i32)  ;; label = @16
                                    local.get 2
                                    local.get 1
                                    i32.const 8
                                    i32.shl
                                    local.get 1
                                    i32.const 8
                                    i32.shr_u
                                    i32.or
                                    i32.const 65535
                                    i32.and
                                    i32.add
                                  else
                                    i32.const 810032
                                  end
                                  local.get 3
                                  i32.load offset=8
                                  i32.load
                                  call $fn_301
                                  local.tee 1
                                  local.get 2
                                  i32.load16_u offset=4 align=1
                                  local.tee 5
                                  i32.const 8
                                  i32.shl
                                  local.get 5
                                  i32.const 8
                                  i32.shr_u
                                  i32.or
                                  i32.const 65535
                                  i32.and
                                  i32.ge_u
                                  if (result i32)  ;; label = @16
                                    i32.const 810032
                                  else
                                    local.get 2
                                    local.get 1
                                    i32.const 1
                                    i32.shl
                                    i32.add
                                    i32.const 6
                                    i32.add
                                  end
                                  i32.load16_u align=1
                                  local.tee 1
                                  if (result i32)  ;; label = @16
                                    local.get 2
                                    local.get 1
                                    i32.const 8
                                    i32.shl
                                    local.get 1
                                    i32.const 8
                                    i32.shr_u
                                    i32.or
                                    i32.const 65535
                                    i32.and
                                    i32.add
                                  else
                                    i32.const 810032
                                  end
                                  local.tee 2
                                  i32.load16_u align=1
                                  local.tee 1
                                  if  ;; label = @16
                                    local.get 1
                                    i32.const 8
                                    i32.shl
                                    local.get 1
                                    i32.const 8
                                    i32.shr_u
                                    i32.or
                                    i32.const 65535
                                    i32.and
                                    local.set 6
                                    local.get 3
                                    i32.load8_u offset=16
                                    i32.const 1
                                    i32.and
                                    local.set 11
                                    local.get 2
                                    local.set 1
                                    loop  ;; label = @17
                                      block  ;; label = @18
                                        local.get 1
                                        i32.load16_u offset=2 align=1
                                        local.tee 5
                                        if (result i32)  ;; label = @19
                                          local.get 2
                                          local.get 5
                                          i32.const 8
                                          i32.shl
                                          local.get 5
                                          i32.const 8
                                          i32.shr_u
                                          i32.or
                                          i32.const 65535
                                          i32.and
                                          i32.add
                                        else
                                          i32.const 810032
                                        end
                                        local.tee 5
                                        i32.load16_u align=1
                                        local.tee 7
                                        i32.const 8
                                        i32.shl
                                        local.get 7
                                        i32.const 8
                                        i32.shr_u
                                        i32.or
                                        local.tee 9
                                        i32.const 65535
                                        i32.and
                                        i32.const 1
                                        i32.shl
                                        local.get 5
                                        i32.add
                                        i32.const 2
                                        i32.add
                                        local.tee 8
                                        local.get 8
                                        i32.load16_u align=1
                                        local.tee 5
                                        i32.const 8
                                        i32.shl
                                        local.get 5
                                        i32.const 8
                                        i32.shr_u
                                        i32.or
                                        i32.const 65535
                                        i32.and
                                        local.tee 7
                                        i32.const 1
                                        i32.shl
                                        i32.const 2
                                        local.get 5
                                        select
                                        i32.add
                                        i32.load16_u align=1
                                        local.tee 5
                                        i32.const 8
                                        i32.shl
                                        local.get 5
                                        i32.const 8
                                        i32.shr_u
                                        i32.or
                                        local.get 9
                                        i32.or
                                        i32.const 65535
                                        i32.and
                                        i32.const 0
                                        local.get 11
                                        select
                                        br_if 0 (;@18;)
                                        local.get 3
                                        i32.load offset=12
                                        local.get 7
                                        i32.ne
                                        br_if 0 (;@18;)
                                        i32.const 1
                                        local.get 7
                                        i32.const 2
                                        i32.lt_u
                                        br_if 4 (;@14;)
                                        drop
                                        local.get 3
                                        i32.load offset=8
                                        local.set 12
                                        i32.const 1
                                        local.set 5
                                        loop  ;; label = @19
                                          local.get 12
                                          local.get 5
                                          i32.const 2
                                          i32.shl
                                          i32.add
                                          i32.load
                                          local.get 8
                                          local.get 5
                                          i32.const 1
                                          i32.shl
                                          i32.add
                                          i32.load16_u align=1
                                          local.tee 9
                                          i32.const 8
                                          i32.shl
                                          local.get 9
                                          i32.const 8
                                          i32.shr_u
                                          i32.or
                                          i32.const 65535
                                          i32.and
                                          i32.ne
                                          br_if 1 (;@18;)
                                          i32.const 1
                                          local.set 9
                                          local.get 7
                                          local.get 5
                                          i32.const 1
                                          i32.add
                                          local.tee 5
                                          i32.ne
                                          br_if 0 (;@19;)
                                        end
                                        br 3 (;@15;)
                                      end
                                      local.get 1
                                      i32.const 2
                                      i32.add
                                      local.set 1
                                      local.get 6
                                      i32.const 1
                                      i32.sub
                                      local.tee 6
                                      br_if 0 (;@17;)
                                    end
                                  end
                                  i32.const 0
                                  local.set 9
                                end
                                local.get 9
                              end
                              br 3 (;@10;)
                            end
                            block (result i32)  ;; label = @13
                              local.get 3
                              i32.load offset=8
                              i32.load
                              local.set 1
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    local.get 2
                                    i32.load16_u offset=6 align=1
                                    local.tee 7
                                    if (result i32)  ;; label = @17
                                      local.get 2
                                      local.get 7
                                      i32.const 8
                                      i32.shl
                                      local.get 7
                                      i32.const 8
                                      i32.shr_u
                                      i32.or
                                      i32.const 65535
                                      i32.and
                                      i32.add
                                    else
                                      i32.const 810032
                                    end
                                    local.tee 7
                                    i32.load16_u align=1
                                    local.tee 6
                                    i32.const 8
                                    i32.shl
                                    local.get 6
                                    i32.const 8
                                    i32.shr_u
                                    i32.or
                                    i32.const 65535
                                    i32.and
                                    i32.const 1
                                    i32.sub
                                    br_table 0 (;@16;) 1 (;@15;) 2 (;@14;)
                                  end
                                  local.get 1
                                  local.get 7
                                  i32.load16_u offset=2 align=1
                                  local.tee 1
                                  i32.const 8
                                  i32.shl
                                  local.get 1
                                  i32.const 8
                                  i32.shr_u
                                  i32.or
                                  i32.const 65535
                                  i32.and
                                  i32.sub
                                  local.tee 1
                                  local.get 7
                                  i32.load16_u offset=4 align=1
                                  local.tee 5
                                  i32.const 8
                                  i32.shl
                                  local.get 5
                                  i32.const 8
                                  i32.shr_u
                                  i32.or
                                  i32.const 65535
                                  i32.and
                                  i32.ge_u
                                  if (result i32)  ;; label = @16
                                    i32.const 810032
                                  else
                                    local.get 7
                                    local.get 1
                                    i32.const 1
                                    i32.shl
                                    i32.add
                                    i32.const 6
                                    i32.add
                                  end
                                  i32.load16_u align=1
                                  local.tee 1
                                  i32.const 8
                                  i32.shl
                                  local.get 1
                                  i32.const 8
                                  i32.shr_u
                                  i32.or
                                  local.set 5
                                  br 1 (;@14;)
                                end
                                block (result i32)  ;; label = @15
                                  i32.const 810682
                                  local.get 7
                                  i32.load16_u offset=2 align=1
                                  local.tee 5
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  drop
                                  local.get 7
                                  i32.const 4
                                  i32.add
                                  local.set 9
                                  local.get 5
                                  i32.const 8
                                  i32.shl
                                  local.get 5
                                  i32.const 8
                                  i32.shr_u
                                  i32.or
                                  i32.const 65535
                                  i32.and
                                  i32.const 1
                                  i32.sub
                                  local.set 5
                                  i32.const 0
                                  local.set 6
                                  loop  ;; label = @16
                                    block  ;; label = @17
                                      local.get 9
                                      local.get 5
                                      local.get 6
                                      i32.add
                                      i32.const 1
                                      i32.shr_u
                                      local.tee 8
                                      i32.const 6
                                      i32.mul
                                      i32.add
                                      local.tee 11
                                      i32.load16_u align=1
                                      local.tee 12
                                      i32.const 8
                                      i32.shl
                                      local.get 12
                                      i32.const 8
                                      i32.shr_u
                                      i32.or
                                      i32.const 65535
                                      i32.and
                                      local.get 1
                                      i32.le_u
                                      if  ;; label = @18
                                        local.get 11
                                        i32.load16_u offset=2 align=1
                                        local.tee 6
                                        i32.const 8
                                        i32.shl
                                        local.get 6
                                        i32.const 8
                                        i32.shr_u
                                        i32.or
                                        i32.const 65535
                                        i32.and
                                        local.get 1
                                        i32.lt_u
                                        if  ;; label = @19
                                          local.get 8
                                          i32.const 1
                                          i32.add
                                          local.set 6
                                          br 2 (;@17;)
                                        end
                                        local.get 9
                                        local.get 8
                                        i32.const 6
                                        i32.mul
                                        i32.add
                                        br 3 (;@15;)
                                      end
                                      local.get 8
                                      i32.const 1
                                      i32.sub
                                      local.set 5
                                    end
                                    local.get 5
                                    local.get 6
                                    i32.ge_s
                                    br_if 0 (;@16;)
                                  end
                                  i32.const 810682
                                end
                                i32.load16_u offset=4 align=1
                                local.tee 1
                                i32.const 8
                                i32.shl
                                local.get 1
                                i32.const 8
                                i32.shr_u
                                i32.or
                                local.set 5
                              end
                              block  ;; label = @14
                                local.get 5
                                i32.const 65535
                                i32.and
                                local.get 2
                                i32.load16_u offset=10 align=1
                                local.tee 1
                                i32.const 8
                                i32.shl
                                local.get 1
                                i32.const 8
                                i32.shr_u
                                i32.or
                                i32.const 65535
                                i32.and
                                i32.ge_u
                                if (result i32)  ;; label = @15
                                  i32.const 810032
                                else
                                  local.get 2
                                  local.get 5
                                  i32.const 65535
                                  i32.and
                                  i32.const 1
                                  i32.shl
                                  i32.add
                                  i32.const 12
                                  i32.add
                                end
                                i32.load16_u align=1
                                local.tee 1
                                if (result i32)  ;; label = @15
                                  local.get 2
                                  local.get 1
                                  i32.const 8
                                  i32.shl
                                  local.get 1
                                  i32.const 8
                                  i32.shr_u
                                  i32.or
                                  i32.const 65535
                                  i32.and
                                  i32.add
                                else
                                  i32.const 810032
                                end
                                local.tee 2
                                i32.load16_u align=1
                                local.tee 1
                                if  ;; label = @15
                                  local.get 1
                                  i32.const 8
                                  i32.shl
                                  local.get 1
                                  i32.const 8
                                  i32.shr_u
                                  i32.or
                                  i32.const 65535
                                  i32.and
                                  local.set 14
                                  local.get 7
                                  i32.const 6
                                  i32.add
                                  local.set 17
                                  local.get 7
                                  i32.const 4
                                  i32.add
                                  local.set 18
                                  local.get 2
                                  local.set 1
                                  loop  ;; label = @16
                                    block  ;; label = @17
                                      local.get 1
                                      i32.load16_u offset=2 align=1
                                      local.tee 5
                                      if (result i32)  ;; label = @18
                                        local.get 2
                                        local.get 5
                                        i32.const 8
                                        i32.shl
                                        local.get 5
                                        i32.const 8
                                        i32.shr_u
                                        i32.or
                                        i32.const 65535
                                        i32.and
                                        i32.add
                                      else
                                        i32.const 810032
                                      end
                                      local.tee 5
                                      i32.load16_u align=1
                                      local.tee 6
                                      i32.const 8
                                      i32.shl
                                      local.get 6
                                      i32.const 8
                                      i32.shr_u
                                      i32.or
                                      local.tee 6
                                      i32.const 65535
                                      i32.and
                                      i32.const 1
                                      i32.shl
                                      local.get 5
                                      i32.add
                                      i32.const 2
                                      i32.add
                                      local.tee 15
                                      local.get 15
                                      i32.load16_u align=1
                                      local.tee 5
                                      i32.const 8
                                      i32.shl
                                      local.get 5
                                      i32.const 8
                                      i32.shr_u
                                      i32.or
                                      i32.const 65535
                                      i32.and
                                      local.tee 11
                                      i32.const 1
                                      i32.shl
                                      i32.const 2
                                      local.get 5
                                      select
                                      i32.add
                                      i32.load16_u align=1
                                      local.tee 5
                                      i32.const 8
                                      i32.shl
                                      local.get 5
                                      i32.const 8
                                      i32.shr_u
                                      i32.or
                                      local.get 6
                                      i32.or
                                      i32.const 65535
                                      i32.and
                                      if  ;; label = @18
                                        local.get 3
                                        i32.load8_u offset=16
                                        i32.const 1
                                        i32.and
                                        br_if 1 (;@17;)
                                      end
                                      local.get 3
                                      i32.load offset=12
                                      local.get 11
                                      i32.ne
                                      br_if 0 (;@17;)
                                      i32.const 1
                                      local.set 8
                                      i32.const 1
                                      local.get 11
                                      i32.const 2
                                      i32.lt_u
                                      br_if 4 (;@13;)
                                      drop
                                      loop  ;; label = @18
                                        local.get 15
                                        local.get 8
                                        i32.const 1
                                        i32.shl
                                        i32.add
                                        i32.load16_u align=1
                                        local.tee 5
                                        i32.const 8
                                        i32.shl
                                        local.get 5
                                        i32.const 8
                                        i32.shr_u
                                        i32.or
                                        local.get 3
                                        i32.load offset=8
                                        local.get 8
                                        i32.const 2
                                        i32.shl
                                        i32.add
                                        i32.load
                                        local.set 12
                                        i32.const 0
                                        local.set 5
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              local.get 7
                                              i32.load16_u align=1
                                              local.tee 6
                                              i32.const 8
                                              i32.shl
                                              local.get 6
                                              i32.const 8
                                              i32.shr_u
                                              i32.or
                                              i32.const 65535
                                              i32.and
                                              i32.const 1
                                              i32.sub
                                              br_table 0 (;@21;) 1 (;@20;) 2 (;@19;)
                                            end
                                            local.get 12
                                            local.get 7
                                            i32.load16_u offset=2 align=1
                                            local.tee 5
                                            i32.const 8
                                            i32.shl
                                            local.get 5
                                            i32.const 8
                                            i32.shr_u
                                            i32.or
                                            i32.const 65535
                                            i32.and
                                            i32.sub
                                            local.tee 5
                                            local.get 7
                                            i32.load16_u offset=4 align=1
                                            local.tee 6
                                            i32.const 8
                                            i32.shl
                                            local.get 6
                                            i32.const 8
                                            i32.shr_u
                                            i32.or
                                            i32.const 65535
                                            i32.and
                                            i32.ge_u
                                            if (result i32)  ;; label = @21
                                              i32.const 810032
                                            else
                                              local.get 17
                                              local.get 5
                                              i32.const 1
                                              i32.shl
                                              i32.add
                                            end
                                            i32.load16_u align=1
                                            local.tee 5
                                            i32.const 8
                                            i32.shl
                                            local.get 5
                                            i32.const 8
                                            i32.shr_u
                                            i32.or
                                            local.set 5
                                            br 1 (;@19;)
                                          end
                                          block  ;; label = @20
                                            local.get 7
                                            i32.load16_u offset=2 align=1
                                            local.tee 5
                                            i32.eqz
                                            if  ;; label = @21
                                              i32.const 810682
                                              local.set 9
                                              br 1 (;@20;)
                                            end
                                            local.get 5
                                            i32.const 8
                                            i32.shl
                                            local.get 5
                                            i32.const 8
                                            i32.shr_u
                                            i32.or
                                            i32.const 65535
                                            i32.and
                                            i32.const 1
                                            i32.sub
                                            local.set 5
                                            i32.const 0
                                            local.set 6
                                            loop  ;; label = @21
                                              block  ;; label = @22
                                                local.get 18
                                                local.get 5
                                                local.get 6
                                                i32.add
                                                i32.const 1
                                                i32.shr_u
                                                local.tee 16
                                                i32.const 6
                                                i32.mul
                                                i32.add
                                                local.tee 9
                                                i32.load16_u align=1
                                                local.tee 20
                                                i32.const 8
                                                i32.shl
                                                local.get 20
                                                i32.const 8
                                                i32.shr_u
                                                i32.or
                                                i32.const 65535
                                                i32.and
                                                local.get 12
                                                i32.le_u
                                                if  ;; label = @23
                                                  local.get 12
                                                  local.get 9
                                                  i32.load16_u offset=2 align=1
                                                  local.tee 6
                                                  i32.const 8
                                                  i32.shl
                                                  local.get 6
                                                  i32.const 8
                                                  i32.shr_u
                                                  i32.or
                                                  i32.const 65535
                                                  i32.and
                                                  i32.le_u
                                                  br_if 3 (;@20;)
                                                  local.get 16
                                                  i32.const 1
                                                  i32.add
                                                  local.set 6
                                                  br 1 (;@22;)
                                                end
                                                local.get 16
                                                i32.const 1
                                                i32.sub
                                                local.set 5
                                              end
                                              local.get 5
                                              local.get 6
                                              i32.ge_s
                                              br_if 0 (;@21;)
                                            end
                                            i32.const 810682
                                            local.set 9
                                          end
                                          local.get 9
                                          i32.load16_u offset=4 align=1
                                          local.tee 5
                                          i32.const 8
                                          i32.shl
                                          local.get 5
                                          i32.const 8
                                          i32.shr_u
                                          i32.or
                                          local.set 5
                                        end
                                        i32.const 65535
                                        i32.and
                                        local.get 5
                                        i32.const 65535
                                        i32.and
                                        i32.ne
                                        br_if 1 (;@17;)
                                        i32.const 1
                                        local.set 5
                                        local.get 11
                                        local.get 8
                                        i32.const 1
                                        i32.add
                                        local.tee 8
                                        i32.ne
                                        br_if 0 (;@18;)
                                      end
                                      br 3 (;@14;)
                                    end
                                    local.get 1
                                    i32.const 2
                                    i32.add
                                    local.set 1
                                    local.get 14
                                    i32.const 1
                                    i32.sub
                                    local.tee 14
                                    br_if 0 (;@16;)
                                  end
                                end
                                i32.const 0
                                local.set 5
                              end
                              local.get 5
                            end
                            br 2 (;@10;)
                          end
                          local.get 3
                          i32.load8_u offset=16
                          local.get 2
                          i32.const 2
                          i32.add
                          local.get 2
                          i32.load16_u offset=2 align=1
                          local.tee 1
                          i32.const 8
                          i32.shl
                          local.get 1
                          i32.const 8
                          i32.shr_u
                          i32.or
                          local.tee 6
                          i32.const 65535
                          i32.and
                          i32.const 1
                          i32.shl
                          i32.add
                          local.tee 1
                          i32.const 2
                          i32.add
                          local.get 1
                          i32.load16_u offset=2 align=1
                          local.tee 7
                          i32.const 8
                          i32.shl
                          local.get 7
                          i32.const 8
                          i32.shr_u
                          i32.or
                          local.tee 8
                          i32.const 65535
                          i32.and
                          local.tee 7
                          i32.const 1
                          i32.shl
                          i32.add
                          i32.load16_u offset=2 align=1
                          local.tee 9
                          i32.const 8
                          i32.shl
                          local.get 9
                          i32.const 8
                          i32.shr_u
                          i32.or
                          local.get 6
                          i32.or
                          i32.const 65535
                          i32.and
                          i32.const 0
                          i32.ne
                          i32.and
                          br_if 0 (;@11;)
                          local.get 3
                          i32.load offset=12
                          local.get 7
                          i32.ne
                          br_if 0 (;@11;)
                          i32.const 1
                          local.get 8
                          i32.const 65535
                          i32.and
                          i32.const 2
                          i32.lt_u
                          br_if 1 (;@10;)
                          drop
                          local.get 1
                          i32.const 4
                          i32.add
                          local.set 6
                          i32.const 1
                          local.set 1
                          loop  ;; label = @12
                            local.get 2
                            local.get 6
                            local.get 1
                            i32.const 1
                            i32.shl
                            i32.add
                            i32.load16_u align=1
                            local.tee 5
                            i32.const 8
                            i32.shl
                            local.get 5
                            i32.const 8
                            i32.shr_u
                            i32.or
                            i32.const 65535
                            i32.and
                            i32.add
                            i32.const 810032
                            local.get 5
                            select
                            local.get 3
                            i32.load offset=8
                            local.get 1
                            i32.const 2
                            i32.shl
                            i32.add
                            i32.load
                            call $fn_301
                            local.tee 8
                            i32.const -1
                            i32.ne
                            local.set 5
                            local.get 8
                            i32.const -1
                            i32.eq
                            br_if 1 (;@11;)
                            local.get 1
                            i32.const 1
                            i32.add
                            local.tee 1
                            local.get 7
                            i32.ne
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 5
                      end
                      br 5 (;@4;)
                    end
                    local.get 2
                    i32.load16_u align=1
                    i32.const 256
                    i32.ne
                    br_if 2 (;@6;)
                    local.get 2
                    i32.load16_u offset=2 align=1
                    local.tee 1
                    i32.const 8
                    i32.shl
                    local.get 1
                    i32.const 8
                    i32.shr_u
                    i32.or
                    i32.const 65535
                    i32.and
                    local.set 1
                    local.get 2
                    i32.load offset=4 align=1
                    local.tee 5
                    if (result i32)  ;; label = @9
                      local.get 2
                      local.get 5
                      i32.const 24
                      i32.shl
                      local.get 5
                      i32.const 65280
                      i32.and
                      i32.const 8
                      i32.shl
                      i32.or
                      local.get 5
                      i32.const 8
                      i32.shr_u
                      i32.const 65280
                      i32.and
                      local.get 5
                      i32.const 24
                      i32.shr_u
                      i32.or
                      i32.or
                      i32.add
                    else
                      i32.const 810032
                    end
                    local.set 2
                    br 1 (;@7;)
                  end
                end
                local.get 2
                i32.load16_u align=1
                i32.const 256
                i32.ne
                br_if 0 (;@6;)
                local.get 3
                i32.load offset=12
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 2
                i32.load16_u offset=2 align=1
                local.tee 1
                if (result i32)  ;; label = @7
                  local.get 2
                  local.get 1
                  i32.const 8
                  i32.shl
                  local.get 1
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.const 65535
                  i32.and
                  i32.add
                else
                  i32.const 810032
                end
                local.get 3
                i32.load offset=8
                i32.load
                call $fn_301
                i32.const -1
                i32.ne
                local.set 5
              end
              local.get 5
              br 1 (;@4;)
            end
            local.get 2
            i32.load16_u offset=2 align=1
            local.tee 1
            if (result i32)  ;; label = @5
              local.get 2
              local.get 1
              i32.const 8
              i32.shl
              local.get 1
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              i32.add
            else
              i32.const 810032
            end
            local.get 3
            i32.load offset=8
            i32.load
            call $fn_301
            i32.const -1
            i32.ne
          end
          local.tee 1
          br_if 1 (;@2;)
          local.get 0
          i32.const 1
          i32.add
          local.tee 0
          local.get 21
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 1
      local.set 0
    end
    local.get 13
    i32.const 32
    i32.add
    global.set 0
    local.get 0)
  ;; Function 1015
  ;; Public source: OT::CFFIndex<OT::NumType<true, unsigned int, 4u>>::sanitize(hb_sanitize_context_t*) const | third_party/externals/harfbuzz/src/OT/Var/VARC/VARC.cc (shared by several files) | match: close
  (func $fn_1015 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    block  ;; label = @1
      local.get 1
      i32.load offset=12
      local.get 0
      local.get 1
      i32.load offset=4
      i32.sub
      i32.lt_u
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=8
      local.get 0
      i32.sub
      i32.const 4
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load align=1
      local.tee 2
      i32.eqz
      if  ;; label = @2
        i32.const 1
        return
      end
      local.get 2
      i32.const -1
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=12
      local.tee 7
      local.get 0
      i32.const 4
      i32.add
      local.tee 3
      local.get 1
      i32.load offset=4
      local.tee 8
      i32.sub
      i32.lt_u
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=8
      local.tee 9
      local.get 3
      i32.eq
      br_if 0 (;@1;)
      local.get 3
      i32.load8_u
      local.tee 5
      i32.const 1
      i32.sub
      i32.const 255
      i32.and
      i32.const 3
      i32.gt_u
      br_if 0 (;@1;)
      local.get 5
      i64.extend_i32_u
      local.get 2
      i32.const 24
      i32.shl
      local.get 2
      i32.const 65280
      i32.and
      i32.const 8
      i32.shl
      i32.or
      local.get 2
      i32.const 8
      i32.shr_u
      i32.const 65280
      i32.and
      local.get 2
      i32.const 24
      i32.shr_u
      i32.or
      i32.or
      local.tee 2
      i32.const 1
      i32.add
      local.tee 10
      i64.extend_i32_u
      i64.mul
      local.tee 11
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      br_if 0 (;@1;)
      local.get 0
      i32.const 5
      i32.add
      local.tee 0
      local.get 8
      i32.sub
      local.get 7
      i32.gt_u
      br_if 0 (;@1;)
      local.get 11
      i32.wrap_i64
      local.tee 4
      local.get 9
      local.get 0
      i32.sub
      i32.gt_u
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load offset=16
      local.get 4
      i32.sub
      local.tee 4
      i32.store offset=16
      local.get 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 3
      local.get 5
      local.get 10
      i32.mul
      i32.add
      local.set 3
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 5
                i32.const 2
                i32.sub
                br_table 1 (;@5;) 2 (;@4;) 3 (;@3;) 0 (;@6;)
              end
              local.get 0
              local.get 2
              i32.add
              i32.load8_u
              br 3 (;@2;)
            end
            local.get 0
            local.get 2
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u align=1
            local.tee 0
            i32.const 8
            i32.shl
            local.get 0
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            br 2 (;@2;)
          end
          local.get 0
          local.get 2
          i32.const 3
          i32.mul
          i32.add
          local.tee 0
          i32.load8_u offset=1
          i32.const 8
          i32.shl
          local.get 0
          i32.load8_u
          i32.const 16
          i32.shl
          i32.or
          local.get 0
          i32.load8_u offset=2
          i32.or
          br 1 (;@2;)
        end
        local.get 0
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.load align=1
        local.tee 0
        i32.const 24
        i32.shl
        local.get 0
        i32.const 65280
        i32.and
        i32.const 8
        i32.shl
        i32.or
        local.get 0
        i32.const 8
        i32.shr_u
        i32.const 65280
        i32.and
        local.get 0
        i32.const 24
        i32.shr_u
        i32.or
        i32.or
      end
      local.set 0
      local.get 3
      local.get 8
      i32.sub
      local.get 7
      i32.gt_u
      br_if 0 (;@1;)
      local.get 9
      local.get 3
      i32.sub
      local.get 0
      i32.lt_u
      br_if 0 (;@1;)
      local.get 1
      local.get 4
      local.get 0
      i32.sub
      local.tee 0
      i32.store offset=16
      local.get 0
      i32.const 0
      i32.gt_s
      local.set 6
    end
    local.get 6)
  ;; Function 1016
  ;; Public source: OT::cff1::accelerator_templ_t<CFF::cff1_private_dict_opset_t, CFF::cff1_private_dict_values_base_t<CFF::dict_val_t>>::_fini() | third_party/externals/harfbuzz/src/OT/Var/VARC/VARC.cc (shared by several files) | match: exact
  ;; Direct call path from pencil_font_collection_clear_caches
  (func $via_font_collection_clear_caches_1016 (type 0) (param i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=32
    call $via_font_collection_clear_caches_210
    local.get 0
    i32.const 0
    i32.store offset=32
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    i32.load offset=92
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=96
      local.get 0
      i32.load offset=100
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=100
    local.get 0
    i64.const 0
    i64.store offset=92 align=4
    local.get 0
    i32.load offset=192
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.load offset=196
      local.tee 2
      if  ;; label = @2
        local.get 0
        i32.load offset=200
        local.get 2
        i32.const 5
        i32.shl
        i32.add
        local.set 1
        loop  ;; label = @3
          local.get 1
          i32.const 28
          i32.sub
          local.tee 3
          i32.load
          i32.const 1
          i32.sub
          i32.const -3
          i32.le_u
          if  ;; label = @4
            local.get 1
            i32.const 24
            i32.sub
            i32.const 0
            i32.store
            local.get 1
            i32.const 20
            i32.sub
            i32.load
            call $free
          end
          local.get 1
          i32.const 24
          i32.sub
          i32.const 0
          i32.store
          local.get 3
          i32.const 0
          i32.store
          local.get 1
          i32.const 20
          i32.sub
          i32.const 0
          i32.store
          local.get 1
          i32.const 32
          i32.sub
          local.set 1
          local.get 2
          i32.const 1
          i32.sub
          local.tee 2
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.const 0
      i32.store offset=196
      local.get 0
      i32.load offset=200
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=200
    local.get 0
    i64.const 0
    i64.store offset=192 align=4
    local.get 0
    i32.load offset=204
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.load offset=208
      local.tee 2
      if  ;; label = @2
        local.get 0
        i32.load offset=212
        local.get 2
        i32.const 24
        i32.mul
        i32.add
        local.set 1
        loop  ;; label = @3
          local.get 1
          i32.const 20
          i32.sub
          local.tee 3
          i32.load
          i32.const 1
          i32.sub
          i32.const -3
          i32.le_u
          if  ;; label = @4
            local.get 1
            i32.const 16
            i32.sub
            i32.const 0
            i32.store
            local.get 1
            i32.const 12
            i32.sub
            i32.load
            call $free
          end
          local.get 1
          i32.const 16
          i32.sub
          i32.const 0
          i32.store
          local.get 3
          i32.const 0
          i32.store
          local.get 1
          i32.const 12
          i32.sub
          i32.const 0
          i32.store
          local.get 1
          i32.const 24
          i32.sub
          local.set 1
          local.get 2
          i32.const 1
          i32.sub
          local.tee 2
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.const 0
      i32.store offset=208
      local.get 0
      i32.load offset=212
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=212
    local.get 0
    i64.const 0
    i64.store offset=204 align=4
    local.get 0
    i32.load offset=44
    call $via_font_collection_clear_caches_210
    local.get 0
    i32.const 0
    i32.store offset=44)
  ;; Function 1017
  ;; Public source: SkHalfToFloat(unsigned short) | src/core/SkHalf.cpp | match: close
  (func $fn_1017 (type 24) (param i32) (result f32)
    local.get 0
    i32.const 16
    i32.shl
    i32.const -2147483648
    i32.and
    i32.const 2139095040
    i32.const 0
    local.get 0
    i32.const 32767
    i32.and
    local.tee 0
    i32.const 31743
    i32.gt_u
    select
    i32.or
    local.get 0
    f32.convert_i32_u
    f32.const 0x1p-24 (;=5.96046e-08;)
    f32.mul
    i32.reinterpret_f32
    local.get 0
    i32.const 13
    i32.shl
    i32.const 939524096
    i32.add
    local.get 0
    i32.const 1024
    i32.lt_u
    select
    i32.or
    f32.reinterpret_i32)
  ;; Function 1018
  ;; Public source: icu::UVector32::~UVector32() | third_party/externals/icu/source/common/uvectr32.cpp | match: exact
  ;; Initial table slot: 3922
  (func $fn_1018 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 1818276
    i32.store
    local.get 0
    i32.load offset=16
    call $fn_214
    local.get 0
    i32.const 0
    i32.store offset=16
    local.get 0)
  ;; Function 1019
  ;; Public source: icu::BytesTrie::readValue(unsigned char const*, int) | third_party/externals/icu/source/common/bytestrie.cpp | match: close
  (func $fn_1019 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 1
    i32.const 80
    i32.le_s
    if  ;; label = @1
      local.get 1
      i32.const 16
      i32.sub
      return
    end
    local.get 1
    i32.const 107
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.load8_u
      local.get 1
      i32.const 8
      i32.shl
      i32.or
      i32.const 20736
      i32.sub
      return
    end
    local.get 1
    i32.const 125
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.load8_u offset=1
      local.get 1
      i32.const 16
      i32.shl
      local.get 0
      i32.load8_u
      i32.const 8
      i32.shl
      i32.or
      i32.or
      i32.const 7077888
      i32.sub
      return
    end
    local.get 0
    i32.load8_u offset=2
    local.set 2
    local.get 0
    i32.load8_u offset=1
    local.set 3
    local.get 0
    i32.load8_u
    local.set 4
    local.get 1
    i32.const 126
    i32.eq
    if  ;; label = @1
      local.get 3
      i32.const 8
      i32.shl
      local.get 4
      i32.const 16
      i32.shl
      i32.or
      local.get 2
      i32.or
      return
    end
    local.get 0
    i32.load8_u offset=3
    local.get 3
    i32.const 16
    i32.shl
    local.get 4
    i32.const 24
    i32.shl
    i32.or
    local.get 2
    i32.const 8
    i32.shl
    i32.or
    i32.or)
  ;; Function 1020
  ;; Public source: (anonymous namespace)::init_resb_result(UResourceDataEntry*, unsigned int, char const*, int, UResourceDataEntry*, char const*, int, UResourceBundle*, UErrorCode*) | third_party/externals/icu/source/common/uresbund.cpp | match: likely
  (func $fn_1020 (type 33) (param i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 256
    i32.sub
    local.tee 13
    global.set 0
    block  ;; label = @1
      local.get 8
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 4
      i32.eqz
      if  ;; label = @2
        local.get 8
        i32.const 1
        i32.store
        i32.const 0
        local.set 7
        br 1 (;@1;)
      end
      local.get 1
      i32.const -268435456
      i32.and
      i32.const 805306368
      i32.eq
      if  ;; label = @2
        local.get 6
        i32.const 256
        i32.ge_s
        if  ;; label = @3
          local.get 8
          i32.const 24
          i32.store
          br 2 (;@1;)
        end
        local.get 0
        i32.const 20
        i32.add
        local.set 14
        global.get 0
        i32.const 160
        i32.sub
        local.tee 9
        global.set 0
        block  ;; label = @3
          local.get 8
          i32.load
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            local.get 7
            local.set 0
            br 1 (;@3;)
          end
          local.get 9
          i32.const 0
          i32.store offset=156
          local.get 9
          i32.const 156
          i32.add
          local.set 0
          local.get 1
          i32.const -268435456
          i32.and
          i32.const 805306368
          i32.eq
          if  ;; label = @4
            local.get 1
            i32.const 268435455
            i32.and
            local.tee 1
            if (result i32)  ;; label = @5
              local.get 14
              i32.load offset=4
              local.get 1
              i32.const 2
              i32.shl
              i32.add
            else
              i32.const 536400
            end
            local.tee 1
            i32.const 4
            i32.add
            local.set 11
            local.get 1
            i32.load
            local.set 10
          end
          local.get 0
          if  ;; label = @4
            local.get 0
            local.get 10
            i32.store
          end
          local.get 11
          local.set 1
          local.get 9
          i32.load offset=156
          local.tee 10
          i32.const 0
          i32.le_s
          if  ;; label = @4
            local.get 8
            i32.const 1
            i32.store
            local.get 7
            local.set 0
            br 1 (;@3;)
          end
          i32.const 0
          local.set 0
          local.get 9
          i32.const 0
          i32.store offset=152
          local.get 9
          i32.const 40
          i32.store offset=104
          local.get 9
          i32.const 0
          i32.store16 offset=108
          local.get 9
          local.get 9
          i32.const 109
          i32.add
          i32.store offset=100
          local.get 9
          i32.const 100
          i32.add
          local.get 1
          local.get 10
          local.get 8
          call $fn_1200
          block  ;; label = @4
            local.get 8
            i32.load
            i32.const 0
            i32.gt_s
            br_if 0 (;@4;)
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block (result i32)  ;; label = @10
                        block  ;; label = @11
                          local.get 9
                          i32.load offset=100
                          local.tee 0
                          i32.load8_u
                          i32.const 47
                          i32.eq
                          if  ;; label = @12
                            local.get 0
                            i32.const 1
                            i32.add
                            local.set 10
                            i32.const 0
                            local.set 0
                            local.get 10
                            i32.const 47
                            call $via_make_webgl_gr_context_353
                            local.tee 1
                            if  ;; label = @13
                              local.get 1
                              i32.const 0
                              i32.store8
                              local.get 1
                              i32.const 1
                              i32.add
                              local.set 0
                            end
                            local.get 10
                            i32.const 78535
                            call $fn_235
                            i32.eqz
                            if  ;; label = @13
                              local.get 0
                              local.set 1
                              local.get 4
                              br 3 (;@10;)
                            end
                            i32.const 0
                            local.set 1
                            local.get 10
                            i32.const 0
                            local.get 10
                            i32.const 79727
                            call $fn_235
                            select
                            local.set 10
                            local.get 0
                            i32.eqz
                            if  ;; label = @13
                              i32.const 126303
                              local.set 0
                              br 2 (;@11;)
                            end
                            local.get 0
                            i32.const 47
                            call $via_make_webgl_gr_context_353
                            local.tee 12
                            i32.eqz
                            br_if 1 (;@11;)
                            local.get 12
                            i32.const 0
                            i32.store8
                            local.get 12
                            i32.const 1
                            i32.add
                            local.set 1
                            br 1 (;@11;)
                          end
                          local.get 0
                          i32.const 47
                          call $via_make_webgl_gr_context_353
                          local.tee 1
                          if (result i32)  ;; label = @12
                            local.get 1
                            i32.const 0
                            i32.store8
                            local.get 1
                            i32.const 1
                            i32.add
                          else
                            i32.const 0
                          end
                          local.set 1
                          local.get 4
                          i32.load offset=4
                          local.set 10
                        end
                        local.get 9
                        i32.const 0
                        i32.store offset=24
                        local.get 10
                        local.get 0
                        i32.const 2
                        local.get 9
                        i32.const 24
                        i32.add
                        call $fn_779
                        local.set 12
                        local.get 9
                        i32.load offset=24
                        local.tee 0
                        i32.const 0
                        i32.gt_s
                        br_if 1 (;@9;)
                        local.get 12
                        i32.load offset=4
                      end
                      local.set 10
                      local.get 9
                      i32.const 0
                      i32.store offset=96
                      local.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 10
                        i32.const 20
                        i32.add
                        local.set 11
                        local.get 10
                        i32.load offset=36
                        local.set 1
                        local.get 5
                        if  ;; label = @11
                          i32.const 0
                          local.set 0
                          local.get 9
                          i32.const 0
                          i32.store offset=152
                          local.get 9
                          i32.load offset=100
                          i32.const 0
                          i32.store8
                          local.get 9
                          i32.const 100
                          i32.add
                          local.get 9
                          i32.const 88
                          i32.add
                          local.get 5
                          call $fn_283
                          local.tee 5
                          i32.load
                          local.get 5
                          i32.load offset=4
                          local.get 8
                          call $fn_278
                          drop
                          local.get 8
                          i32.load
                          i32.const 0
                          i32.gt_s
                          br_if 6 (;@5;)
                          local.get 9
                          local.get 9
                          i32.load offset=100
                          i32.store offset=24
                          local.get 11
                          local.get 1
                          local.get 9
                          i32.const 24
                          i32.add
                          local.get 9
                          i32.const 96
                          i32.add
                          call $fn_2441
                          local.set 1
                        end
                        block  ;; label = @11
                          local.get 2
                          if  ;; label = @12
                            i32.const 0
                            local.set 0
                            local.get 9
                            i32.const 0
                            i32.store offset=152
                            local.get 9
                            i32.load offset=100
                            i32.const 0
                            i32.store8
                            local.get 9
                            i32.const 100
                            i32.add
                            local.get 9
                            i32.const 80
                            i32.add
                            local.get 2
                            call $fn_283
                            local.tee 2
                            i32.load
                            local.get 2
                            i32.load offset=4
                            local.get 8
                            call $fn_278
                            drop
                            local.get 8
                            i32.load
                            i32.const 0
                            i32.gt_s
                            br_if 7 (;@5;)
                            local.get 9
                            local.get 9
                            i32.load offset=100
                            i32.store offset=24
                            local.get 11
                            local.get 1
                            local.get 9
                            i32.const 24
                            i32.add
                            local.get 9
                            i32.const 96
                            i32.add
                            call $fn_2441
                            local.set 1
                            br 1 (;@11;)
                          end
                          local.get 3
                          i32.const -1
                          i32.eq
                          br_if 0 (;@11;)
                          local.get 1
                          i32.const -268435456
                          i32.and
                          i32.const 536870912
                          i32.ne
                          local.get 1
                          i32.const -536870912
                          i32.and
                          i32.const 1073741824
                          i32.ne
                          i32.and
                          i32.eqz
                          if  ;; label = @12
                            local.get 11
                            local.get 1
                            local.get 3
                            local.get 9
                            i32.const 24
                            i32.add
                            call $fn_1999
                            local.set 1
                            br 1 (;@11;)
                          end
                          local.get 11
                          local.get 1
                          local.get 3
                          call $fn_1998
                          local.set 1
                        end
                        local.get 1
                        i32.const -1
                        i32.eq
                        br_if 2 (;@8;)
                        local.get 10
                        local.get 1
                        local.get 9
                        i32.load offset=96
                        i32.const -1
                        local.get 4
                        i32.const 0
                        local.get 6
                        i32.const 1
                        i32.add
                        local.get 7
                        local.get 8
                        call $fn_1020
                        local.set 0
                        br 4 (;@6;)
                      end
                      local.get 9
                      i32.const 16
                      i32.add
                      local.get 1
                      call $fn_283
                      i64.load
                      local.set 15
                      local.get 9
                      i32.const 0
                      i32.store offset=76
                      local.get 9
                      i32.const 40
                      i32.store offset=28
                      local.get 9
                      local.get 9
                      i32.const 33
                      i32.add
                      i32.store offset=24
                      local.get 9
                      i32.const 0
                      i32.store16 offset=32
                      local.get 9
                      i32.const 24
                      i32.add
                      local.get 15
                      i32.wrap_i64
                      local.get 15
                      i64.const 32
                      i64.shr_u
                      i32.wrap_i64
                      local.get 8
                      call $fn_278
                      drop
                      local.get 8
                      i32.load
                      local.tee 3
                      i32.const 0
                      i32.gt_s
                      if  ;; label = @10
                        local.get 7
                        local.set 0
                        i32.const 0
                        local.set 7
                        br 3 (;@7;)
                      end
                      local.get 9
                      local.get 9
                      i32.load offset=24
                      local.tee 11
                      i32.store offset=12
                      local.get 6
                      i32.const 1
                      i32.add
                      local.set 14
                      local.get 3
                      local.set 2
                      local.get 7
                      local.set 0
                      i32.const 0
                      local.set 6
                      loop  ;; label = @10
                        local.get 10
                        i32.load offset=36
                        local.set 5
                        block  ;; label = @11
                          local.get 8
                          block (result i32)  ;; label = @12
                            block  ;; label = @13
                              local.get 11
                              i32.load8_u
                              i32.eqz
                              br_if 0 (;@13;)
                              loop  ;; label = @14
                                local.get 2
                                i32.const 0
                                i32.gt_s
                                br_if 7 (;@7;)
                                local.get 10
                                i32.const 20
                                i32.add
                                local.get 5
                                local.get 9
                                i32.const 12
                                i32.add
                                local.get 9
                                i32.const 96
                                i32.add
                                call $fn_2441
                                local.tee 2
                                i32.const -1
                                i32.eq
                                if  ;; label = @15
                                  local.get 8
                                  i32.load
                                  local.set 2
                                  i32.const -1
                                  local.set 5
                                  br 2 (;@13;)
                                end
                                local.get 10
                                local.get 2
                                local.get 9
                                i32.load offset=96
                                i32.const -1
                                local.get 4
                                local.get 6
                                local.get 14
                                local.get 0
                                local.get 8
                                call $fn_1020
                                local.set 0
                                local.get 8
                                i32.load
                                local.tee 2
                                i32.const 0
                                i32.gt_s
                                br_if 7 (;@7;)
                                block  ;; label = @15
                                  local.get 9
                                  i32.load offset=96
                                  local.tee 5
                                  if  ;; label = @16
                                    local.get 1
                                    local.get 5
                                    call $fn_235
                                    i32.eqz
                                    br_if 1 (;@15;)
                                  end
                                  local.get 0
                                  i32.const 20
                                  i32.add
                                  local.set 2
                                  block  ;; label = @16
                                    local.get 0
                                    i32.load offset=16
                                    local.tee 5
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    local.get 2
                                    local.get 5
                                    i32.eq
                                    br_if 0 (;@16;)
                                    local.get 5
                                    call $fn_214
                                  end
                                  local.get 0
                                  i32.const 0
                                  i32.store offset=84
                                  local.get 0
                                  i32.const 0
                                  i32.store offset=16
                                  local.get 0
                                  local.get 1
                                  call $fn_218
                                  local.tee 5
                                  i32.store offset=84
                                  local.get 0
                                  i32.const 0
                                  i32.store8 offset=20
                                  local.get 0
                                  local.get 2
                                  i32.store offset=16
                                  local.get 5
                                  i32.const 63
                                  i32.ge_s
                                  if (result i32)  ;; label = @16
                                    local.get 0
                                    local.get 5
                                    i32.const 1
                                    i32.add
                                    call $fn_228
                                    local.tee 5
                                    i32.store offset=16
                                    local.get 5
                                    local.get 2
                                    call $fn_443
                                  else
                                    local.get 2
                                  end
                                  local.get 1
                                  call $fn_443
                                  drop
                                  local.get 0
                                  i32.load offset=16
                                  local.tee 5
                                  local.get 0
                                  i32.load offset=84
                                  local.tee 6
                                  i32.add
                                  i32.const 1
                                  i32.sub
                                  i32.load8_u
                                  i32.const 47
                                  i32.ne
                                  if  ;; label = @16
                                    local.get 0
                                    local.get 6
                                    i32.const 1
                                    i32.add
                                    i32.store offset=84
                                    block  ;; label = @17
                                      local.get 6
                                      i32.const 62
                                      i32.lt_s
                                      br_if 0 (;@17;)
                                      local.get 6
                                      i32.const 2
                                      i32.add
                                      local.set 10
                                      local.get 2
                                      local.get 5
                                      i32.eq
                                      if  ;; label = @18
                                        local.get 0
                                        local.get 10
                                        call $fn_228
                                        local.tee 5
                                        i32.store offset=16
                                        i32.const 7
                                        local.get 5
                                        i32.eqz
                                        br_if 6 (;@12;)
                                        drop
                                        local.get 5
                                        local.get 2
                                        call $fn_443
                                        local.set 5
                                        br 1 (;@17;)
                                      end
                                      i32.const 7
                                      local.get 5
                                      local.get 10
                                      call $fn_491
                                      local.tee 5
                                      i32.eqz
                                      br_if 5 (;@12;)
                                      drop
                                      local.get 0
                                      local.get 5
                                      i32.store offset=16
                                    end
                                    local.get 5
                                    local.get 6
                                    i32.add
                                    i32.const 47
                                    i32.store16 align=1
                                  end
                                  local.get 8
                                  i32.load
                                  local.tee 2
                                  i32.const 0
                                  i32.gt_s
                                  br_if 8 (;@7;)
                                end
                                local.get 0
                                i32.load offset=88
                                local.set 5
                                local.get 0
                                i32.load offset=16
                                local.set 6
                                local.get 0
                                i32.load offset=4
                                local.set 10
                                local.get 9
                                i32.load offset=12
                                i32.load8_u
                                br_if 0 (;@14;)
                              end
                            end
                            local.get 2
                            i32.const 0
                            i32.gt_s
                            br_if 5 (;@7;)
                            local.get 5
                            i32.const -1
                            i32.ne
                            br_if 5 (;@7;)
                            local.get 10
                            i32.load offset=8
                            local.tee 10
                            br_if 1 (;@11;)
                            i32.const 2
                          end
                          i32.store
                          br 4 (;@7;)
                        end
                        local.get 9
                        local.get 9
                        i32.load offset=24
                        local.tee 2
                        i32.store offset=12
                        local.get 2
                        local.get 1
                        call $fn_443
                        drop
                        local.get 8
                        i32.load
                        local.set 2
                        local.get 9
                        i32.load offset=12
                        local.set 11
                        br 0 (;@10;)
                      end
                      unreachable
                    end
                    local.get 8
                    local.get 0
                    i32.store
                    local.get 7
                    local.set 0
                    br 3 (;@5;)
                  end
                  local.get 8
                  i32.const 2
                  i32.store
                  local.get 7
                  local.set 0
                  br 1 (;@6;)
                end
                local.get 9
                i32.load8_u offset=32
                if  ;; label = @7
                  local.get 9
                  i32.load offset=24
                  call $fn_214
                end
                local.get 3
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                local.get 7
                local.set 0
                br 1 (;@5;)
              end
              local.get 12
              i32.const 0
              local.get 0
              local.get 12
              i32.ne
              select
              local.set 12
            end
            local.get 12
            i32.eqz
            br_if 0 (;@4;)
            local.get 12
            call $fn_305
          end
          local.get 9
          i32.load8_u offset=108
          i32.eqz
          br_if 0 (;@3;)
          local.get 9
          i32.load offset=100
          call $fn_214
        end
        local.get 9
        i32.const 160
        i32.add
        global.set 0
        local.get 0
        local.set 7
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 7
          i32.eqz
          if  ;; label = @4
            i32.const 112
            call $fn_228
            local.tee 7
            i32.eqz
            if  ;; label = @5
              local.get 8
              i32.const 7
              i32.store
              i32.const 0
              local.set 7
              br 4 (;@1;)
            end
            local.get 7
            i32.const 0
            i32.store offset=16
            local.get 7
            i64.const 84358427638012695
            i64.store offset=96 align=4
            br 1 (;@3;)
          end
          local.get 7
          i32.load offset=4
          local.tee 6
          if  ;; label = @4
            i32.const 1856760
            call $fn_409
            loop  ;; label = @5
              local.get 6
              local.get 6
              i32.load offset=64
              i32.const 1
              i32.sub
              i32.store offset=64
              local.get 6
              i32.load offset=8
              local.tee 6
              br_if 0 (;@5;)
            end
            i32.const 1856784
            i32.atomic.load
            drop
          end
          local.get 7
          i32.load offset=8
          local.tee 6
          if  ;; label = @4
            local.get 6
            call $fn_214
          end
          local.get 5
          local.get 7
          i32.load offset=16
          local.tee 6
          i32.eq
          br_if 1 (;@2;)
          block  ;; label = @4
            local.get 6
            i32.eqz
            br_if 0 (;@4;)
            local.get 6
            local.get 7
            i32.const 20
            i32.add
            i32.eq
            br_if 0 (;@4;)
            local.get 6
            call $fn_214
          end
          local.get 7
          i32.const 0
          i32.store offset=16
        end
        local.get 7
        i32.const 0
        i32.store offset=84
      end
      local.get 7
      local.get 0
      i32.store offset=4
      i32.const 1856760
      call $fn_409
      local.get 0
      local.get 0
      i32.load offset=64
      i32.const 1
      i32.add
      i32.store offset=64
      local.get 0
      i32.load offset=8
      local.tee 6
      if  ;; label = @2
        loop  ;; label = @3
          local.get 6
          local.get 6
          i32.load offset=64
          i32.const 1
          i32.add
          i32.store offset=64
          local.get 6
          i32.load offset=8
          local.tee 6
          br_if 0 (;@3;)
        end
      end
      i32.const 1856784
      i32.atomic.load
      drop
      local.get 7
      i32.const -1
      i32.store offset=104
      local.get 7
      i32.const 0
      i32.store16 offset=92
      local.get 7
      local.get 4
      i32.store offset=12
      local.get 7
      local.get 2
      i32.store
      block  ;; label = @2
        local.get 5
        local.get 7
        i32.load offset=16
        local.tee 6
        i32.eq
        br_if 0 (;@2;)
        local.get 5
        call $fn_218
        local.set 4
        local.get 7
        i32.load offset=84
        local.set 0
        local.get 7
        local.get 6
        if (result i32)  ;; label = @3
          local.get 0
        else
          local.get 7
          i32.const 0
          i32.store8 offset=20
          local.get 7
          local.get 7
          i32.const 20
          i32.add
          local.tee 6
          i32.store offset=16
          i32.const 0
        end
        local.get 4
        i32.add
        local.tee 4
        i32.store offset=84
        block  ;; label = @3
          local.get 4
          i32.const 63
          i32.lt_s
          br_if 0 (;@3;)
          local.get 4
          i32.const 1
          i32.add
          local.set 4
          local.get 7
          i32.const 20
          i32.add
          local.tee 9
          local.get 6
          i32.eq
          if  ;; label = @4
            local.get 7
            local.get 4
            call $fn_228
            local.tee 4
            i32.store offset=16
            local.get 4
            i32.eqz
            if  ;; label = @5
              local.get 8
              i32.const 7
              i32.store
              br 3 (;@2;)
            end
            local.get 4
            local.get 9
            call $fn_443
            local.set 6
            br 1 (;@3;)
          end
          local.get 6
          local.get 4
          call $fn_491
          local.tee 6
          i32.eqz
          if  ;; label = @4
            local.get 8
            i32.const 7
            i32.store
            br 2 (;@2;)
          end
          local.get 7
          local.get 6
          i32.store offset=16
        end
        local.get 0
        local.get 6
        i32.add
        local.get 5
        call $fn_443
        drop
      end
      block  ;; label = @2
        local.get 2
        if  ;; label = @3
          local.get 2
          call $fn_218
          local.set 3
          local.get 7
          i32.load offset=84
          local.set 0
          local.get 7
          local.get 7
          i32.load offset=16
          local.tee 6
          if (result i32)  ;; label = @4
            local.get 0
          else
            local.get 7
            i32.const 0
            i32.store8 offset=20
            local.get 7
            local.get 7
            i32.const 20
            i32.add
            local.tee 6
            i32.store offset=16
            i32.const 0
          end
          local.get 3
          i32.add
          local.tee 3
          i32.store offset=84
          block  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.const 63
              i32.lt_s
              br_if 0 (;@5;)
              local.get 3
              i32.const 1
              i32.add
              local.set 3
              local.get 7
              i32.const 20
              i32.add
              local.tee 4
              local.get 6
              i32.eq
              if  ;; label = @6
                local.get 7
                local.get 3
                call $fn_228
                local.tee 3
                i32.store offset=16
                local.get 3
                i32.eqz
                if  ;; label = @7
                  local.get 8
                  i32.const 7
                  i32.store
                  br 3 (;@4;)
                end
                local.get 3
                local.get 4
                call $fn_443
                local.set 6
                br 1 (;@5;)
              end
              local.get 6
              local.get 3
              call $fn_491
              local.tee 6
              i32.eqz
              if  ;; label = @6
                local.get 8
                i32.const 7
                i32.store
                br 2 (;@4;)
              end
              local.get 7
              local.get 6
              i32.store offset=16
            end
            local.get 0
            local.get 6
            i32.add
            local.get 2
            call $fn_443
            drop
          end
          local.get 7
          i32.load offset=16
          local.tee 4
          local.get 7
          i32.load offset=84
          local.tee 0
          i32.add
          i32.const 1
          i32.sub
          i32.load8_u
          i32.const 47
          i32.eq
          br_if 1 (;@2;)
          local.get 7
          local.get 0
          i32.const 1
          i32.add
          i32.store offset=84
          block  ;; label = @4
            local.get 0
            i32.const 62
            i32.lt_s
            br_if 0 (;@4;)
            local.get 0
            i32.const 2
            i32.add
            local.set 2
            local.get 7
            i32.const 20
            i32.add
            local.tee 3
            local.get 4
            i32.eq
            if  ;; label = @5
              local.get 7
              local.get 2
              call $fn_228
              local.tee 2
              i32.store offset=16
              local.get 2
              i32.eqz
              if  ;; label = @6
                local.get 8
                i32.const 7
                i32.store
                br 4 (;@2;)
              end
              local.get 2
              local.get 3
              call $fn_443
              local.set 4
              br 1 (;@4;)
            end
            local.get 4
            local.get 2
            call $fn_491
            local.tee 4
            i32.eqz
            if  ;; label = @5
              local.get 8
              i32.const 7
              i32.store
              br 3 (;@2;)
            end
            local.get 7
            local.get 4
            i32.store offset=16
          end
          local.get 0
          local.get 4
          i32.add
          i32.const 47
          i32.store16 align=1
          br 1 (;@2;)
        end
        local.get 3
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        global.get 0
        i32.const 32
        i32.sub
        local.tee 5
        global.set 0
        local.get 3
        i32.const 0
        i32.ge_s
        if (result i32)  ;; label = @3
          i32.const 0
        else
          local.get 13
          i32.const 45
          i32.store8
          i32.const 0
          local.get 3
          i32.sub
          local.set 3
          i32.const 1
        end
        local.set 6
        local.get 5
        i32.const 0
        i32.store8 offset=29
        i32.const 29
        local.set 0
        loop  ;; label = @3
          local.get 5
          local.get 0
          local.tee 2
          i32.const 1
          i32.sub
          local.tee 0
          i32.add
          local.tee 10
          local.get 3
          local.get 3
          i32.const 10
          i32.div_u
          local.tee 4
          i32.const 10
          i32.mul
          i32.sub
          local.tee 9
          i32.const 48
          i32.or
          local.get 9
          i32.const 55
          i32.add
          local.get 9
          i32.const 254
          i32.and
          i32.const 10
          i32.lt_u
          select
          i32.store8
          local.get 3
          i32.const 10
          i32.ge_u
          local.get 4
          local.set 3
          br_if 0 (;@3;)
        end
        local.get 6
        local.get 13
        i32.add
        local.get 10
        call $fn_443
        drop
        local.get 5
        i32.const 32
        i32.add
        global.set 0
        local.get 6
        i32.const 30
        i32.or
        local.get 2
        i32.sub
        local.set 2
        local.get 7
        i32.load offset=84
        local.set 0
        local.get 7
        local.get 7
        i32.load offset=16
        local.tee 6
        if (result i32)  ;; label = @3
          local.get 0
        else
          local.get 7
          i32.const 0
          i32.store8 offset=20
          local.get 7
          local.get 7
          i32.const 20
          i32.add
          local.tee 6
          i32.store offset=16
          i32.const 0
        end
        local.get 2
        i32.add
        local.tee 2
        i32.store offset=84
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.const 63
            i32.lt_s
            br_if 0 (;@4;)
            local.get 2
            i32.const 1
            i32.add
            local.set 2
            local.get 7
            i32.const 20
            i32.add
            local.tee 3
            local.get 6
            i32.eq
            if  ;; label = @5
              local.get 7
              local.get 2
              call $fn_228
              local.tee 2
              i32.store offset=16
              local.get 2
              i32.eqz
              if  ;; label = @6
                local.get 8
                i32.const 7
                i32.store
                br 3 (;@3;)
              end
              local.get 2
              local.get 3
              call $fn_443
              local.set 6
              br 1 (;@4;)
            end
            local.get 6
            local.get 2
            call $fn_491
            local.tee 6
            i32.eqz
            if  ;; label = @5
              local.get 8
              i32.const 7
              i32.store
              br 2 (;@3;)
            end
            local.get 7
            local.get 6
            i32.store offset=16
          end
          local.get 0
          local.get 6
          i32.add
          local.get 13
          call $fn_443
          drop
        end
        local.get 7
        i32.load offset=16
        local.get 7
        i32.load offset=84
        i32.add
        i32.const 1
        i32.sub
        i32.load8_u
        i32.const 47
        i32.eq
        br_if 0 (;@2;)
        local.get 7
        i32.const 106922
        i32.const 1
        local.get 8
        call $fn_3231
      end
      i32.const 0
      local.set 6
      local.get 7
      i32.const 20
      i32.add
      local.tee 0
      local.get 7
      i32.load offset=16
      i32.eq
      if  ;; label = @2
        local.get 7
        i32.load offset=84
        local.set 6
      end
      i32.const 64
      local.get 6
      i32.sub
      local.tee 2
      if  ;; label = @2
        local.get 0
        local.get 6
        i32.add
        i32.const 0
        local.get 2
        memory.fill
      end
      local.get 7
      local.get 1
      i32.store offset=88
      local.get 7
      i32.const 0
      i32.store offset=8
      local.get 7
      local.get 7
      i32.load offset=4
      i32.const 20
      i32.add
      local.get 1
      call $fn_5019
      i32.store offset=108
    end
    local.get 13
    i32.const 256
    i32.add
    global.set 0
    local.get 7)
  ;; Function 1021
  ;; Public source: ures_getNextResource | third_party/externals/icu/source/common/uresbund.cpp | match: close
  (func $fn_1021 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 0
    i32.store offset=12
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 1
        i32.store
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=104
      local.tee 3
      local.get 0
      i32.load offset=108
      i32.const 1
      i32.sub
      i32.eq
      if  ;; label = @2
        local.get 2
        i32.const 8
        i32.store
        br 1 (;@1;)
      end
      local.get 0
      local.get 3
      i32.const 1
      i32.add
      local.tee 3
      i32.store offset=104
      local.get 0
      i32.load offset=88
      local.tee 6
      i32.const 28
      i32.shr_u
      local.tee 5
      i32.const 14
      i32.gt_u
      br_if 0 (;@1;)
      block  ;; label = @2
        i32.const 1
        local.get 5
        i32.shl
        local.tee 5
        i32.const 16579
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 5
          i32.const 52
          i32.and
          br_if 1 (;@2;)
          local.get 5
          i32.const 768
          i32.and
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=4
          i32.const 20
          i32.add
          local.get 6
          local.get 3
          call $fn_1998
          local.set 3
          local.get 0
          i32.load offset=4
          local.get 3
          i32.const 0
          local.get 0
          i32.load offset=104
          local.get 0
          i32.load offset=12
          local.get 0
          i32.load offset=16
          i32.const 0
          local.get 1
          local.get 2
          call $fn_1020
          local.set 1
          br 2 (;@1;)
        end
        local.get 1
        local.get 0
        local.get 2
        call $fn_3232
        local.set 1
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=4
      i32.const 20
      i32.add
      local.get 6
      local.get 3
      local.get 4
      i32.const 12
      i32.add
      call $fn_1999
      local.set 3
      local.get 0
      i32.load offset=4
      local.get 3
      local.get 4
      i32.load offset=12
      local.get 0
      i32.load offset=104
      local.get 0
      i32.load offset=12
      local.get 0
      i32.load offset=16
      i32.const 0
      local.get 1
      local.get 2
      call $fn_1020
      local.set 1
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 1022
  (func $fn_1022 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    block  ;; label = @1
      local.get 2
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 4
        local.get 5
        call $fn_3256
        local.set 5
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      local.get 4
      local.get 5
      local.get 7
      i32.const 12
      i32.add
      local.get 5
      select
      local.tee 8
      call $fn_3256
      local.set 6
      i32.const 57343
      i32.const 56319
      local.get 2
      i32.const 2
      i32.eq
      select
      local.tee 2
      local.get 1
      i32.lt_s
      if  ;; label = @2
        local.get 6
        local.set 5
        br 1 (;@1;)
      end
      local.get 6
      i32.const 55295
      i32.lt_s
      if  ;; label = @2
        local.get 6
        local.set 5
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 3
        local.get 8
        i32.load
        i32.eq
        if  ;; label = @3
          local.get 2
          local.get 6
          local.tee 5
          i32.le_u
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        i32.const 55295
        local.set 5
        local.get 1
        i32.const 55296
        i32.lt_s
        br_if 1 (;@1;)
        local.get 8
        local.get 3
        i32.store
        local.get 2
        local.get 6
        i32.ge_u
        br_if 0 (;@2;)
        local.get 2
        local.set 5
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      i32.const 1
      i32.add
      local.get 4
      local.get 7
      i32.const 8
      i32.add
      call $fn_3256
      local.get 2
      local.get 7
      i32.load offset=8
      local.get 3
      i32.eq
      select
      local.set 5
    end
    local.get 7
    i32.const 16
    i32.add
    global.set 0
    local.get 5)
  ;; Function 1023
  (func $fn_1023 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32)
    local.get 0
    i32.load16_u offset=4
    local.tee 4
    i32.const 16
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 2
      i32.load
      local.tee 2
      i32.eqz
      if  ;; label = @2
        block  ;; label = @3
          local.get 4
          i32.const 4
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=16
          i32.const 4
          i32.sub
          i32.const 1
          i32.atomic.rmw.sub
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=16
          i32.const 4
          i32.sub
          call $fn_214
        end
        local.get 0
        i32.const 2
        i32.store16 offset=4
        return
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const -1
          i32.lt_s
          br_if 0 (;@3;)
          local.get 1
          i32.eqz
          local.tee 5
          local.get 3
          i32.const -1
          i32.eq
          local.tee 6
          i32.and
          br_if 0 (;@3;)
          local.get 5
          br_if 1 (;@2;)
          local.get 6
          br_if 1 (;@2;)
          local.get 2
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          i32.load16_u
          i32.eqz
          br_if 1 (;@2;)
        end
        block  ;; label = @3
          local.get 4
          i32.const 4
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=16
          i32.const 4
          i32.sub
          i32.const 1
          i32.atomic.rmw.sub
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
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
        return
      end
      block  ;; label = @2
        local.get 4
        i32.const 4
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=16
        i32.const 4
        i32.sub
        i32.const 1
        i32.atomic.rmw.sub
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=16
        i32.const 4
        i32.sub
        call $fn_214
      end
      local.get 3
      i32.const -1
      i32.eq
      if  ;; label = @2
        local.get 2
        call $fn_577
        local.set 3
      end
      local.get 3
      local.get 1
      i32.const 0
      i32.ne
      i32.add
      local.set 1
      local.get 3
      i32.const 1023
      i32.le_s
      if (result i32)  ;; label = @2
        local.get 3
        i32.const 5
        i32.shl
        i32.const 8
        i32.or
      else
        local.get 0
        local.get 3
        i32.store offset=8
        i32.const 65512
      end
      local.set 3
      local.get 0
      local.get 2
      i32.store offset=16
      local.get 0
      local.get 3
      i32.store16 offset=4
      local.get 0
      local.get 1
      i32.store offset=12
    end)
  ;; Function 1024
  ;; Public source: SkMipmap::ComputeLevelCount(int, int) | src/core/SkMipmap.cpp | match: exact
  (func $fn_1024 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      local.get 0
      local.get 1
      i32.gt_u
      select
      local.tee 0
      i32.const 2
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.clz
      i32.const 31
      i32.xor
      local.set 2
    end
    local.get 2)
  ;; Function 1025
  ;; Public source: skif::FilterResult::~FilterResult() | src/core/SkCanvas.cpp (shared by several files) | match: likely
  (func $fn_1025 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=76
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
  ;; Function 1026
  ;; Public source: SkColorFilter::filterColor4f(SkRGBA4f<(SkAlphaType)3> const&, SkColorSpace*, SkColorSpace*) const | src/core/SkColorFilter.cpp | match: exact
  (func $fn_1026 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 f32 f32 f32 f32)
    global.get 0
    i32.const 160
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 2
    v128.load align=4
    v128.store offset=144
    local.get 5
    i32.const 12
    i32.add
    local.tee 2
    local.get 3
    i32.const 3
    local.get 4
    i32.const 2
    call $fn_428
    local.get 5
    i32.const 144
    i32.add
    local.tee 3
    call $fn_629
    local.get 2
    local.get 1
    local.get 3
    local.get 4
    local.get 1
    i32.load
    i32.load offset=44
    call_indirect (type 6)
    local.get 0
    f32.const 0x1p+0 (;=1;)
    local.get 5
    f32.load offset=24
    local.tee 7
    f32.const 0x0p+0 (;=0;)
    local.get 7
    f32.const 0x0p+0 (;=0;)
    f32.gt
    select
    local.get 7
    f32.const 0x1p+0 (;=1;)
    f32.gt
    select
    local.tee 7
    f32.const 0x0p+0 (;=0;)
    f32.ne
    if (result f32)  ;; label = @1
      f32.const 0x1p+0 (;=1;)
      local.get 7
      f32.div
      local.tee 6
      local.get 5
      f32.load offset=20
      f32.mul
      local.set 9
      local.get 6
      local.get 5
      f32.load offset=16
      f32.mul
      local.set 8
      local.get 6
      local.get 5
      f32.load offset=12
      f32.mul
      local.set 6
      local.get 7
    else
      f32.const 0x0p+0 (;=0;)
    end
    f32.store offset=12
    local.get 0
    local.get 9
    f32.store offset=8
    local.get 0
    local.get 8
    f32.store offset=4
    local.get 0
    local.get 6
    f32.store
    local.get 5
    i32.const 160
    i32.add
    global.set 0)
  ;; Function 1027
  ;; Public source: unsigned int std::__2::__sort3[abi:nn190106]<std::__2::_ClassicAlgPolicy, (anonymous namespace)::EntryComparator&, (anonymous namespace)::Entry*>((anonymous namespace)::Entry*, (anonymous namespace)::Entry*, (anonymous namespace)::Entry*, (anonymous namespace)::EntryComparator&) | src/core/SkFlattenable.cpp | match: exact
  ;; Direct call path from pencil_picture_serialize
  (func $via_picture_serialize_1027 (type 4) (param i32 i32 i32)
    (local i64 i32 i32)
    local.get 1
    i32.load
    local.tee 4
    local.get 0
    i32.load
    call $fn_235
    local.set 5
    local.get 2
    i32.load
    local.get 4
    call $fn_235
    local.set 4
    block  ;; label = @1
      local.get 5
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 4
        i32.const 0
        i32.ge_s
        br_if 1 (;@1;)
        local.get 1
        i64.load align=4
        local.set 3
        local.get 1
        local.get 2
        i64.load align=4
        i64.store align=4
        local.get 2
        local.get 3
        i64.store align=4
        local.get 1
        i32.load
        local.get 0
        i32.load
        call $fn_235
        i32.const 0
        i32.ge_s
        br_if 1 (;@1;)
        local.get 0
        i64.load align=4
        local.set 3
        local.get 0
        local.get 1
        i64.load align=4
        i64.store align=4
        local.get 1
        local.get 3
        i64.store align=4
        return
      end
      local.get 0
      i64.load align=4
      local.set 3
      block  ;; label = @2
        local.get 4
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 0
          local.get 2
          i64.load align=4
          i64.store align=4
          br 1 (;@2;)
        end
        local.get 0
        local.get 1
        i64.load align=4
        i64.store align=4
        local.get 1
        local.get 3
        i64.store align=4
        local.get 2
        i32.load
        local.get 3
        i32.wrap_i64
        call $fn_235
        i32.const 0
        i32.ge_s
        br_if 1 (;@1;)
        local.get 1
        local.get 2
        i64.load align=4
        i64.store align=4
      end
      local.get 2
      local.get 3
      i64.store align=4
    end)
  ;; Function 1028
  ;; Public source: SkColorSpace::Equals(SkColorSpace const*, SkColorSpace const*) | src/core/SkColorSpace.cpp | match: exact
  ;; Direct call path from pencil_image_reinterpret_color_space
  ;; Direct callers in the API: pencil_image_reinterpret_color_space
  (func $via_image_reinterpret_color_space_1028 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    local.get 1
    i32.eq
    if  ;; label = @1
      i32.const 1
      return
    end
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i64.load32_u offset=8
      local.get 0
      i64.load32_u offset=4
      i64.const 32
      i64.shl
      i64.or
      local.get 1
      i64.load32_u offset=8
      local.get 1
      i64.load32_u offset=4
      i64.const 32
      i64.shl
      i64.or
      i64.eq
      local.set 2
    end
    local.get 2)
  ;; Function 1029
  ;; Direct callers in the API: pencil_paint_set_image_filter
  (func $fn_1029 (type 2) (param i32 i32)
    (local i32)
    local.get 1
    i32.load
    local.set 2
    local.get 1
    i32.const 0
    i32.store
    local.get 0
    i32.load offset=16
    local.set 1
    local.get 0
    local.get 2
    i32.store offset=16
    block  ;; label = @1
      local.get 1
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
    end)
  ;; Function 1030
  (func $fn_1030 (type 3) (param i32 i32) (result i32)
    (local f32 i32 i32 i64)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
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
    local.get 3
    i32.const 12
    i32.add
    i32.const 0
    i32.const 3
    call $fn_508
    i32.const 3
    call $fn_428
    local.get 1
    f32.load offset=12
    local.set 2
    local.get 1
    i64.load align=4
    local.set 5
    local.get 0
    local.get 1
    f32.load offset=8
    f32.store offset=32
    local.get 0
    i32.const 24
    i32.add
    local.tee 1
    local.get 5
    i64.store align=4
    local.get 0
    f32.const 0x1p+0 (;=1;)
    local.get 2
    f32.const 0x0p+0 (;=0;)
    local.get 2
    f32.const 0x0p+0 (;=0;)
    f32.gt
    select
    local.get 2
    f32.const 0x1p+0 (;=1;)
    f32.gt
    select
    f32.store offset=36
    local.get 1
    call $fn_629
    local.get 3
    i32.const 144
    i32.add
    global.set 0
    local.get 0)
  ;; Function 1031
  ;; Direct callers in the API: pencil_surface_make_compatible_surface, pencil_surface_make_raster
  (func $fn_1031 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=12
          local.tee 3
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=16
          local.tee 5
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 3
          i32.const 536870911
          i32.gt_u
          br_if 0 (;@3;)
          local.get 5
          i32.const 536870911
          i32.gt_u
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=4
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=8
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 4
      i32.const 8
      i32.add
      local.get 1
      i32.const 0
      call $fn_2037
      local.get 4
      i32.load offset=8
      local.tee 3
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 3
      i64.const 0
      i64.store offset=24 align=4
      local.get 3
      i32.const 1
      i32.store8 offset=20
      i32.const 92
      call $allocate_or_abort_207
      local.get 4
      i32.const 0
      i32.store offset=8
      call $fn_1811
      local.get 3
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
      local.get 4
      local.get 3
      i32.store offset=12
      local.get 1
      local.get 4
      i32.const 12
      i32.add
      local.get 2
      call $fn_5214
      local.set 2
      block  ;; label = @2
        local.get 4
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
      local.get 3
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 3
        local.get 3
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 0
      local.get 2
      i32.store
      local.get 4
      i32.load offset=8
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
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1032
  ;; Public source: skia_private::TArray<skif::FilterResult::Builder::SampledFilterResult, false>::push_back(skif::FilterResult::Builder::SampledFilterResult&&) | src/effects/imagefilters/SkBlendImageFilter.cpp (shared by several files) | match: close
  (func $fn_1032 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 2
      local.get 0
      i32.load offset=8
      i32.const 1
      i32.shr_u
      i32.lt_s
      if  ;; label = @2
        local.get 1
        i32.load
        local.set 3
        local.get 0
        i32.load
        local.get 1
        i32.const 0
        i32.store
        local.get 2
        i32.const 144
        i32.mul
        i32.add
        local.tee 2
        local.get 3
        i32.store
        local.get 2
        i32.const 4
        i32.add
        local.get 1
        i32.const 4
        i32.add
        i32.const 72
        memory.copy
        local.get 1
        i32.load offset=76
        local.set 3
        local.get 1
        i32.const 0
        i32.store offset=76
        local.get 2
        local.get 3
        i32.store offset=76
        local.get 2
        local.get 1
        v128.load offset=80 align=4
        v128.store offset=80 align=4
        local.get 2
        local.get 1
        v128.load offset=112 align=4
        v128.store offset=112 align=4
        local.get 2
        local.get 1
        v128.load offset=96 align=4
        v128.store offset=96 align=4
        local.get 2
        local.get 1
        v128.load offset=128 align=4
        v128.store offset=128 align=4
        br 1 (;@1;)
      end
      local.get 2
      i32.const 29826161
      i32.ge_u
      if  ;; label = @2
        call $fn_230
        local.get 0
        i32.load offset=4
        local.set 2
      end
      local.get 4
      i64.const 29826161
      i64.store offset=24
      local.get 4
      i32.const 144
      i32.store offset=16
      local.get 4
      i32.const 8
      i32.add
      local.get 4
      i32.const 16
      i32.add
      local.get 2
      i32.const 1
      i32.add
      f64.const 0x1.8p+0 (;=1.5;)
      call $fn_220
      local.get 1
      i32.load
      local.set 3
      local.get 0
      i32.load offset=4
      local.set 2
      local.get 4
      i32.load offset=8
      local.get 1
      i32.const 0
      i32.store
      local.get 2
      i32.const 144
      i32.mul
      i32.add
      local.tee 2
      local.get 3
      i32.store
      local.get 2
      i32.const 4
      i32.add
      local.get 1
      i32.const 4
      i32.add
      i32.const 72
      memory.copy
      local.get 1
      i32.load offset=76
      local.set 3
      local.get 1
      i32.const 0
      i32.store offset=76
      local.get 2
      local.get 3
      i32.store offset=76
      local.get 2
      local.get 1
      v128.load offset=80 align=4
      v128.store offset=80 align=4
      local.get 2
      local.get 1
      v128.load offset=128 align=4
      v128.store offset=128 align=4
      local.get 2
      local.get 1
      v128.load offset=112 align=4
      v128.store offset=112 align=4
      local.get 2
      local.get 1
      v128.load offset=96 align=4
      v128.store offset=96 align=4
      local.get 4
      i64.load offset=8
      local.tee 8
      i32.wrap_i64
      local.set 3
      local.get 0
      i32.load offset=4
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        loop  ;; label = @3
          local.get 5
          i32.const 144
          i32.mul
          local.tee 6
          local.get 0
          i32.load
          i32.add
          local.tee 1
          i32.load
          local.set 7
          local.get 1
          i32.const 0
          i32.store
          local.get 3
          local.get 6
          i32.add
          local.tee 2
          local.get 7
          i32.store
          local.get 2
          i32.const 4
          i32.add
          local.get 1
          i32.const 4
          i32.add
          i32.const 72
          memory.copy
          local.get 1
          i32.load offset=76
          local.set 7
          local.get 1
          i32.const 0
          i32.store offset=76
          local.get 2
          local.get 7
          i32.store offset=76
          local.get 2
          local.get 1
          v128.load offset=80 align=4
          v128.store offset=80 align=4
          local.get 2
          local.get 1
          v128.load offset=128 align=4
          v128.store offset=128 align=4
          local.get 2
          local.get 1
          v128.load offset=112 align=4
          v128.store offset=112 align=4
          local.get 2
          local.get 1
          v128.load offset=96 align=4
          v128.store offset=96 align=4
          block  ;; label = @4
            local.get 0
            i32.load
            local.get 6
            i32.add
            local.tee 2
            i32.load offset=76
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
          block  ;; label = @4
            local.get 2
            i32.load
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
          local.get 5
          i32.const 1
          i32.add
          local.tee 5
          local.get 0
          i32.load offset=4
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load8_u offset=8
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        i32.load
        call $free_if_nonzero_208
      end
      local.get 0
      local.get 3
      i32.store
      local.get 0
      local.get 8
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      i32.const 144
      i32.div_u
      i32.const 1
      i32.shl
      i32.const 1
      i32.or
      i32.store offset=8
    end
    local.get 0
    local.get 0
    i32.load offset=4
    i32.const 1
    i32.add
    i32.store offset=4
    local.get 4
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 1033
  ;; Public source: GrShape::convex(bool) const | src/gpu/ganesh/geometry/GrShape.cpp | match: exact
  (func $fn_1033 (type 3) (param i32 i32) (result i32)
    (local i32 f32)
    i32.const 1
    local.set 2
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load8_u offset=52
                br_table 5 (;@1;) 2 (;@4;) 5 (;@1;) 5 (;@1;) 0 (;@6;) 1 (;@5;) 2 (;@4;) 3 (;@3;)
              end
              local.get 1
              br_if 3 (;@2;)
              local.get 0
              i32.load
              local.tee 1
              i32.load offset=56
              local.tee 2
              if (result i32)  ;; label = @6
                local.get 1
                i32.load offset=52
                local.get 2
                i32.add
                i32.const 1
                i32.sub
                i32.load8_u
                i32.const 5
                i32.eq
              else
                i32.const 0
              end
              br_if 3 (;@2;)
              i32.const 0
              return
            end
            block (result i32)  ;; label = @5
              local.get 0
              i32.load8_u offset=24
              local.set 2
              block (result i32)  ;; label = @6
                local.get 0
                f32.load offset=20
                f32.abs
                local.tee 3
                f32.const 0x1.68p+8 (;=360;)
                f32.ge
                if  ;; label = @7
                  i32.const 1
                  local.get 1
                  br_if 1 (;@6;)
                  drop
                end
                local.get 3
                f32.const 0x1.68p+7 (;=180;)
                f32.le
                local.get 2
                br_if 1 (;@5;)
                drop
                local.get 3
                f32.const 0x1.68p+8 (;=360;)
                f32.le
              end
            end
            return
          end
          i32.const 0
          return
        end
        unreachable
      end
      local.get 0
      call $fn_1134
      local.set 2
    end
    local.get 2)
  ;; Function 1034
  ;; Public source: SkSL::RP::Generator::makeLValue(SkSL::Expression const&, bool) | src/sksl/codegen/SkSLRasterPipelineCodeGenerator.cpp | match: likely
  (func $fn_1034 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 11
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 1
                    i32.load offset=8
                    i32.const 37
                    i32.sub
                    br_table 2 (;@6;) 4 (;@4;) 4 (;@4;) 3 (;@5;) 4 (;@4;) 4 (;@4;) 4 (;@4;) 4 (;@4;) 4 (;@4;) 4 (;@4;) 1 (;@7;) 4 (;@4;) 4 (;@4;) 0 (;@8;) 4 (;@4;)
                  end
                  local.get 1
                  i32.load offset=16
                  local.set 1
                  block  ;; label = @8
                    local.get 0
                    i32.load offset=224
                    local.tee 3
                    i32.const 0
                    i32.le_s
                    br_if 0 (;@8;)
                    i32.const 1
                    local.get 1
                    i32.const 16
                    i32.shr_u
                    local.get 1
                    i32.xor
                    i32.const -2048144789
                    i32.mul
                    local.tee 2
                    i32.const 13
                    i32.shr_u
                    local.get 2
                    i32.xor
                    i32.const -1028477387
                    i32.mul
                    local.tee 2
                    i32.const 16
                    i32.shr_u
                    local.get 2
                    i32.xor
                    local.tee 2
                    local.get 2
                    i32.const 1
                    i32.le_u
                    select
                    local.tee 5
                    local.get 3
                    i32.const 1
                    i32.sub
                    i32.and
                    local.set 2
                    local.get 0
                    i32.load offset=228
                    local.set 4
                    i32.const 0
                    local.set 0
                    loop  ;; label = @9
                      local.get 4
                      local.get 2
                      i32.const 3
                      i32.shl
                      i32.add
                      local.tee 6
                      i32.load
                      local.tee 7
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 5
                      local.get 7
                      i32.eq
                      if  ;; label = @10
                        local.get 6
                        i32.load offset=4
                        local.get 1
                        i32.eq
                        br_if 7 (;@3;)
                      end
                      local.get 2
                      local.get 3
                      i32.const 0
                      local.get 2
                      i32.const 0
                      i32.le_s
                      select
                      i32.add
                      i32.const 1
                      i32.sub
                      local.set 2
                      local.get 0
                      i32.const 1
                      i32.add
                      local.tee 0
                      local.get 3
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  i32.const 12
                  call $allocate_or_abort_207
                  local.tee 2
                  local.get 1
                  i32.store offset=8
                  local.get 2
                  i32.const 0
                  i32.store offset=4
                  local.get 2
                  i32.const 936172
                  i32.store
                  br 6 (;@1;)
                end
                local.get 0
                local.get 1
                i32.load offset=16
                local.get 2
                call $fn_1034
                local.tee 3
                i32.eqz
                if  ;; label = @7
                  i32.const 0
                  local.set 2
                  br 6 (;@1;)
                end
                local.get 1
                i32.const 20
                i32.add
                local.set 0
                local.get 1
                i32.load8_u offset=24
                local.tee 1
                i32.const 2
                i32.lt_u
                br_if 4 (;@2;)
                local.get 0
                i32.load8_u
                local.set 5
                i32.const 1
                local.set 2
                loop  ;; label = @7
                  local.get 0
                  local.get 2
                  i32.add
                  i32.load8_u
                  local.get 2
                  local.get 5
                  i32.add
                  i32.const 255
                  i32.and
                  i32.eq
                  if  ;; label = @8
                    local.get 1
                    local.get 2
                    i32.const 1
                    i32.add
                    local.tee 2
                    i32.ne
                    br_if 1 (;@7;)
                    br 6 (;@2;)
                  end
                end
                i32.const 16
                call $allocate_or_abort_207
                local.tee 2
                local.get 0
                i32.store offset=12
                local.get 2
                local.get 3
                i32.store offset=8
                local.get 2
                i32.const 0
                i32.store offset=4
                local.get 2
                i32.const 936252
                i32.store
                br 5 (;@1;)
              end
              local.get 0
              local.get 1
              i32.load offset=24
              local.get 2
              call $fn_1034
              local.tee 5
              i32.eqz
              if  ;; label = @6
                i32.const 0
                local.set 2
                br 5 (;@1;)
              end
              global.get 0
              i32.const 16
              i32.sub
              local.tee 0
              global.set 0
              local.get 0
              i32.const 8
              i32.add
              local.get 1
              i32.load offset=24
              i32.load offset=12
              local.tee 2
              local.get 2
              i32.load
              i32.load offset=72
              call_indirect (type 2)
              local.get 1
              i32.load offset=16
              local.tee 4
              i32.const 0
              i32.gt_s
              if  ;; label = @6
                i32.const 0
                local.set 2
                loop  ;; label = @7
                  local.get 0
                  i32.load offset=12
                  local.get 2
                  i32.le_u
                  if  ;; label = @8
                    unreachable
                  end
                  local.get 0
                  i32.load offset=8
                  local.get 2
                  i32.const 72
                  i32.mul
                  i32.add
                  i32.load offset=68
                  local.tee 6
                  local.get 6
                  i32.load
                  i32.load offset=64
                  call_indirect (type 1)
                  local.get 3
                  i32.add
                  local.set 3
                  local.get 2
                  i32.const 1
                  i32.add
                  local.tee 2
                  local.get 4
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 0
              i32.const 16
              i32.add
              global.set 0
              local.get 1
              i32.load offset=12
              local.tee 0
              local.get 0
              i32.load
              i32.load offset=64
              call_indirect (type 1)
              local.set 0
              i32.const 20
              call $allocate_or_abort_207
              local.tee 2
              local.get 0
              i32.store offset=16
              local.get 2
              local.get 3
              i32.store offset=12
              local.get 2
              local.get 5
              i32.store offset=8
              local.get 2
              i32.const 0
              i32.store offset=4
              local.get 2
              i32.const 936212
              i32.store
              br 4 (;@1;)
            end
            global.get 0
            i32.const 80
            i32.sub
            local.tee 4
            global.set 0
            local.get 1
            local.tee 5
            i32.load offset=16
            local.tee 9
            i32.load offset=8
            i32.const 47
            i32.eq
            if  ;; label = @5
              local.get 0
              i32.const 4
              i32.add
              local.set 1
              block  ;; label = @6
                local.get 9
                i32.load8_u offset=24
                local.tee 7
                i32.eqz
                br_if 0 (;@6;)
                local.get 9
                i32.const 20
                i32.add
                local.set 6
                local.get 7
                i32.const 4
                i32.ge_u
                if  ;; label = @7
                  local.get 7
                  i32.const 252
                  i32.and
                  local.set 12
                  loop  ;; label = @8
                    local.get 4
                    i32.const 32
                    i32.add
                    local.tee 8
                    local.get 3
                    i32.const 3
                    i32.shl
                    i32.add
                    local.get 3
                    local.get 6
                    i32.add
                    i32.load8_s
                    f64.convert_i32_s
                    f64.store
                    local.get 3
                    i32.const 1
                    i32.or
                    local.tee 10
                    i32.const 3
                    i32.shl
                    local.get 8
                    i32.add
                    local.get 6
                    local.get 10
                    i32.add
                    i32.load8_s
                    f64.convert_i32_s
                    f64.store
                    local.get 3
                    i32.const 2
                    i32.or
                    local.tee 10
                    i32.const 3
                    i32.shl
                    local.get 8
                    i32.add
                    local.get 6
                    local.get 10
                    i32.add
                    i32.load8_s
                    f64.convert_i32_s
                    f64.store
                    local.get 8
                    local.get 3
                    i32.const 3
                    i32.or
                    local.tee 10
                    i32.const 3
                    i32.shl
                    i32.add
                    local.get 6
                    local.get 10
                    i32.add
                    i32.load8_s
                    f64.convert_i32_s
                    f64.store
                    local.get 3
                    i32.const 4
                    i32.add
                    local.set 3
                    local.get 13
                    i32.const 4
                    i32.add
                    local.tee 13
                    local.get 12
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 7
                i32.const 3
                i32.and
                local.tee 8
                i32.eqz
                br_if 0 (;@6;)
                loop  ;; label = @7
                  local.get 4
                  i32.const 32
                  i32.add
                  local.get 3
                  i32.const 3
                  i32.shl
                  i32.add
                  local.get 3
                  local.get 6
                  i32.add
                  i32.load8_s
                  f64.convert_i32_s
                  f64.store
                  local.get 3
                  i32.const 1
                  i32.add
                  local.set 3
                  local.get 14
                  i32.const 1
                  i32.add
                  local.tee 14
                  local.get 8
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 1
              i32.load
              i32.load offset=32
              local.get 1
              local.get 7
              i32.const 1
              call $fn_605
              local.set 3
              local.get 4
              local.get 5
              i32.load offset=4
              local.tee 6
              i32.store offset=16
              local.get 4
              local.get 6
              i32.store offset=28
              local.get 1
              local.get 4
              i32.const 16
              i32.add
              local.get 3
              local.get 4
              i32.const 32
              i32.add
              call $fn_523
              local.set 6
              local.get 4
              local.get 5
              i32.load offset=4
              i32.store offset=24
              local.get 4
              local.get 5
              i32.load offset=20
              local.tee 3
              i32.load offset=4
              local.tee 7
              i32.store offset=76
              local.get 3
              i32.load
              i32.load offset=24
              local.set 8
              local.get 4
              local.get 7
              i32.store offset=12
              local.get 3
              local.get 4
              i32.const 12
              i32.add
              local.get 8
              call_indirect (type 3)
              local.set 3
              local.get 4
              local.get 4
              i32.load offset=24
              i32.store offset=8
              local.get 1
              local.get 4
              i32.const 8
              i32.add
              local.get 6
              local.get 3
              call $fn_2543
              local.set 6
              local.get 4
              local.get 5
              i32.load offset=4
              i32.store offset=20
              local.get 4
              local.get 9
              i32.load offset=16
              local.tee 3
              i32.load offset=4
              local.tee 7
              i32.store offset=76
              local.get 3
              i32.load
              i32.load offset=24
              local.set 9
              local.get 4
              local.get 7
              i32.store offset=4
              local.get 3
              local.get 4
              i32.const 4
              i32.add
              local.get 9
              call_indirect (type 3)
              local.set 3
              local.get 4
              local.get 4
              i32.load offset=20
              i32.store
              local.get 1
              local.get 4
              local.get 3
              local.get 6
              call $fn_2543
              local.set 3
            end
            local.get 4
            i32.const 80
            i32.add
            global.set 0
            local.get 3
            if  ;; label = @5
              local.get 0
              local.get 3
              local.get 2
              call $fn_1034
              local.tee 2
              if  ;; label = @6
                local.get 2
                i32.load offset=4
                local.set 0
                local.get 2
                local.get 3
                i32.store offset=4
                local.get 0
                i32.eqz
                br_if 5 (;@1;)
                local.get 0
                local.get 0
                i32.load
                i32.load offset=4
                call_indirect (type 0)
                br 5 (;@1;)
              end
              local.get 3
              local.get 3
              i32.load
              i32.load offset=4
              call_indirect (type 0)
              i32.const 0
              local.set 2
              br 4 (;@1;)
            end
            local.get 0
            local.get 5
            i32.load offset=16
            local.get 2
            call $fn_1034
            local.tee 3
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 2
              br 4 (;@1;)
            end
            local.get 5
            i32.load offset=20
            local.get 11
            i32.const 8
            i32.add
            call $fn_1767
            if  ;; label = @5
              local.get 5
              i32.load offset=12
              local.tee 0
              local.get 0
              i32.load
              i32.load offset=64
              call_indirect (type 1)
              local.set 0
              local.get 11
              i32.load offset=8
              local.set 1
              i32.const 20
              call $allocate_or_abort_207
              local.tee 2
              local.get 0
              i32.store offset=16
              local.get 2
              local.get 0
              local.get 1
              i32.mul
              i32.store offset=12
              local.get 2
              local.get 3
              i32.store offset=8
              local.get 2
              i32.const 0
              i32.store offset=4
              local.get 2
              i32.const 936212
              i32.store
              br 4 (;@1;)
            end
            i32.const 36
            call $allocate_or_abort_207
            local.tee 1
            local.get 5
            i32.store offset=32
            i32.const 0
            local.set 2
            local.get 1
            i32.const 0
            i32.store8 offset=28
            local.get 1
            i32.const 0
            i32.store8 offset=16
            local.get 1
            local.get 3
            i32.store offset=12
            local.get 1
            i64.const 0
            i64.store offset=4 align=4
            local.get 1
            i32.const 936292
            i32.store
            global.get 0
            i32.const 16
            i32.sub
            local.tee 5
            global.set 0
            local.get 1
            local.get 0
            i32.store offset=8
            local.get 1
            i32.load8_u offset=28
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 1
              i32.load offset=16
              local.get 5
              local.get 1
              i32.load offset=20
              i32.store offset=8
              i32.const 184
              i32.add
              local.get 5
              i32.const 8
              i32.add
              call $fn_645
            end
            local.get 1
            local.get 0
            i32.store offset=16
            block  ;; label = @5
              local.get 0
              i32.load offset=188
              local.tee 4
              if  ;; label = @6
                local.get 0
                i32.load offset=184
                local.get 4
                i32.const 2
                i32.shl
                i32.add
                i32.const 4
                i32.sub
                i32.load
                local.set 3
                local.get 0
                local.get 4
                i32.const 1
                i32.sub
                i32.store offset=188
                br 1 (;@5;)
              end
              local.get 0
              local.get 0
              i32.load offset=180
              i32.const 1
              i32.add
              local.tee 3
              i32.store offset=180
            end
            local.get 1
            i32.const 1
            i32.store8 offset=28
            i32.const 0
            local.set 0
            local.get 1
            i32.const 0
            i32.store offset=24
            local.get 1
            local.get 3
            i32.store offset=20
            local.get 5
            i32.const 8
            i32.add
            local.get 1
            i32.load offset=12
            local.tee 3
            local.get 3
            i32.load
            i32.load offset=20
            call_indirect (type 2)
            block  ;; label = @5
              local.get 5
              i32.load offset=12
              br_if 0 (;@5;)
              local.get 1
              local.get 1
              i32.load offset=16
              local.tee 3
              i32.load offset=176
              local.tee 6
              i32.store offset=24
              local.get 6
              local.get 1
              i32.load offset=20
              local.tee 4
              i32.ne
              if  ;; label = @6
                local.get 3
                local.get 4
                i32.store offset=44
                local.get 3
                local.get 4
                i32.store offset=176
              end
              local.get 1
              i32.load offset=8
              local.get 1
              i32.load offset=32
              i32.load offset=20
              i32.const 1
              call $fn_266
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.load offset=32
              i32.load offset=12
              local.tee 0
              local.get 0
              i32.load
              i32.load offset=64
              call_indirect (type 1)
              i32.const 1
              i32.ne
              if  ;; label = @6
                local.get 1
                i32.load offset=8
                i32.const 24
                i32.add
                local.get 1
                i32.load offset=32
                i32.load offset=12
                local.tee 0
                local.get 0
                i32.load
                i32.load offset=64
                call_indirect (type 1)
                i32.const 1
                call $fn_543
                local.get 1
                i32.load offset=8
                i32.const 24
                i32.add
                i32.const 396
                i32.const 1
                call $fn_402
              end
              local.get 1
              i32.load offset=12
              local.tee 0
              local.get 0
              i32.load
              i32.load offset=16
              call_indirect (type 1)
              local.tee 0
              if  ;; label = @6
                local.get 0
                i32.load
                local.get 5
                i64.const 4294967296
                i64.store offset=8
                local.get 0
                i32.load offset=4
                local.set 0
                local.get 5
                i64.const 4294967296
                i64.store
                i32.const 24
                i32.add
                local.get 5
                local.get 0
                i32.const 1
                call $fn_1356
                local.get 1
                i32.load offset=8
                i32.const 24
                i32.add
                i32.const 374
                i32.const 1
                call $fn_402
              end
              i32.const 1
              local.set 0
              local.get 1
              i32.load offset=24
              local.tee 3
              local.get 1
              i32.load offset=16
              local.tee 4
              i32.load offset=176
              i32.eq
              br_if 0 (;@5;)
              local.get 4
              local.get 3
              i32.store offset=44
              local.get 4
              local.get 3
              i32.store offset=176
            end
            local.get 5
            i32.const 16
            i32.add
            global.set 0
            local.get 0
            if  ;; label = @5
              local.get 1
              local.set 2
              br 4 (;@1;)
            end
            local.get 1
            call $fn_3378
            call $free
            br 3 (;@1;)
          end
          local.get 2
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 2
            br 3 (;@1;)
          end
          i32.const 36
          call $allocate_or_abort_207
          local.tee 2
          i32.const 0
          i32.store8 offset=28
          local.get 2
          i32.const 0
          i32.store8 offset=16
          local.get 2
          local.get 1
          i32.store offset=12
          local.get 2
          i64.const 0
          i64.store offset=4 align=4
          local.get 2
          i32.const 936332
          i32.store
          local.get 2
          local.get 1
          i32.load offset=12
          local.tee 0
          local.get 0
          i32.load
          i32.load offset=64
          call_indirect (type 1)
          i32.store offset=32
          br 2 (;@1;)
        end
        i32.const 12
        call $allocate_or_abort_207
        local.tee 2
        local.get 1
        i32.store offset=8
        local.get 2
        i32.const 0
        i32.store offset=4
        local.get 2
        i32.const 936132
        i32.store
        br 1 (;@1;)
      end
      i32.const 20
      call $allocate_or_abort_207
      local.set 2
      local.get 0
      i32.load8_s
      local.set 0
      local.get 2
      local.get 1
      i32.store offset=16
      local.get 2
      local.get 0
      i32.store offset=12
      local.get 2
      local.get 3
      i32.store offset=8
      local.get 2
      i32.const 0
      i32.store offset=4
      local.get 2
      i32.const 936212
      i32.store
    end
    local.get 11
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 1035
  ;; Public source: SkSL::RP::Program::appendCopy(skia_private::TArray<SkSL::RP::Program::Stage, true>*, SkArenaAlloc*, std::byte*, SkSL::RP::ProgramOp, unsigned int, int, unsigned int, int, int) const | src/sksl/codegen/SkSLRasterPipelineBuilder.cpp | match: exact
  (func $fn_1035 (type 36) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 10
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 9
        i32.const 5
        i32.ge_s
        if  ;; label = @3
          local.get 8
          i32.const 4
          i32.shl
          local.set 12
          local.get 6
          i32.const 4
          i32.shl
          local.set 13
          local.get 9
          local.set 11
          loop  ;; label = @4
            local.get 0
            local.get 1
            local.get 2
            local.get 3
            local.get 4
            local.get 5
            local.get 6
            local.get 7
            local.get 8
            i32.const 4
            call $fn_1035
            local.get 7
            local.get 12
            i32.add
            local.set 7
            local.get 5
            local.get 13
            i32.add
            local.set 5
            local.get 11
            i32.const 8
            i32.gt_u
            local.get 11
            i32.const 4
            i32.sub
            local.tee 9
            local.set 11
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 9
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          i32.const 1
          local.set 11
          local.get 3
          local.get 7
          i32.add
          local.tee 3
          i32.load
          local.set 0
          local.get 9
          i32.const 1
          i32.eq
          br_if 1 (;@2;)
          loop  ;; label = @4
            local.get 0
            local.get 3
            local.get 11
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.ne
            br_if 1 (;@3;)
            local.get 9
            local.get 11
            i32.const 1
            i32.add
            local.tee 11
            i32.ne
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 10
        local.get 4
        local.get 9
        i32.add
        i32.const 1
        i32.sub
        i32.store offset=8
        local.get 5
        i64.extend_i32_u
        local.get 7
        i64.extend_i32_u
        i64.const 32
        i64.shl
        i64.or
        local.set 15
        local.get 2
        i32.const 0
        local.get 2
        i32.load offset=4
        local.tee 7
        i32.sub
        i32.const 3
        i32.and
        local.tee 5
        i32.const 8
        i32.or
        local.get 2
        i32.load offset=8
        local.get 7
        i32.sub
        i32.gt_u
        if (result i32)  ;; label = @3
          local.get 2
          i32.const 8
          i32.const 4
          call $fn_232
          i32.const 0
          local.get 2
          i32.load offset=4
          local.tee 7
          i32.sub
          i32.const 3
          i32.and
        else
          local.get 5
        end
        local.get 7
        i32.add
        local.tee 0
        i32.const 8
        i32.add
        i32.store offset=4
        local.get 0
        local.get 15
        i64.store align=4
        local.get 10
        local.get 0
        i32.store offset=12
        local.get 1
        local.get 10
        i32.const 8
        i32.add
        call $fn_281
        br 1 (;@1;)
      end
      local.get 10
      local.get 9
      i32.const 330
      i32.add
      i32.store offset=8
      local.get 0
      i64.extend_i32_u
      local.get 5
      i64.extend_i32_u
      i64.const 32
      i64.shl
      i64.or
      local.set 15
      local.get 2
      i32.const 0
      local.get 2
      i32.load offset=4
      local.tee 7
      i32.sub
      i32.const 3
      i32.and
      local.tee 5
      i32.const 8
      i32.or
      local.get 2
      i32.load offset=8
      local.get 7
      i32.sub
      i32.gt_u
      if (result i32)  ;; label = @2
        local.get 2
        i32.const 8
        i32.const 4
        call $fn_232
        i32.const 0
        local.get 2
        i32.load offset=4
        local.tee 7
        i32.sub
        i32.const 3
        i32.and
      else
        local.get 5
      end
      local.get 7
      i32.add
      local.tee 0
      i32.const 8
      i32.add
      i32.store offset=4
      local.get 0
      local.get 15
      i64.store align=4
      local.get 10
      local.get 0
      i32.store offset=12
      local.get 1
      local.get 10
      i32.const 8
      i32.add
      call $fn_281
    end
    local.get 10
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1036
  ;; Public source: SkSL::Analysis::UpdateVariableRefKind(SkSL::Expression*, SkSL::VariableRefKind, SkSL::ErrorReporter*) | src/sksl/SkSLAnalysis.cpp | match: exact
  (func $fn_1036 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 0
    i32.store offset=76
    block  ;; label = @1
      local.get 0
      local.get 3
      i32.const 76
      i32.add
      local.get 2
      call $fn_5420
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=76
      local.tee 4
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 3
        local.get 0
        i32.load offset=4
        i32.store offset=72
        local.get 3
        i32.const 20
        i32.add
        local.tee 1
        local.get 0
        i32.const 17
        local.get 0
        i32.load
        i32.load offset=28
        call_indirect (type 4)
        local.get 3
        local.get 1
        i32.const 113018
        i32.const 28
        call $fn_260
        local.tee 0
        i32.load offset=8
        i32.store offset=40
        local.get 3
        local.get 0
        i64.load align=4
        i64.store offset=32
        local.get 0
        i64.const 0
        i64.store align=4
        local.get 0
        i32.const 0
        i32.store offset=8
        local.get 3
        local.get 3
        i32.const 32
        i32.add
        i32.const 113991
        i32.const 1
        call $fn_212
        local.tee 0
        i32.load offset=8
        i32.store offset=56
        local.get 3
        local.get 0
        i64.load align=4
        i64.store offset=48
        local.get 0
        i64.const 0
        i64.store align=4
        local.get 0
        i32.const 0
        i32.store offset=8
        local.get 3
        local.get 3
        i32.load offset=52
        local.get 3
        i32.load8_s offset=59
        local.tee 0
        local.get 0
        i32.const 0
        i32.lt_s
        local.tee 0
        select
        i32.store offset=68
        local.get 3
        local.get 3
        i32.load offset=48
        local.get 3
        i32.const 48
        i32.add
        local.get 0
        select
        i32.store offset=64
        local.get 3
        local.get 3
        i32.load offset=72
        i32.store offset=16
        local.get 3
        local.get 3
        i64.load offset=64 align=4
        i64.store offset=8
        local.get 2
        local.get 3
        i32.const 16
        i32.add
        local.get 3
        i32.const 8
        i32.add
        call $fn_233
        local.get 3
        i32.load8_s offset=59
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 3
          i32.load offset=56
          drop
          local.get 3
          i32.load offset=48
          call $free
        end
        local.get 3
        i32.load8_s offset=43
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 3
          i32.load offset=40
          drop
          local.get 3
          i32.load offset=32
          call $free
        end
        local.get 3
        i32.load8_s offset=31
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 3
          i32.load offset=28
          drop
          local.get 3
          i32.load offset=20
          call $free
        end
        br 1 (;@1;)
      end
      local.get 4
      local.get 1
      i32.store8 offset=20
      i32.const 1
      local.set 5
    end
    local.get 3
    i32.const 80
    i32.add
    global.set 0
    local.get 5)
  ;; Function 1037
  ;; Public source: SkSL::(anonymous namespace)::ProgramUsageVisitor::visitType(SkSL::Type const&) | src/sksl/analysis/SkSLProgramUsage.cpp | match: exact
  (func $fn_1037 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    local.get 1
    i32.load
    i32.load offset=112
    call_indirect (type 1)
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=40
        call_indirect (type 1)
        local.tee 1
        local.get 1
        i32.load
        i32.load offset=112
        call_indirect (type 1)
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=120
      call_indirect (type 1)
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.get 3
      local.get 1
      i32.store offset=4
      local.get 3
      i32.const 4
      i32.add
      call $fn_1363
      local.tee 2
      local.get 2
      i32.load
      local.get 0
      i32.load offset=8
      i32.add
      i32.store
      local.get 3
      i32.const 8
      i32.add
      local.get 1
      local.get 1
      i32.load
      i32.load offset=72
      call_indirect (type 2)
      local.get 3
      i32.load offset=12
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=8
      local.tee 1
      local.get 2
      i32.const 72
      i32.mul
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 0
        local.get 1
        i32.load offset=68
        call $fn_1037
        local.get 1
        i32.const 72
        i32.add
        local.tee 1
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1038
  ;; Public source: SkSL::SymbolTable::addArrayDimension(SkSL::Context const&, SkSL::Type const*, int) | src/sksl/ir/SkSLSymbolTable.cpp | match: likely
  (func $fn_1038 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 3
      i32.eqz
      if  ;; label = @2
        local.get 2
        local.set 4
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 0
        i32.load
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=17
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 1
          i32.load offset=4
          i32.load8_u
          br_if 1 (;@2;)
          local.get 2
          local.get 2
          i32.load
          i32.load offset=12
          call_indirect (type 1)
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          i32.load
          local.tee 0
          i32.load
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          i32.load8_u offset=17
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
        end
      end
      local.get 5
      i32.const 16
      i32.add
      local.set 6
      global.get 0
      i32.const 32
      i32.sub
      local.tee 4
      global.set 0
      local.get 2
      i32.load offset=16
      local.set 7
      local.get 2
      i32.load offset=12
      local.set 8
      block  ;; label = @2
        local.get 3
        i32.const -1
        i32.eq
        if  ;; label = @3
          local.get 4
          local.get 8
          i32.store offset=4
          local.get 4
          local.get 7
          i32.store
          local.get 6
          i32.const 70269
          local.get 4
          call $fn_421
          br 1 (;@2;)
        end
        local.get 4
        local.get 3
        i32.store offset=24
        local.get 4
        local.get 8
        i32.store offset=20
        local.get 4
        local.get 7
        i32.store offset=16
        local.get 6
        i32.const 70250
        local.get 4
        i32.const 16
        i32.add
        call $fn_421
      end
      local.get 4
      i32.const 32
      i32.add
      global.set 0
      i32.const 1
      local.get 5
      i32.load offset=16
      local.get 6
      local.get 5
      i32.load8_s offset=27
      local.tee 4
      i32.const 0
      i32.lt_s
      local.tee 6
      select
      local.tee 12
      local.get 5
      i32.load offset=20
      local.get 4
      local.get 6
      select
      local.tee 8
      i32.const 0
      call $fn_250
      local.tee 4
      local.get 4
      i32.const 1
      i32.le_u
      select
      local.set 9
      local.get 8
      i64.extend_i32_u
      local.set 15
      local.get 0
      local.set 6
      block  ;; label = @2
        block  ;; label = @3
          loop  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 6
                i32.load offset=28
                local.tee 7
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                local.get 7
                i32.const 1
                i32.sub
                local.get 9
                i32.and
                local.set 4
                local.get 6
                i32.load offset=32
                local.set 13
                i32.const 0
                local.set 10
                loop  ;; label = @7
                  local.get 13
                  local.get 4
                  i32.const 20
                  i32.mul
                  i32.add
                  local.tee 11
                  i32.load
                  local.tee 14
                  i32.eqz
                  br_if 1 (;@6;)
                  block  ;; label = @8
                    local.get 9
                    local.get 14
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 11
                    i64.load offset=4 align=4
                    local.tee 16
                    i64.const 32
                    i64.shr_u
                    local.get 15
                    i64.ne
                    br_if 0 (;@8;)
                    local.get 12
                    local.get 16
                    i32.wrap_i64
                    local.get 8
                    call $fn_219
                    i32.eqz
                    br_if 3 (;@5;)
                  end
                  local.get 4
                  local.get 7
                  i32.const 0
                  local.get 4
                  i32.const 0
                  i32.le_s
                  select
                  i32.add
                  i32.const 1
                  i32.sub
                  local.set 4
                  local.get 10
                  i32.const 1
                  i32.add
                  local.tee 10
                  local.get 7
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 6
              i32.load
              local.tee 6
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
          end
          local.get 11
          i32.load offset=16
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          local.get 4
          i32.load
          i32.load offset=112
          call_indirect (type 1)
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 4
          local.get 4
          i32.load
          i32.load offset=40
          call_indirect (type 1)
          local.get 2
          i32.load
          i32.load offset=28
          call_indirect (type 3)
          br_if 1 (;@2;)
        end
        local.get 5
        i32.load offset=24
        local.set 6
        local.get 5
        i32.const 0
        i32.store offset=24
        local.get 5
        i64.load offset=16
        local.set 15
        local.get 5
        i64.const 0
        i64.store offset=16
        local.get 0
        i32.load offset=20
        local.set 7
        i32.const 16
        call $allocate_or_abort_207
        local.tee 4
        local.get 6
        i32.store offset=12
        local.get 4
        local.get 15
        i64.store offset=4 align=4
        local.get 4
        local.get 7
        i32.store
        local.get 0
        local.get 4
        i32.store offset=20
        local.get 4
        i32.load offset=4
        local.set 6
        local.get 5
        local.get 4
        i32.load offset=8
        local.get 4
        i32.load8_s offset=15
        local.tee 7
        local.get 7
        i32.const 0
        i32.lt_s
        local.tee 7
        select
        i32.store offset=12
        local.get 5
        local.get 6
        local.get 4
        i32.const 4
        i32.add
        local.get 7
        select
        i32.store offset=8
        local.get 5
        local.get 5
        i64.load offset=8 align=4
        i64.store
        local.get 0
        local.get 1
        local.get 0
        local.get 1
        i32.load offset=4
        i32.load8_u
        local.set 0
        i32.const 44
        call $fn_245
        local.tee 4
        local.get 5
        i64.load align=4
        i64.store offset=12 align=4
        local.get 4
        i64.const 42966450175
        i64.store offset=4 align=4
        local.get 4
        i32.const 0
        i32.store8 offset=28
        local.get 4
        i64.const 0
        i64.store offset=20 align=4
        local.get 4
        i32.const 931760
        i32.store
        local.get 4
        i32.const 24
        i32.add
        local.get 2
        i32.const 24
        i32.add
        call $fn_443
        drop
        local.get 4
        local.get 0
        i32.const 0
        i32.ne
        i32.store8 offset=40
        local.get 4
        local.get 3
        i32.store offset=36
        local.get 4
        local.get 2
        i32.store offset=32
        local.get 4
        i32.const 932096
        i32.store
        local.get 4
        call $fn_531
        call $fn_969
      end
      local.get 5
      i32.load8_s offset=27
      i32.const 0
      i32.ge_s
      br_if 0 (;@1;)
      local.get 5
      i32.load offset=24
      drop
      local.get 5
      i32.load offset=16
      call $free
    end
    local.get 5
    i32.const 32
    i32.add
    global.set 0
    local.get 4)
  ;; Function 1039
  ;; Public source: SkSL::cast_expression(SkSL::Context const&, SkSL::Position, SkSL::Expression const&, SkSL::Type const&) | src/sksl/SkSLConstantFolder.cpp | match: exact
  (func $fn_1039 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=12
        local.tee 4
        local.get 4
        i32.load
        i32.load offset=92
        call_indirect (type 1)
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 2
        i32.load
        i32.load offset=108
        call_indirect (type 1)
        if  ;; label = @3
          local.get 3
          local.get 0
          i32.store offset=40
          local.get 3
          local.get 1
          i32.load offset=4
          local.tee 0
          i32.store offset=44
          local.get 1
          i32.load
          i32.load offset=24
          local.set 4
          local.get 3
          local.get 0
          i32.store offset=16
          local.get 1
          local.get 3
          i32.const 16
          i32.add
          local.get 4
          call_indirect (type 3)
          local.set 0
          local.get 3
          local.get 3
          i32.load offset=40
          i32.store offset=12
          local.get 3
          i32.const 12
          i32.add
          local.get 2
          local.get 0
          call $fn_1768
          br 2 (;@1;)
        end
        local.get 2
        local.get 2
        i32.load
        i32.load offset=104
        call_indirect (type 1)
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 0
        i32.store offset=36
        local.get 3
        local.get 1
        i32.load offset=4
        local.tee 0
        i32.store offset=44
        local.get 1
        i32.load
        i32.load offset=24
        local.set 4
        local.get 3
        local.get 0
        i32.store offset=24
        local.get 1
        local.get 3
        i32.const 24
        i32.add
        local.get 4
        call_indirect (type 3)
        local.set 0
        local.get 3
        local.get 3
        i32.load offset=36
        i32.store offset=20
        local.get 3
        i32.const 20
        i32.add
        local.get 2
        local.get 0
        call $fn_1225
        br 1 (;@1;)
      end
      i32.const 0
      local.get 2
      local.get 1
      i32.load offset=12
      local.get 2
      i32.load
      i32.load offset=28
      call_indirect (type 3)
      i32.eqz
      br_if 0 (;@1;)
      drop
      local.get 3
      local.get 0
      i32.store offset=32
      local.get 1
      i32.load
      i32.load offset=24
      local.set 2
      local.get 3
      local.get 0
      i32.store offset=28
      local.get 1
      local.get 3
      i32.const 28
      i32.add
      local.get 2
      call_indirect (type 3)
    end
    local.get 3
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 1040
  ;; Public source: SkSL::Variable::initialValue() const | src/sksl/ir/SkSLVariable.cpp | match: exact
  (func $fn_1040 (type 1) (param i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=24
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      i32.const 3
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.load offset=12
        local.tee 0
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=24
      local.set 1
    end
    local.get 1)
  ;; Function 1041
  (func $fn_1041 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load
    local.set 2
    global.get 0
    i32.const 48
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    local.get 1
    i32.store offset=44
    local.get 0
    i32.const 1
    i32.store offset=36
    local.get 0
    i32.const 1
    i32.store offset=28
    local.get 0
    i32.const 0
    i32.store16 offset=42
    local.get 0
    local.get 0
    i32.const 44
    i32.add
    i32.store offset=32
    local.get 0
    local.get 0
    i32.const 42
    i32.add
    i32.store offset=24
    local.get 2
    i32.load
    i32.load offset=84
    local.set 1
    local.get 0
    local.get 0
    i64.load offset=32 align=4
    i64.store offset=16
    local.get 0
    local.get 0
    i64.load offset=24 align=4
    i64.store offset=8
    local.get 2
    local.get 0
    i32.const 16
    i32.add
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    call_indirect (type 4)
    local.get 0
    i32.load16_u offset=42
    local.get 0
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 1042
  ;; Public source: SkMatrix::mapPointsToHomogeneous(SkSpan<SkPoint3, 4294967295ul>, SkSpan<SkPoint const, 4294967295ul>) const | src/core/SkMatrix.cpp | match: exact
  (func $fn_1042 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 f32 f32 f32 f32 f32 f32 f32 f32 i64 i64)
    local.get 2
    i64.load align=4
    local.tee 22
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    local.tee 6
    local.get 1
    i64.load align=4
    local.tee 23
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    local.tee 7
    i32.lt_u
    local.set 1
    local.get 0
    i32.load offset=36
    local.tee 2
    i32.const 128
    i32.and
    if  ;; label = @1
      local.get 0
      local.get 0
      call $fn_252
      local.tee 2
      i32.store offset=36
    end
    local.get 6
    local.get 7
    local.get 1
    select
    local.set 8
    local.get 22
    i32.wrap_i64
    local.set 5
    local.get 23
    i32.wrap_i64
    local.set 1
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 15
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 8
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          i32.const 0
          local.set 0
          loop  ;; label = @4
            local.get 0
            local.get 6
            i32.eq
            br_if 3 (;@1;)
            local.get 0
            local.get 7
            i32.eq
            br_if 3 (;@1;)
            local.get 5
            local.get 0
            i32.const 3
            i32.shl
            i32.add
            i64.load align=4
            local.set 22
            local.get 1
            local.get 0
            i32.const 12
            i32.mul
            i32.add
            local.tee 2
            i32.const 1065353216
            i32.store offset=8
            local.get 2
            local.get 22
            i64.store align=4
            local.get 0
            i32.const 1
            i32.add
            local.tee 0
            local.get 8
            i32.ne
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 2
        i32.const 192
        i32.and
        i32.const 128
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.const 15
          i32.const 15
          i32.const 15
          i32.const 192
          local.get 0
          f32.load offset=32
          f32.const 0x1p+0 (;=1;)
          f32.ne
          select
          local.get 0
          f32.load offset=28
          f32.const 0x0p+0 (;=0;)
          f32.ne
          select
          local.get 0
          f32.load offset=24
          f32.const 0x0p+0 (;=0;)
          f32.ne
          select
          local.tee 2
          i32.store offset=36
        end
        block  ;; label = @3
          local.get 2
          i32.const 8
          i32.and
          if  ;; label = @4
            local.get 8
            i32.const 0
            i32.le_s
            br_if 2 (;@2;)
            i32.const 0
            local.set 2
            local.get 8
            i32.const 1
            i32.sub
            local.tee 3
            local.get 7
            local.get 3
            local.get 7
            i32.lt_u
            select
            local.tee 3
            local.get 6
            local.get 3
            local.get 6
            i32.lt_u
            select
            local.tee 3
            i32.const 1
            i32.add
            local.tee 4
            i32.const 4
            i32.le_u
            br_if 1 (;@3;)
            local.get 0
            local.get 1
            local.get 3
            i32.const 12
            i32.mul
            i32.add
            i32.const 12
            i32.add
            local.tee 9
            i32.lt_u
            local.get 0
            i32.const 36
            i32.add
            local.get 1
            i32.gt_u
            i32.and
            br_if 1 (;@3;)
            local.get 5
            local.get 9
            i32.lt_u
            local.get 5
            local.get 3
            i32.const 3
            i32.shl
            i32.add
            i32.const 8
            i32.add
            local.get 1
            i32.gt_u
            i32.and
            br_if 1 (;@3;)
            local.get 4
            local.get 4
            i32.const 3
            i32.and
            local.tee 2
            i32.const 4
            local.get 2
            select
            i32.sub
            local.set 2
            i32.const 0
            local.set 3
            loop  ;; label = @5
              local.get 1
              local.get 3
              i32.const 12
              i32.mul
              i32.add
              local.tee 4
              local.get 0
              v128.load offset=8 align=4
              local.get 10
              i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
              local.get 5
              local.get 3
              i32.const 3
              i32.shl
              i32.add
              local.tee 9
              v128.load align=4
              local.tee 11
              local.get 9
              v128.load offset=16 align=4
              local.tee 12
              i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
              local.tee 10
              local.get 0
              v128.load align=4
              local.get 10
              i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
              f32x4.mul
              local.get 11
              local.get 12
              i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
              local.tee 11
              local.get 0
              v128.load offset=4 align=4
              local.get 10
              i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
              f32x4.mul
              f32x4.add
              f32x4.add
              local.tee 12
              local.get 0
              v128.load offset=20 align=4
              local.get 10
              i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
              local.get 10
              local.get 0
              v128.load offset=12 align=4
              local.get 10
              i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
              f32x4.mul
              local.get 11
              local.get 0
              v128.load offset=16 align=4
              local.get 10
              i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
              f32x4.mul
              f32x4.add
              f32x4.add
              local.tee 13
              i8x16.shuffle 20 21 22 23 0 1 2 3 8 9 10 11 24 25 26 27
              local.get 0
              v128.load32_splat offset=32
              local.get 0
              v128.load offset=24 align=4
              local.get 10
              i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
              local.get 10
              f32x4.mul
              local.get 0
              v128.load32_splat offset=28
              local.get 11
              f32x4.mul
              f32x4.add
              f32x4.add
              local.tee 10
              i8x16.shuffle 0 1 2 3 20 21 22 23 8 9 10 11 12 13 14 15
              v128.store offset=16 align=4
              local.get 4
              local.get 12
              local.get 13
              i8x16.shuffle 0 1 2 3 12 13 14 15 28 29 30 31 0 1 2 3
              local.get 10
              i8x16.shuffle 24 25 26 27 4 5 6 7 8 9 10 11 28 29 30 31
              v128.store offset=32 align=4
              local.get 4
              local.get 12
              local.get 13
              i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 4 5 6 7
              local.get 10
              i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 12 13 14 15
              v128.store align=4
              local.get 3
              i32.const 4
              i32.add
              local.tee 3
              local.get 2
              i32.ne
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          local.get 8
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          i32.const 0
          local.set 2
          block  ;; label = @4
            local.get 8
            i32.const 1
            i32.sub
            local.tee 3
            local.get 7
            local.get 3
            local.get 7
            i32.lt_u
            select
            local.tee 3
            local.get 6
            local.get 3
            local.get 6
            i32.lt_u
            select
            local.tee 3
            i32.const 1
            i32.add
            local.tee 4
            i32.const 8
            i32.le_u
            br_if 0 (;@4;)
            local.get 0
            local.get 1
            local.get 3
            i32.const 12
            i32.mul
            i32.add
            i32.const 12
            i32.add
            local.tee 9
            i32.lt_u
            local.get 0
            i32.const 24
            i32.add
            local.get 1
            i32.gt_u
            i32.and
            br_if 0 (;@4;)
            local.get 5
            local.get 9
            i32.lt_u
            local.get 5
            local.get 3
            i32.const 3
            i32.shl
            i32.add
            i32.const 8
            i32.add
            local.get 1
            i32.gt_u
            i32.and
            br_if 0 (;@4;)
            local.get 4
            local.get 4
            i32.const 3
            i32.and
            local.tee 2
            i32.const 4
            local.get 2
            select
            i32.sub
            local.set 2
            i32.const 0
            local.set 3
            loop  ;; label = @5
              local.get 1
              local.get 3
              i32.const 12
              i32.mul
              i32.add
              local.tee 4
              v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
              local.get 0
              v128.load offset=8 align=4
              v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
              i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
              local.get 5
              local.get 3
              i32.const 3
              i32.shl
              i32.add
              local.tee 9
              v128.load align=4
              local.tee 10
              local.get 9
              v128.load offset=16 align=4
              local.tee 11
              i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
              local.tee 12
              local.get 0
              v128.load align=4
              v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
              i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
              f32x4.mul
              local.get 10
              local.get 11
              i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
              local.tee 11
              local.get 0
              v128.load offset=4 align=4
              v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
              i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
              f32x4.mul
              f32x4.add
              f32x4.add
              local.tee 10
              i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 0 1 2 3
              local.get 0
              v128.load offset=20 align=4
              v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
              i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
              local.get 0
              v128.load offset=12 align=4
              v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
              i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
              local.get 12
              f32x4.mul
              local.get 0
              v128.load offset=16 align=4
              v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
              i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
              local.get 11
              f32x4.mul
              f32x4.add
              f32x4.add
              local.tee 11
              i8x16.shuffle 20 21 22 23 4 5 6 7 8 9 10 11 24 25 26 27
              v128.store offset=16 align=4
              local.get 4
              v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
              local.get 10
              i8x16.shuffle 8 9 10 11 28 29 30 31 0 1 2 3 12 13 14 15
              local.get 11
              i8x16.shuffle 0 1 2 3 4 5 6 7 28 29 30 31 12 13 14 15
              v128.store offset=32 align=4
              local.get 4
              v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
              local.get 10
              i8x16.shuffle 16 17 18 19 0 1 2 3 0 1 2 3 20 21 22 23
              local.get 11
              i8x16.shuffle 0 1 2 3 16 17 18 19 8 9 10 11 12 13 14 15
              v128.store align=4
              local.get 3
              i32.const 4
              i32.add
              local.tee 3
              local.get 2
              i32.ne
              br_if 0 (;@5;)
            end
          end
          loop  ;; label = @4
            local.get 2
            local.get 6
            i32.eq
            br_if 3 (;@1;)
            local.get 2
            local.get 7
            i32.eq
            br_if 3 (;@1;)
            local.get 5
            local.get 2
            i32.const 3
            i32.shl
            i32.add
            local.tee 3
            f32.load
            local.set 14
            local.get 3
            f32.load offset=4
            local.set 15
            local.get 0
            f32.load offset=8
            local.set 16
            local.get 0
            f32.load
            local.set 17
            local.get 0
            f32.load offset=4
            local.set 18
            local.get 0
            f32.load offset=20
            local.set 19
            local.get 0
            f32.load offset=12
            local.set 20
            local.get 0
            f32.load offset=16
            local.set 21
            local.get 1
            local.get 2
            i32.const 12
            i32.mul
            i32.add
            local.tee 3
            i32.const 1065353216
            i32.store offset=8
            local.get 3
            local.get 19
            local.get 20
            local.get 14
            f32.mul
            local.get 21
            local.get 15
            f32.mul
            f32.add
            f32.add
            f32.store offset=4
            local.get 3
            local.get 16
            local.get 14
            local.get 17
            f32.mul
            local.get 15
            local.get 18
            f32.mul
            f32.add
            f32.add
            f32.store
            local.get 8
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            i32.ne
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 2
          local.get 6
          i32.eq
          br_if 2 (;@1;)
          local.get 2
          local.get 7
          i32.eq
          br_if 2 (;@1;)
          local.get 0
          f32.load offset=8
          local.set 16
          local.get 0
          f32.load
          local.set 17
          local.get 0
          f32.load offset=4
          local.set 18
          local.get 0
          f32.load offset=20
          local.set 19
          local.get 0
          f32.load offset=12
          local.set 20
          local.get 0
          f32.load offset=16
          local.set 21
          local.get 1
          local.get 2
          i32.const 12
          i32.mul
          i32.add
          local.tee 3
          local.get 0
          f32.load offset=32
          local.get 0
          f32.load offset=24
          local.get 5
          local.get 2
          i32.const 3
          i32.shl
          i32.add
          local.tee 4
          f32.load
          local.tee 14
          f32.mul
          local.get 0
          f32.load offset=28
          local.get 4
          f32.load offset=4
          local.tee 15
          f32.mul
          f32.add
          f32.add
          f32.store offset=8
          local.get 3
          local.get 19
          local.get 14
          local.get 20
          f32.mul
          local.get 15
          local.get 21
          f32.mul
          f32.add
          f32.add
          f32.store offset=4
          local.get 3
          local.get 16
          local.get 14
          local.get 17
          f32.mul
          local.get 15
          local.get 18
          f32.mul
          f32.add
          f32.add
          f32.store
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
      end
      return
    end
    unreachable)
  ;; Function 1043
  ;; Initial table slot: 1867
  (func $fn_1043 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    i32.load offset=100
    local.set 8
    local.get 5
    i32.const 0
    i32.store offset=12
    block  ;; label = @1
      local.get 0
      i32.load16_u offset=358
      local.tee 12
      i32.eqz
      br_if 0 (;@1;)
      i32.const -1
      local.set 6
      i32.const -1
      local.set 7
      i32.const -1
      local.set 9
      i32.const -1
      local.set 10
      local.get 0
      i32.load offset=372
      local.tee 11
      local.set 3
      loop  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.load16_u offset=6
          local.get 1
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          i32.load16_u offset=8
          i32.eqz
          br_if 0 (;@3;)
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 3
                i32.load16_u
                br_table 0 (;@6;) 1 (;@5;) 0 (;@6;) 2 (;@4;) 3 (;@3;)
              end
              local.get 4
              local.set 6
              br 2 (;@3;)
            end
            local.get 3
            i32.load16_u offset=4
            i32.eqz
            if  ;; label = @5
              local.get 4
              local.set 9
              br 2 (;@3;)
            end
            local.get 10
            local.get 4
            local.get 3
            i32.load16_u offset=2
            select
            local.set 10
            br 1 (;@3;)
          end
          local.get 7
          i32.const -1
          i32.ne
          if  ;; label = @4
            local.get 3
            i32.load16_u offset=4
            i32.const 1023
            i32.and
            i32.const 9
            i32.ne
            br_if 1 (;@3;)
          end
          local.get 3
          i32.load16_u offset=2
          local.tee 13
          i32.const 10
          i32.gt_u
          br_if 0 (;@3;)
          i32.const 1
          local.get 13
          i32.shl
          i32.const 1027
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.load16_u offset=4
          i32.const 1023
          i32.and
          i32.const 9
          i32.eq
          local.set 14
          local.get 4
          local.set 7
        end
        local.get 3
        i32.const 20
        i32.add
        local.set 3
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 12
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 10
      local.get 9
      local.get 9
      i32.const 0
      i32.lt_s
      select
      local.set 3
      block  ;; label = @2
        block  ;; label = @3
          block (result i32)  ;; label = @4
            local.get 7
            i32.const 0
            i32.ge_s
            if  ;; label = @5
              block  ;; label = @6
                local.get 3
                i32.const 0
                i32.lt_s
                br_if 0 (;@6;)
                local.get 14
                br_if 0 (;@6;)
                i32.const 1785
                br 2 (;@4;)
              end
              i32.const 0
              local.set 3
              local.get 11
              local.get 7
              i32.const 20
              i32.mul
              i32.add
              local.tee 4
              i32.load16_u offset=2
              local.tee 1
              i32.const 10
              i32.gt_u
              br_if 4 (;@1;)
              i32.const 1
              local.get 1
              i32.shl
              i32.const 1027
              i32.and
              i32.eqz
              br_if 4 (;@1;)
              i32.const 1786
              local.set 1
              br 2 (;@3;)
            end
            i32.const 1785
            local.get 3
            i32.const 0
            i32.ge_s
            br_if 0 (;@4;)
            drop
            i32.const 0
            local.set 3
            local.get 6
            i32.const 0
            i32.lt_s
            br_if 3 (;@1;)
            local.get 6
            local.set 3
            i32.const 1786
          end
          local.set 1
          local.get 11
          i32.eqz
          br_if 1 (;@2;)
          local.get 11
          local.get 3
          i32.const 20
          i32.mul
          i32.add
          local.set 4
        end
        block  ;; label = @3
          local.get 4
          i32.load offset=16
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=384
          local.set 6
          i32.const 0
          local.set 3
          local.get 4
          local.get 8
          i32.const 1
          i32.const 0
          local.get 4
          i32.load16_u offset=8
          i32.const 0
          local.get 5
          i32.const 12
          i32.add
          call $fn_276
          local.tee 0
          i32.store offset=16
          block  ;; label = @4
            local.get 5
            i32.load offset=12
            br_if 0 (;@4;)
            local.get 5
            local.get 6
            local.get 4
            i32.load offset=12
            call $fn_312
            local.tee 7
            i32.store offset=12
            local.get 4
            i32.load offset=16
            local.set 0
            local.get 7
            br_if 0 (;@4;)
            local.get 5
            local.get 6
            local.get 0
            local.get 4
            i32.load16_u offset=8
            call $fn_760
            local.tee 0
            i32.store offset=12
            local.get 0
            i32.eqz
            br_if 1 (;@3;)
            local.get 4
            i32.load offset=16
            local.set 0
          end
          local.get 0
          if  ;; label = @4
            local.get 8
            local.get 0
            local.get 8
            i32.load offset=8
            call_indirect (type 2)
          end
          local.get 4
          i32.const 0
          i32.store16 offset=8
          local.get 4
          i32.const 0
          i32.store offset=16
          br 2 (;@1;)
        end
        local.get 4
        local.get 8
        local.get 1
        call_indirect (type 3)
        local.set 3
        br 1 (;@1;)
      end
      i32.const 0
      local.set 3
    end
    local.get 2
    local.get 3
    i32.store
    local.get 5
    i32.load offset=12
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1044
  (func $fn_1044 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    i32.const 28
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        block (result i32)  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block (result i32)  ;; label = @7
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
                                                local.get 0
                                                i32.load offset=380
                                                local.tee 3
                                                i32.const 1766015823
                                                i32.le_s
                                                if  ;; label = @23
                                                  local.get 3
                                                  i32.const 1665745743
                                                  i32.le_s
                                                  if  ;; label = @24
                                                    local.get 3
                                                    i32.const 1347179588
                                                    i32.le_s
                                                    if  ;; label = @25
                                                      local.get 3
                                                      i32.const 1229209940
                                                      i32.eq
                                                      br_if 3 (;@22;)
                                                      local.get 3
                                                      i32.const 1229278788
                                                      i32.eq
                                                      br_if 4 (;@21;)
                                                      local.get 3
                                                      i32.const 1229472850
                                                      i32.ne
                                                      br_if 19 (;@6;)
                                                      i32.const 1751
                                                      local.set 7
                                                      i32.const 923056
                                                      local.set 4
                                                      local.get 0
                                                      i32.load offset=208
                                                      local.set 6
                                                      i32.const 0
                                                      local.set 5
                                                      br 21 (;@4;)
                                                    end
                                                    local.get 3
                                                    i32.const 1649100611
                                                    i32.le_s
                                                    if  ;; label = @25
                                                      i32.const 1
                                                      local.get 3
                                                      i32.const 1347179589
                                                      i32.eq
                                                      br_if 18 (;@7;)
                                                      drop
                                                      local.get 3
                                                      i32.const 1633899596
                                                      i32.ne
                                                      br_if 19 (;@6;)
                                                      i32.const 4
                                                      br 18 (;@7;)
                                                    end
                                                    local.get 3
                                                    i32.const 1649100612
                                                    i32.eq
                                                    br_if 4 (;@20;)
                                                    local.get 3
                                                    i32.const 1665684045
                                                    i32.ne
                                                    br_if 18 (;@6;)
                                                    i32.const 6
                                                    br 17 (;@7;)
                                                  end
                                                  local.get 3
                                                  i32.const 1717785675
                                                  i32.le_s
                                                  if  ;; label = @24
                                                    local.get 3
                                                    i32.const 1665745744
                                                    i32.eq
                                                    br_if 5 (;@19;)
                                                    local.get 3
                                                    i32.const 1665944649
                                                    i32.eq
                                                    br_if 6 (;@18;)
                                                    local.get 3
                                                    i32.const 1700284774
                                                    i32.ne
                                                    br_if 18 (;@6;)
                                                    i32.const 9
                                                    br 17 (;@7;)
                                                  end
                                                  local.get 3
                                                  i32.const 1732332864
                                                  i32.le_s
                                                  if  ;; label = @24
                                                    local.get 3
                                                    i32.const 1717785676
                                                    i32.eq
                                                    br_if 7 (;@17;)
                                                    local.get 3
                                                    i32.const 1717846356
                                                    i32.ne
                                                    br_if 18 (;@6;)
                                                    i32.const 11
                                                    br 17 (;@7;)
                                                  end
                                                  local.get 3
                                                  i32.const 1732332865
                                                  i32.eq
                                                  br_if 7 (;@16;)
                                                  local.get 3
                                                  i32.const 1749635924
                                                  i32.ne
                                                  br_if 17 (;@6;)
                                                  i32.const 13
                                                  br 16 (;@7;)
                                                end
                                                local.get 3
                                                i32.const 1933787467
                                                i32.le_s
                                                if  ;; label = @23
                                                  local.get 3
                                                  i32.const 1866876530
                                                  i32.le_s
                                                  if  ;; label = @24
                                                    local.get 3
                                                    i32.const 1766015824
                                                    i32.eq
                                                    br_if 9 (;@15;)
                                                    local.get 3
                                                    i32.const 1767135348
                                                    i32.eq
                                                    br_if 10 (;@14;)
                                                    local.get 3
                                                    i32.const 1833190230
                                                    i32.ne
                                                    br_if 18 (;@6;)
                                                    i32.const 16
                                                    br 17 (;@7;)
                                                  end
                                                  local.get 3
                                                  i32.const 1883789682
                                                  i32.le_s
                                                  if  ;; label = @24
                                                    local.get 3
                                                    i32.const 1866876531
                                                    i32.eq
                                                    br_if 11 (;@13;)
                                                    local.get 3
                                                    i32.const 1883455820
                                                    i32.ne
                                                    br_if 18 (;@6;)
                                                    i32.const 18
                                                    br 17 (;@7;)
                                                  end
                                                  local.get 3
                                                  i32.const 1883789683
                                                  i32.eq
                                                  br_if 11 (;@12;)
                                                  local.get 3
                                                  i32.const 1933723988
                                                  i32.ne
                                                  br_if 17 (;@6;)
                                                  i32.const 20
                                                  br 16 (;@7;)
                                                end
                                                local.get 3
                                                i32.const 1950701683
                                                i32.le_s
                                                if  ;; label = @23
                                                  local.get 3
                                                  i32.const 1933787468
                                                  i32.eq
                                                  br_if 12 (;@11;)
                                                  local.get 3
                                                  i32.const 1934642260
                                                  i32.eq
                                                  br_if 13 (;@10;)
                                                  local.get 3
                                                  i32.const 1934772034
                                                  i32.ne
                                                  br_if 17 (;@6;)
                                                  i32.const 23
                                                  br 16 (;@7;)
                                                end
                                                local.get 3
                                                i32.const 1951551058
                                                i32.le_s
                                                if  ;; label = @23
                                                  local.get 3
                                                  i32.const 1950701684
                                                  i32.eq
                                                  br_if 14 (;@9;)
                                                  local.get 3
                                                  i32.const 1950960965
                                                  i32.ne
                                                  br_if 17 (;@6;)
                                                  i32.const 25
                                                  br 16 (;@7;)
                                                end
                                                local.get 3
                                                i32.const 1951551059
                                                i32.eq
                                                br_if 14 (;@8;)
                                                local.get 3
                                                i32.const 2052348020
                                                i32.ne
                                                br_if 16 (;@6;)
                                                i32.const 27
                                                br 15 (;@7;)
                                              end
                                              i32.const 2
                                              br 14 (;@7;)
                                            end
                                            i32.const 3
                                            br 13 (;@7;)
                                          end
                                          i32.const 5
                                          br 12 (;@7;)
                                        end
                                        i32.const 7
                                        br 11 (;@7;)
                                      end
                                      i32.const 8
                                      br 10 (;@7;)
                                    end
                                    i32.const 10
                                    br 9 (;@7;)
                                  end
                                  i32.const 12
                                  br 8 (;@7;)
                                end
                                i32.const 14
                                br 7 (;@7;)
                              end
                              i32.const 15
                              br 6 (;@7;)
                            end
                            i32.const 17
                            br 5 (;@7;)
                          end
                          i32.const 19
                          br 4 (;@7;)
                        end
                        i32.const 21
                        br 3 (;@7;)
                      end
                      i32.const 22
                      br 2 (;@7;)
                    end
                    i32.const 24
                    br 1 (;@7;)
                  end
                  i32.const 26
                end
                local.tee 5
                i32.const 3
                i32.shl
                i32.const 923056
                i32.add
                local.tee 4
                i32.load
                local.tee 7
                br_if 1 (;@5;)
              end
              local.get 0
              local.get 1
              local.get 2
              i32.const 0
              call $fn_1778
              br 2 (;@3;)
            end
            local.get 0
            i32.load offset=208
            local.tee 6
            i32.const 1
            i32.and
            i32.eqz
            br_if 2 (;@2;)
          end
          block  ;; label = @4
            block (result i32)  ;; label = @5
              i32.const 63549
              local.get 6
              local.get 4
              i32.load offset=4
              local.tee 4
              i32.const 20
              i32.shr_u
              i32.and
              i32.const 15
              i32.and
              br_if 0 (;@5;)
              drop
              i32.const 63549
              local.get 6
              local.get 4
              i32.const 24
              i32.shr_u
              i32.const 15
              i32.and
              local.tee 8
              i32.and
              local.get 8
              i32.ne
              br_if 0 (;@5;)
              drop
              block  ;; label = @6
                local.get 4
                i32.const 268435456
                i32.and
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=348
                local.get 5
                i32.const 31
                i32.xor
                i32.shl
                i32.const -2147483648
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                i32.const 58953
                br 1 (;@5;)
              end
              i32.const 29239
              local.get 4
              i32.const 12
              i32.shr_u
              i32.const 255
              i32.and
              local.get 2
              i32.gt_u
              br_if 0 (;@5;)
              drop
              block  ;; label = @6
                block  ;; label = @7
                  local.get 4
                  i32.const 4095
                  i32.and
                  local.tee 4
                  i32.const 2049
                  i32.sub
                  br_table 3 (;@4;) 0 (;@7;) 1 (;@6;)
                end
                local.get 2
                local.get 0
                i32.load offset=784
                i32.le_u
                br_if 2 (;@4;)
                i32.const 30424
                br 1 (;@5;)
              end
              local.get 2
              local.get 4
              i32.le_u
              br_if 1 (;@4;)
              i32.const 57288
            end
            local.set 1
            local.get 3
            i32.const 536870912
            i32.and
            i32.eqz
            br_if 3 (;@1;)
            local.get 0
            local.get 2
            i32.const 0
            call $fn_343
            drop
            local.get 0
            local.get 1
            call $fn_356
            return
          end
          local.get 0
          local.get 1
          local.get 2
          local.get 7
          call_indirect (type 5)
        end
        local.set 1
        block  ;; label = @3
          local.get 5
          i32.const 28
          i32.eq
          br_if 0 (;@3;)
          local.get 1
          i32.const 2
          i32.lt_u
          br_if 0 (;@3;)
          local.get 0
          local.get 0
          i32.load offset=348
          i32.const -2147483648
          local.get 5
          i32.const 31
          i32.xor
          i32.shr_u
          i32.or
          i32.store offset=348
        end
        return
      end
      local.get 0
      i32.const 74748
      call $fn_758
      unreachable
    end
    local.get 0
    local.get 1
    call $fn_758
    unreachable)
  ;; Function 1045
  ;; Public source: SkPathBuilder::addRect(SkRect const&, SkPathDirection, unsigned int) | src/core/SkPathBuilder.cpp | match: exact
  ;; Direct callers in the API: pencil_path_builder_add_rect
  (func $fn_1045 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=304
              br_table 2 (;@3;) 0 (;@5;) 1 (;@4;)
            end
            local.get 0
            i32.load offset=300
            i32.load8_u
            local.get 0
            local.get 4
            i32.const 12
            i32.add
            local.get 1
            local.get 2
            local.get 3
            call $fn_2157
            i32.const 1
            call $fn_977
            drop
            i32.eqz
            br_if 2 (;@2;)
            br 3 (;@1;)
          end
          local.get 0
          local.get 4
          i32.const 12
          i32.add
          local.get 1
          local.get 2
          local.get 3
          call $fn_2157
          i32.const 1
          call $fn_977
          drop
          br 2 (;@1;)
        end
        local.get 0
        local.get 4
        i32.const 12
        i32.add
        local.get 1
        local.get 2
        local.get 3
        call $fn_2157
        i32.const 1
        call $fn_977
        drop
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            br_table 2 (;@2;) 1 (;@3;) 0 (;@4;)
          end
          unreachable
        end
        i32.const 1
        local.set 2
      end
      local.get 0
      local.get 2
      i32.store offset=392
    end
    local.get 4
    i32.const 96
    i32.add
    global.set 0
    local.get 0)
  ;; Function 1046
  ;; Direct callers in the API: pencil_path_builder_add_arc, pencil_path_builder_arc_to_oval
  (func $fn_1046 (type 50) (param i32 i32 f32 f32 i32)
    (local i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 i64 i64)
    global.get 0
    i32.const 272
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        f32.load offset=8
        local.tee 16
        local.get 1
        f32.load
        local.tee 20
        f32.sub
        local.tee 11
        f32.const 0x0p+0 (;=0;)
        f32.lt
        br_if 0 (;@2;)
        local.get 1
        f32.load offset=12
        local.tee 17
        local.get 1
        f32.load offset=4
        local.tee 10
        f32.sub
        local.tee 12
        f32.const 0x0p+0 (;=0;)
        f32.lt
        br_if 0 (;@2;)
        local.get 4
        local.get 0
        i32.load offset=304
        local.tee 6
        i32.eqz
        i32.or
        local.set 7
        local.get 2
        f32.const 0x1.68p+8 (;=360;)
        call $fn_614
        local.set 2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 3
              f32.const 0x0p+0 (;=0;)
              f32.ne
              br_if 0 (;@5;)
              local.get 2
              f32.const 0x0p+0 (;=0;)
              f32.ne
              local.get 2
              f32.const 0x1.68p+8 (;=360;)
              f32.ne
              i32.and
              br_if 0 (;@5;)
              local.get 17
              f64.promote_f32
              local.get 10
              f64.promote_f32
              f64.add
              f64.const 0x1p-1 (;=0.5;)
              f64.mul
              f32.demote_f64
              local.set 10
              br 1 (;@4;)
            end
            local.get 11
            f32.const 0x0p+0 (;=0;)
            f32.ne
            br_if 1 (;@3;)
            local.get 12
            f32.const 0x0p+0 (;=0;)
            f32.ne
            br_if 1 (;@3;)
          end
          local.get 0
          i32.const 300
          i32.add
          local.set 1
          local.get 16
          i32.reinterpret_f32
          i64.extend_i32_u
          local.get 10
          i32.reinterpret_f32
          i64.extend_i32_u
          i64.const 32
          i64.shl
          i64.or
          local.set 21
          local.get 7
          if  ;; label = @4
            local.get 5
            local.get 21
            i64.store offset=48
            block  ;; label = @5
              local.get 6
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.load
              local.get 6
              i32.add
              i32.const 1
              i32.sub
              i32.load8_u
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=260
              local.tee 1
              i32.eqz
              br_if 4 (;@1;)
              local.get 0
              i32.load offset=256
              local.get 1
              i32.const 3
              i32.shl
              i32.add
              i32.const 8
              i32.sub
              local.get 21
              i64.store align=4
              br 3 (;@2;)
            end
            local.get 0
            local.get 0
            i32.load offset=260
            i32.store offset=400
            local.get 0
            i32.const 256
            i32.add
            local.get 5
            i32.const 48
            i32.add
            call $fn_281
            local.get 5
            i32.const 0
            i32.store8 offset=224
            local.get 1
            local.get 5
            i32.const 224
            i32.add
            call $fn_333
            local.get 0
            i32.load8_u offset=404
            i32.const 1
            i32.sub
            i32.const 255
            i32.and
            i32.const 1
            i32.le_u
            if  ;; label = @5
              local.get 0
              i32.const 0
              i32.store8 offset=404
            end
            local.get 0
            i32.const 4
            i32.store offset=392
            br 2 (;@2;)
          end
          local.get 5
          local.get 21
          i64.store offset=48
          local.get 0
          call $fn_398
          local.get 0
          i32.const 256
          i32.add
          local.get 5
          i32.const 48
          i32.add
          call $fn_281
          local.get 5
          i32.const 1
          i32.store8 offset=224
          local.get 1
          local.get 5
          i32.const 224
          i32.add
          call $fn_333
          local.get 0
          local.get 0
          i32.load offset=396
          i32.const 1
          i32.or
          i32.store offset=396
          br 1 (;@2;)
        end
        local.get 5
        f32.const 0x0p+0 (;=0;)
        local.get 2
        f32.const 0x1.1df46ap-6 (;=0.0174533;)
        f32.mul
        local.tee 8
        call $sin_f32_738
        local.tee 9
        local.get 9
        f32.abs
        f32.const 0x1p-16 (;=1.52588e-05;)
        f32.le
        select
        local.tee 13
        f32.store offset=212
        local.get 5
        f32.const 0x0p+0 (;=0;)
        local.get 8
        call $cos_f32_551
        local.tee 8
        local.get 8
        f32.abs
        f32.const 0x1p-16 (;=1.52588e-05;)
        f32.le
        select
        local.tee 14
        f32.store offset=208
        local.get 5
        f32.const 0x0p+0 (;=0;)
        local.get 2
        local.get 3
        f32.add
        f32.const 0x1.1df46ap-6 (;=0.0174533;)
        f32.mul
        local.tee 2
        call $sin_f32_738
        local.tee 18
        local.get 18
        f32.abs
        f32.const 0x1p-16 (;=1.52588e-05;)
        f32.le
        select
        local.tee 8
        f32.store offset=204
        local.get 5
        f32.const 0x0p+0 (;=0;)
        local.get 2
        call $cos_f32_551
        local.tee 19
        local.get 19
        f32.abs
        f32.const 0x1p-16 (;=1.52588e-05;)
        f32.le
        select
        local.tee 9
        f32.store offset=200
        block  ;; label = @3
          local.get 9
          local.get 14
          f32.ne
          br_if 0 (;@3;)
          local.get 8
          local.get 13
          f32.ne
          br_if 0 (;@3;)
          local.get 3
          f32.abs
          local.tee 15
          f32.const 0x1.68p+8 (;=360;)
          f32.lt
          i32.eqz
          br_if 0 (;@3;)
          local.get 15
          f32.const 0x1.67p+8 (;=359;)
          f32.gt
          i32.eqz
          br_if 0 (;@3;)
          f32.const 0x1p-9 (;=0.00195312;)
          local.get 3
          f32.copysign
          local.set 15
          loop  ;; label = @4
            block  ;; label = @5
              f32.const 0x0p+0 (;=0;)
              local.get 2
              local.get 15
              f32.sub
              local.tee 2
              call $sin_f32_738
              local.tee 8
              local.get 8
              f32.abs
              f32.const 0x1p-16 (;=1.52588e-05;)
              f32.le
              select
              local.set 8
              local.get 14
              f32.const 0x0p+0 (;=0;)
              local.get 2
              call $cos_f32_551
              local.tee 9
              local.get 9
              f32.abs
              f32.const 0x1p-16 (;=1.52588e-05;)
              f32.le
              select
              local.tee 9
              f32.ne
              br_if 0 (;@5;)
              local.get 8
              local.get 13
              f32.eq
              br_if 1 (;@4;)
            end
          end
          local.get 5
          local.get 9
          f32.store offset=200
          local.get 5
          local.get 8
          f32.store offset=204
        end
        block  ;; label = @3
          local.get 9
          local.get 14
          f32.ne
          br_if 0 (;@3;)
          local.get 8
          local.get 13
          f32.ne
          br_if 0 (;@3;)
          local.get 5
          local.get 18
          local.get 12
          f32.const 0x1p-1 (;=0.5;)
          f32.mul
          f32.mul
          local.get 17
          f64.promote_f32
          local.get 10
          f64.promote_f32
          f64.add
          f64.const 0x1p-1 (;=0.5;)
          f64.mul
          f32.demote_f64
          f32.add
          f32.store offset=196
          local.get 5
          local.get 19
          local.get 11
          f32.const 0x1p-1 (;=0.5;)
          f32.mul
          f32.mul
          local.get 16
          f64.promote_f32
          local.get 20
          f64.promote_f32
          f64.add
          f64.const 0x1p-1 (;=0.5;)
          f64.mul
          f32.demote_f64
          f32.add
          f32.store offset=192
          local.get 7
          local.get 0
          local.get 5
          i32.const 192
          i32.add
          call $fn_3488
          br 1 (;@2;)
        end
        local.get 5
        i64.const 69784829952
        i64.store offset=256
        local.get 5
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=240
        local.get 5
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=224
        local.get 5
        i32.const 224
        i32.add
        local.tee 4
        local.get 11
        f32.const 0x1p-1 (;=0.5;)
        f32.mul
        local.get 12
        f32.const 0x1p-1 (;=0.5;)
        f32.mul
        call $fn_462
        local.get 4
        local.get 1
        f32.load
        f64.promote_f32
        local.get 1
        f32.load offset=8
        f64.promote_f32
        f64.add
        f64.const 0x1p-1 (;=0.5;)
        f64.mul
        f32.demote_f64
        local.get 1
        f32.load offset=4
        f64.promote_f32
        local.get 1
        f32.load offset=12
        f64.promote_f32
        f64.add
        f64.const 0x1p-1 (;=0.5;)
        f64.mul
        f32.demote_f64
        call $fn_397
        block  ;; label = @3
          block  ;; label = @4
            local.get 5
            i32.const 208
            i32.add
            local.get 5
            i32.const 200
            i32.add
            local.get 3
            f32.const 0x0p+0 (;=0;)
            f32.gt
            i32.eqz
            local.get 4
            local.get 5
            i32.const 48
            i32.add
            call $fn_6257
            local.tee 6
            i32.eqz
            if  ;; label = @5
              local.get 5
              i64.load offset=200
              local.set 21
              local.get 5
              i32.load offset=260
              local.tee 1
              i32.const 192
              i32.and
              i32.const 128
              i32.eq
              if  ;; label = @6
                local.get 5
                i32.const 15
                i32.const 15
                i32.const 15
                i32.const 192
                local.get 4
                f32.load offset=32
                f32.const 0x1p+0 (;=1;)
                f32.ne
                select
                local.get 4
                f32.load offset=28
                f32.const 0x0p+0 (;=0;)
                f32.ne
                select
                local.get 4
                f32.load offset=24
                f32.const 0x0p+0 (;=0;)
                f32.ne
                select
                local.tee 1
                i32.store offset=260
              end
              local.get 1
              i32.const 8
              i32.and
              i32.eqz
              br_if 1 (;@4;)
              local.get 5
              local.get 21
              i64.store offset=8
              local.get 5
              local.get 21
              i64.store offset=264
              local.get 5
              i32.const 216
              i32.add
              local.get 5
              i32.const 224
              i32.add
              local.get 5
              i32.const 8
              i32.add
              call $fn_377
              br 2 (;@3;)
            end
            i32.const 0
            local.set 1
            local.get 0
            local.get 6
            i32.const 1
            i32.shl
            i32.const 1
            i32.or
            local.tee 4
            local.get 4
            i32.const 0
            call $fn_1548
            local.get 7
            local.get 0
            local.get 5
            i32.const 48
            i32.add
            call $fn_3488
            local.get 6
            i32.const 0
            i32.le_s
            br_if 2 (;@2;)
            loop  ;; label = @5
              local.get 5
              local.get 5
              i32.const 48
              i32.add
              local.get 1
              i32.const 28
              i32.mul
              i32.add
              local.tee 4
              i64.load offset=8 align=4
              local.tee 21
              i64.store offset=40
              local.get 5
              local.get 4
              i64.load offset=16 align=4
              local.tee 22
              i64.store offset=32
              local.get 4
              f32.load offset=24
              local.set 2
              local.get 5
              local.get 21
              i64.store offset=24
              local.get 5
              local.get 22
              i64.store offset=16
              local.get 0
              local.get 5
              i32.const 24
              i32.add
              local.get 5
              i32.const 16
              i32.add
              local.get 2
              call $fn_607
              local.get 1
              i32.const 1
              i32.add
              local.tee 1
              local.get 6
              i32.ne
              br_if 0 (;@5;)
            end
            br 2 (;@2;)
          end
          local.get 5
          local.get 5
          f32.load offset=232
          local.get 5
          f32.load offset=224
          local.get 21
          i32.wrap_i64
          f32.reinterpret_i32
          local.tee 2
          f32.mul
          local.get 5
          f32.load offset=228
          local.get 21
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          f32.reinterpret_i32
          local.tee 3
          f32.mul
          f32.add
          f32.add
          f32.store offset=216
          local.get 5
          local.get 5
          f32.load offset=244
          local.get 5
          f32.load offset=236
          local.get 2
          f32.mul
          local.get 5
          f32.load offset=240
          local.get 3
          f32.mul
          f32.add
          f32.add
          f32.store offset=220
        end
        local.get 5
        local.get 5
        i64.load offset=216
        i64.store offset=192
        local.get 7
        local.get 0
        local.get 5
        i32.const 192
        i32.add
        call $fn_3488
      end
      local.get 5
      i32.const 272
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 1047
  ;; Public source: cff_parse_num | third_party/externals/freetype/src/cff/cff.c | match: close
  (func $fn_1047 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 1
      i32.load8_u
      local.tee 2
      i32.const 255
      i32.ne
      if  ;; label = @2
        local.get 2
        i32.const 30
        i32.ne
        br_if 1 (;@1;)
        local.get 1
        local.get 0
        i32.load offset=8
        i32.const 0
        i32.const 0
        call $fn_2602
        i32.const 16
        i32.shr_s
        return
      end
      local.get 1
      i32.load8_u offset=3
      local.get 1
      i32.load8_u offset=2
      i32.const 8
      i32.shl
      local.get 1
      i32.load8_u offset=1
      i32.const 16
      i32.shl
      i32.or
      i32.or
      i32.const 8
      i32.shl
      i32.const 32768
      i32.add
      i32.const 16
      i32.shr_s
      return
    end
    local.get 1
    i32.const 1
    i32.add
    local.set 3
    local.get 0
    i32.load offset=8
    local.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.const 28
          i32.sub
          br_table 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        block  ;; label = @3
          local.get 1
          i32.const 3
          i32.add
          local.get 0
          i32.le_u
          br_if 0 (;@3;)
          local.get 0
          local.get 3
          i32.lt_u
          br_if 0 (;@3;)
          i32.const 0
          return
        end
        local.get 1
        i32.load16_u offset=1 align=1
        local.tee 0
        i32.const 8
        i32.shl
        local.get 0
        i32.const 8
        i32.shr_u
        i32.or
        i32.extend16_s
        return
      end
      block  ;; label = @2
        local.get 1
        i32.const 5
        i32.add
        local.get 0
        i32.le_u
        br_if 0 (;@2;)
        local.get 0
        local.get 3
        i32.lt_u
        br_if 0 (;@2;)
        i32.const 0
        return
      end
      local.get 1
      i32.load offset=1 align=1
      local.tee 0
      i32.const 24
      i32.shl
      local.get 0
      i32.const 65280
      i32.and
      i32.const 8
      i32.shl
      i32.or
      local.get 0
      i32.const 8
      i32.shr_u
      i32.const 65280
      i32.and
      local.get 0
      i32.const 24
      i32.shr_u
      i32.or
      i32.or
      return
    end
    local.get 2
    i32.const 246
    i32.le_u
    if  ;; label = @1
      local.get 2
      i32.const 139
      i32.sub
      return
    end
    local.get 0
    local.get 3
    i32.lt_u
    local.get 1
    i32.const 2
    i32.add
    local.get 0
    i32.le_u
    i32.or
    local.set 0
    local.get 2
    i32.const 250
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.eqz
      if  ;; label = @2
        i32.const 0
        return
      end
      local.get 3
      i32.load8_u
      local.get 2
      i32.const 8
      i32.shl
      i32.or
      i32.const 63124
      i32.sub
      return
    end
    local.get 0
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    i32.const 64148
    local.get 3
    i32.load8_u
    local.get 2
    i32.const 8
    i32.shl
    i32.or
    i32.sub)
  ;; Function 1048
  ;; Direct callers in the API: pencil_path_builder_reset
  (func $fn_1048 (type 0) (param i32)
    local.get 0
    i32.const 0
    i32.store8 offset=404
    local.get 0
    i32.const -1
    i32.store offset=400
    local.get 0
    i32.const 0
    i32.store16 offset=388
    local.get 0
    i32.const 0
    i32.store offset=380
    local.get 0
    i32.const 0
    i32.store offset=304
    local.get 0
    i32.const 0
    i32.store offset=260
    local.get 0
    i64.const 4
    i64.store offset=392 align=4)
  ;; Function 1049
  ;; Public source: SkPath::isRect(SkRect*, bool*, SkPathDirection*) const | src/core/SkPath.cpp | match: exact
  ;; Direct callers in the API: pencil_path_is_rect
  (func $fn_1049 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i64 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 4
    global.set 0
    local.get 0
    i32.load
    local.tee 0
    i64.load offset=52 align=4
    local.set 5
    local.get 4
    local.get 0
    i64.load offset=36 align=4
    local.tee 6
    i64.store offset=24 align=4
    local.get 4
    local.get 5
    i64.store offset=16 align=4
    local.get 0
    i32.load8_u offset=89
    local.set 0
    local.get 4
    local.get 6
    i64.store offset=8
    local.get 4
    local.get 5
    i64.store
    local.get 4
    i32.const 32
    i32.add
    local.get 4
    i32.const 8
    i32.add
    local.get 4
    local.get 0
    i32.const 0
    call $fn_2670
    block  ;; label = @1
      local.get 4
      i32.load8_u offset=60
      local.tee 0
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      if  ;; label = @2
        local.get 1
        local.get 4
        v128.load offset=32 align=4
        v128.store align=4
      end
      local.get 2
      if  ;; label = @2
        local.get 2
        local.get 4
        i32.load8_u offset=48
        i32.store8
      end
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.get 4
      i32.load8_u offset=49
      i32.store8
    end
    local.get 4
    i32.const -64
    i32.sub
    global.set 0
    local.get 0)
  ;; Function 1050
  ;; Public source: FT_Vector_Transform | third_party/externals/freetype/src/base/ftbase.c | match: exact
  (func $fn_1050 (type 2) (param i32 i32)
    (local i64 i64 i64 i64 i64)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i64.load32_s offset=4
      local.set 2
      local.get 1
      i64.load32_s
      local.set 4
      local.get 0
      local.get 0
      i64.load32_s offset=4
      local.tee 5
      local.get 1
      i64.load32_s offset=12
      i64.mul
      local.tee 3
      local.get 3
      i64.const 63
      i64.shr_s
      i64.add
      i64.const 32768
      i64.add
      i64.const 16
      i64.shr_u
      i32.wrap_i64
      local.get 0
      i64.load32_s
      local.tee 3
      local.get 1
      i64.load32_s offset=8
      i64.mul
      local.tee 6
      local.get 6
      i64.const 63
      i64.shr_s
      i64.add
      i64.const 32768
      i64.add
      i64.const 16
      i64.shr_u
      i32.wrap_i64
      i32.add
      i32.store offset=4
      local.get 0
      local.get 2
      local.get 5
      i64.mul
      local.tee 2
      local.get 2
      i64.const 63
      i64.shr_s
      i64.add
      i64.const 32768
      i64.add
      i64.const 16
      i64.shr_u
      i32.wrap_i64
      local.get 3
      local.get 4
      i64.mul
      local.tee 2
      local.get 2
      i64.const 63
      i64.shr_s
      i64.add
      i64.const 32768
      i64.add
      i64.const 16
      i64.shr_u
      i32.wrap_i64
      i32.add
      i32.store
    end)
  ;; Function 1051
  ;; Initial table slot: 1433
  (func $fn_1051 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 v128)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 12
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=252
            local.tee 7
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            i32.const 1
            local.get 3
            i32.const 16
            i32.shr_u
            local.get 3
            i32.xor
            i32.const -2048144789
            i32.mul
            local.tee 4
            i32.const 16
            i32.shr_u
            local.get 4
            i32.xor
            local.tee 4
            local.get 4
            i32.const 1
            i32.le_u
            select
            local.tee 8
            local.get 7
            i32.const 1
            i32.sub
            i32.and
            local.set 4
            local.get 1
            i32.load offset=256
            local.set 6
            loop  ;; label = @5
              local.get 6
              local.get 4
              i32.const 24
              i32.mul
              i32.add
              local.tee 5
              i32.load
              local.tee 9
              i32.eqz
              br_if 1 (;@4;)
              local.get 8
              local.get 9
              i32.eq
              if  ;; label = @6
                local.get 3
                local.get 5
                i64.load32_u offset=8
                local.tee 21
                i32.wrap_i64
                i32.const 1048575
                i32.and
                i32.eq
                br_if 3 (;@3;)
              end
              local.get 4
              local.get 7
              i32.const 0
              local.get 4
              i32.const 0
              i32.le_s
              select
              i32.add
              i32.const 1
              i32.sub
              local.set 4
              local.get 10
              i32.const 1
              i32.add
              local.tee 10
              local.get 7
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 12
          i32.const 8
          i32.add
          local.get 1
          i32.load offset=272
          local.tee 4
          local.get 3
          local.get 4
          i32.load8_u offset=56
          local.get 1
          i32.const 280
          i32.add
          local.tee 3
          call $fn_5741
          local.get 1
          i32.const 0
          local.get 1
          i32.load offset=284
          local.tee 4
          i32.sub
          i32.const 3
          i32.and
          local.tee 5
          i32.const 36
          i32.or
          local.get 1
          i32.load offset=288
          local.get 4
          i32.sub
          i32.gt_u
          if (result i32)  ;; label = @4
            local.get 3
            i32.const 36
            i32.const 4
            call $fn_232
            i32.const 0
            local.get 1
            i32.load offset=284
            local.tee 4
            i32.sub
            i32.const 3
            i32.and
          else
            local.get 5
          end
          local.get 4
          i32.add
          local.tee 4
          i32.const 36
          i32.add
          i32.store offset=284
          local.get 4
          local.get 12
          i64.load offset=8
          i64.store align=4
          local.get 4
          local.get 12
          i32.load offset=16
          i32.store offset=8
          local.get 12
          i32.const 0
          i32.store offset=16
          local.get 4
          local.get 12
          i32.load offset=20
          i32.store offset=12
          local.get 12
          i32.const 0
          i32.store offset=20
          local.get 4
          local.get 12
          i32.load offset=24
          i32.store offset=16
          local.get 4
          local.get 12
          v128.load offset=28 align=4
          v128.store offset=20 align=4
          local.get 1
          local.get 1
          i32.load offset=276
          i32.const 36
          i32.add
          i32.store offset=276
          block (result i32)  ;; label = @4
            i32.const 0
            local.set 10
            i32.const 0
            local.set 9
            global.get 0
            i32.const 32
            i32.sub
            local.tee 7
            global.set 0
            local.get 4
            i64.load32_u offset=32
            local.set 21
            local.get 7
            local.get 1
            i32.load offset=264
            local.get 1
            i32.load offset=260
            i32.sub
            i32.const 2
            i32.shr_s
            local.tee 3
            i32.const 12
            i32.shr_u
            i64.extend_i32_u
            i64.store8 offset=4
            local.get 7
            local.get 3
            i32.const 20
            i32.shl
            i64.extend_i32_u
            local.get 21
            i64.const 1048575
            i64.and
            i64.or
            i64.store32
            local.get 7
            local.get 7
            i32.load16_u offset=5 align=1
            i32.const -2
            i32.and
            local.get 4
            i32.load16_u
            i32.eqz
            local.get 4
            i32.load16_u offset=2
            i32.eqz
            i32.or
            i32.or
            local.tee 3
            i32.store16 offset=5 align=1
            local.get 7
            local.get 3
            i32.const -15
            i32.and
            local.get 4
            i32.load8_u offset=28
            i32.const 1
            i32.shl
            i32.const 14
            i32.and
            i32.or
            local.tee 3
            i32.store16 offset=5 align=1
            local.get 7
            local.get 3
            i32.const 15
            i32.and
            i32.const 0
            i32.const -16
            local.get 4
            i32.load16_u offset=2
            select
            i32.const -16
            local.get 4
            i32.load16_u
            select
            i32.or
            i32.store16 offset=5 align=1
            local.get 7
            local.get 4
            i32.load16_u offset=6
            i32.store16 offset=8
            local.get 7
            local.get 4
            i32.load16_u offset=4
            i32.store16 offset=10
            local.get 7
            local.get 4
            i32.load16_u
            i32.store16 offset=12
            local.get 7
            local.get 4
            i32.load16_u offset=2
            i32.store16 offset=14
            local.get 7
            i64.load32_u
            local.set 21
            local.get 7
            i64.load8_u offset=4
            local.set 22
            local.get 7
            local.get 7
            i32.load offset=12 align=1
            i32.store offset=23 align=1
            local.get 7
            local.get 7
            i64.load offset=5 align=1
            i64.store offset=16
            local.get 1
            i32.load offset=252
            local.tee 5
            local.get 1
            i32.load offset=248
            i32.const 1
            i32.shl
            i32.le_s
            if  ;; label = @5
              local.get 1
              i32.const 0
              i32.store offset=248
              local.get 1
              i32.load offset=252
              local.set 14
              local.get 1
              i32.const 4
              local.get 5
              i32.const 1
              i32.shl
              local.get 5
              i32.const 0
              i32.le_s
              select
              local.tee 6
              i32.store offset=252
              local.get 1
              i32.load offset=256
              local.set 8
              i32.const -1
              i32.const -1
              local.get 6
              i64.extend_i32_u
              i64.const 24
              i64.mul
              local.tee 23
              i32.wrap_i64
              local.tee 3
              i32.const 8
              i32.add
              local.tee 5
              local.get 3
              local.get 5
              i32.gt_u
              select
              local.get 23
              i64.const 32
              i64.shr_u
              i32.wrap_i64
              select
              call $allocate_or_abort_207
              local.tee 3
              local.get 6
              i32.store offset=4
              local.get 3
              i32.const 8
              i32.add
              local.set 5
              block  ;; label = @6
                local.get 6
                i32.eqz
                br_if 0 (;@6;)
                local.get 5
                local.set 3
                local.get 6
                i32.const 24
                i32.mul
                local.tee 6
                i32.const 24
                i32.sub
                local.tee 11
                i32.const 24
                i32.div_u
                local.tee 13
                i32.const 7
                i32.and
                i32.const 7
                i32.ne
                if  ;; label = @7
                  local.get 13
                  i32.const 1
                  i32.add
                  i32.const 7
                  i32.and
                  local.set 13
                  loop  ;; label = @8
                    local.get 3
                    i32.const 0
                    i32.store
                    local.get 3
                    i32.const 24
                    i32.add
                    local.set 3
                    local.get 10
                    i32.const 1
                    i32.add
                    local.tee 10
                    local.get 13
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 11
                i32.const 168
                i32.lt_u
                br_if 0 (;@6;)
                local.get 5
                local.get 6
                i32.add
                local.set 6
                loop  ;; label = @7
                  local.get 3
                  i32.const 0
                  i32.store offset=168
                  local.get 3
                  i32.const 0
                  i32.store offset=144
                  local.get 3
                  i32.const 0
                  i32.store offset=120
                  local.get 3
                  i32.const 0
                  i32.store offset=96
                  local.get 3
                  i32.const 0
                  i32.store offset=72
                  local.get 3
                  i32.const 0
                  i32.store offset=48
                  local.get 3
                  i32.const 0
                  i32.store offset=24
                  local.get 3
                  i32.const 0
                  i32.store
                  local.get 3
                  i32.const 192
                  i32.add
                  local.tee 3
                  local.get 6
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 1
              local.get 5
              i32.store offset=256
              local.get 14
              i32.const 0
              i32.gt_s
              if  ;; label = @6
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 8
                    local.get 9
                    i32.const 24
                    i32.mul
                    i32.add
                    local.tee 10
                    i32.load
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 1
                    i32.load offset=252
                    local.tee 11
                    i32.const 0
                    i32.le_s
                    br_if 0 (;@8;)
                    i32.const 1
                    local.get 10
                    i32.load offset=8
                    i32.const 1048575
                    i32.and
                    local.tee 15
                    i32.const 16
                    i32.shr_u
                    local.get 15
                    i32.xor
                    i32.const -2048144789
                    i32.mul
                    local.tee 3
                    i32.const 16
                    i32.shr_u
                    local.get 3
                    i32.xor
                    local.tee 3
                    local.get 3
                    i32.const 1
                    i32.le_u
                    select
                    local.tee 13
                    local.get 11
                    i32.const 1
                    i32.sub
                    i32.and
                    local.set 3
                    local.get 1
                    i32.load offset=256
                    local.set 16
                    i32.const 0
                    local.set 5
                    loop  ;; label = @9
                      local.get 16
                      local.get 3
                      i32.const 24
                      i32.mul
                      i32.add
                      local.tee 6
                      i32.load
                      local.tee 17
                      i32.eqz
                      if  ;; label = @10
                        local.get 6
                        local.get 10
                        v128.load offset=8 align=8
                        v128.store offset=8 align=8
                        local.get 6
                        local.get 13
                        i32.store
                        local.get 1
                        local.get 1
                        i32.load offset=248
                        i32.const 1
                        i32.add
                        i32.store offset=248
                        br 2 (;@8;)
                      end
                      block  ;; label = @10
                        local.get 13
                        local.get 17
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 15
                        local.get 6
                        i32.load offset=8
                        i32.const 1048575
                        i32.and
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 6
                        i32.const 0
                        i32.store
                        local.get 6
                        local.get 10
                        v128.load offset=8 align=8
                        v128.store offset=8 align=8
                        local.get 6
                        local.get 13
                        i32.store
                        br 2 (;@8;)
                      end
                      local.get 3
                      local.get 11
                      i32.const 0
                      local.get 3
                      i32.const 0
                      i32.le_s
                      select
                      i32.add
                      i32.const 1
                      i32.sub
                      local.set 3
                      local.get 5
                      i32.const 1
                      i32.add
                      local.tee 5
                      local.get 11
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 9
                  i32.const 1
                  i32.add
                  local.tee 9
                  local.get 14
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 8
              if  ;; label = @6
                local.get 8
                i32.const 8
                i32.sub
                block  ;; label = @7
                  local.get 8
                  i32.const 4
                  i32.sub
                  i32.load
                  local.tee 3
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 8
                  local.get 3
                  i32.const 24
                  i32.mul
                  local.tee 5
                  i32.add
                  local.set 3
                  local.get 5
                  i32.const 24
                  i32.sub
                  local.tee 5
                  i32.const 24
                  i32.div_u
                  local.set 6
                  local.get 5
                  i32.const 72
                  i32.ge_u
                  if  ;; label = @8
                    local.get 3
                    i32.const 96
                    i32.sub
                    local.set 11
                    local.get 3
                    i32.const 72
                    i32.sub
                    local.set 13
                    local.get 3
                    i32.const 48
                    i32.sub
                    local.set 14
                    local.get 3
                    i32.const 24
                    i32.sub
                    local.set 15
                    local.get 3
                    local.get 6
                    i32.const 1
                    i32.add
                    local.tee 16
                    i32.const 536870908
                    i32.and
                    local.tee 9
                    i32.const -24
                    i32.mul
                    i32.add
                    local.set 3
                    i32.const 0
                    local.set 5
                    loop  ;; label = @9
                      local.get 11
                      local.get 5
                      i32.const -24
                      i32.mul
                      local.tee 6
                      i32.add
                      local.tee 17
                      local.get 6
                      local.get 13
                      i32.add
                      local.tee 19
                      local.get 6
                      local.get 14
                      i32.add
                      local.tee 20
                      local.get 6
                      local.get 15
                      i32.add
                      local.tee 6
                      v128.load32_zero
                      v128.load32_lane 1
                      v128.load32_lane 2
                      v128.load32_lane 3
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      i32x4.ne
                      local.tee 24
                      i32x4.extract_lane 0
                      i32.const 1
                      i32.and
                      if  ;; label = @10
                        local.get 6
                        i32.const 0
                        i32.store
                      end
                      local.get 24
                      i32x4.extract_lane 1
                      i32.const 1
                      i32.and
                      if  ;; label = @10
                        local.get 20
                        i32.const 0
                        i32.store
                      end
                      local.get 24
                      i32x4.extract_lane 2
                      i32.const 1
                      i32.and
                      if  ;; label = @10
                        local.get 19
                        i32.const 0
                        i32.store
                      end
                      local.get 24
                      i32x4.extract_lane 3
                      i32.const 1
                      i32.and
                      if  ;; label = @10
                        local.get 17
                        i32.const 0
                        i32.store
                      end
                      local.get 5
                      i32.const 4
                      i32.add
                      local.tee 5
                      local.get 9
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 9
                    local.get 16
                    i32.eq
                    br_if 1 (;@7;)
                  end
                  loop  ;; label = @8
                    local.get 3
                    i32.const 24
                    i32.sub
                    local.tee 3
                    i32.load
                    if  ;; label = @9
                      local.get 3
                      i32.const 0
                      i32.store
                    end
                    local.get 3
                    local.get 8
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                call $free
              end
              local.get 1
              i32.load offset=252
              local.set 5
            end
            block  ;; label = @5
              local.get 5
              i32.const 0
              i32.le_s
              if  ;; label = @6
                i32.const 0
                local.set 3
                br 1 (;@5;)
              end
              i32.const 1
              local.get 21
              local.get 22
              i64.const 32
              i64.shl
              i64.or
              local.tee 21
              i32.wrap_i64
              i32.const 1048575
              i32.and
              local.tee 9
              i32.const 16
              i32.shr_u
              local.get 9
              i32.xor
              i32.const -2048144789
              i32.mul
              local.tee 3
              i32.const 16
              i32.shr_u
              local.get 3
              i32.xor
              local.tee 3
              local.get 3
              i32.const 1
              i32.le_u
              select
              local.tee 6
              local.get 5
              i32.const 1
              i32.sub
              i32.and
              local.set 8
              local.get 1
              i32.load offset=256
              local.set 10
              loop  ;; label = @6
                local.get 10
                local.get 8
                i32.const 24
                i32.mul
                i32.add
                local.tee 3
                i32.load
                local.tee 11
                i32.eqz
                if  ;; label = @7
                  local.get 3
                  local.get 21
                  i64.store32 offset=8
                  local.get 3
                  local.get 21
                  i64.const 32
                  i64.shr_u
                  i64.store8 offset=12
                  local.get 3
                  local.get 7
                  i64.load offset=16
                  i64.store offset=13 align=1
                  local.get 3
                  local.get 7
                  i32.load offset=23 align=1
                  i32.store offset=20 align=1
                  local.get 3
                  local.get 6
                  i32.store
                  local.get 1
                  local.get 1
                  i32.load offset=248
                  i32.const 1
                  i32.add
                  i32.store offset=248
                  local.get 3
                  i32.const 8
                  i32.add
                  local.set 3
                  br 2 (;@5;)
                end
                block  ;; label = @7
                  local.get 6
                  local.get 11
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 9
                  local.get 3
                  i32.load offset=8
                  i32.const 1048575
                  i32.and
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 3
                  local.get 21
                  i64.store32 offset=8
                  local.get 3
                  local.get 21
                  i64.const 32
                  i64.shr_u
                  i64.store8 offset=12
                  local.get 3
                  local.get 7
                  i64.load offset=16
                  i64.store offset=13 align=1
                  local.get 3
                  local.get 7
                  i32.load offset=23 align=1
                  i32.store offset=20 align=1
                  local.get 3
                  local.get 6
                  i32.store
                  local.get 3
                  i32.const 8
                  i32.add
                  local.set 3
                  br 2 (;@5;)
                end
                i32.const 0
                local.set 3
                local.get 8
                local.get 5
                i32.const 0
                local.get 8
                i32.const 0
                i32.le_s
                select
                i32.add
                i32.const 1
                i32.sub
                local.set 8
                local.get 18
                i32.const 1
                i32.add
                local.tee 18
                local.get 5
                i32.ne
                br_if 0 (;@6;)
              end
            end
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  i32.load offset=264
                  local.tee 5
                  local.get 1
                  i32.load offset=268
                  local.tee 9
                  i32.lt_u
                  if  ;; label = @8
                    local.get 5
                    local.get 4
                    i32.store
                    local.get 5
                    i32.const 4
                    i32.add
                    local.set 8
                    br 1 (;@7;)
                  end
                  local.get 5
                  local.get 1
                  i32.load offset=260
                  local.tee 5
                  i32.sub
                  local.tee 8
                  i32.const 2
                  i32.shr_s
                  local.tee 10
                  i32.const 1
                  i32.add
                  local.tee 6
                  i32.const 1073741824
                  i32.ge_u
                  br_if 1 (;@6;)
                  local.get 8
                  i32.const 1073741823
                  local.get 9
                  local.get 5
                  i32.sub
                  local.tee 9
                  i32.const 1
                  i32.shr_s
                  local.tee 11
                  local.get 6
                  local.get 6
                  local.get 11
                  i32.lt_u
                  select
                  local.get 9
                  i32.const 2147483644
                  i32.ge_u
                  select
                  local.tee 6
                  if (result i32)  ;; label = @8
                    local.get 6
                    i32.const 1073741824
                    i32.ge_u
                    br_if 3 (;@5;)
                    local.get 6
                    i32.const 2
                    i32.shl
                    call $allocate_or_abort_207
                  else
                    i32.const 0
                  end
                  local.tee 11
                  i32.add
                  local.tee 9
                  local.get 4
                  i32.store
                  local.get 9
                  local.get 10
                  i32.const 2
                  i32.shl
                  i32.sub
                  local.set 10
                  local.get 8
                  if  ;; label = @8
                    local.get 10
                    local.get 5
                    local.get 8
                    memory.copy
                  end
                  local.get 1
                  local.get 11
                  local.get 6
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.store offset=268
                  local.get 1
                  local.get 9
                  i32.const 4
                  i32.add
                  local.tee 8
                  i32.store offset=264
                  local.get 1
                  local.get 10
                  i32.store offset=260
                  local.get 5
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 5
                  call $free
                end
                local.get 1
                local.get 8
                i32.store offset=264
                local.get 7
                i32.const 32
                i32.add
                global.set 0
                local.get 3
                br 2 (;@4;)
              end
              call $fn_225
              unreachable
            end
            call $fn_237
            unreachable
          end
          local.set 3
          br 1 (;@2;)
        end
        local.get 5
        i32.const 8
        i32.add
        local.set 3
        local.get 5
        i32.load16_u offset=13 align=1
        i32.const 4
        i32.shr_u
        local.get 2
        i32.shr_u
        i32.const 3
        i32.and
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=260
        local.get 21
        local.get 5
        i64.load8_u offset=12
        i64.const 32
        i64.shl
        i64.or
        i64.const 1099510579200
        i64.and
        i64.const 20
        i64.shr_u
        i32.wrap_i64
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.set 4
      end
      i32.const 3
      local.get 2
      i32.shl
      local.tee 5
      local.get 3
      i32.load16_u offset=5 align=1
      local.tee 7
      i32.const 4
      i32.shr_u
      i32.and
      i32.eqz
      if  ;; label = @2
        i64.const 2
        local.set 21
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      br_table 0 (;@9;) 6 (;@3;) 1 (;@8;) 6 (;@3;) 2 (;@7;) 6 (;@3;) 3 (;@6;) 6 (;@3;) 4 (;@5;) 6 (;@3;) 5 (;@4;) 6 (;@3;)
                    end
                    i64.const 1
                    i64.const 2
                    local.get 3
                    i32.load16_u offset=12
                    local.tee 1
                    local.get 3
                    i32.load16_u offset=14
                    local.tee 4
                    local.get 1
                    local.get 4
                    i32.gt_u
                    select
                    i32.const 257
                    i32.lt_u
                    select
                    local.set 21
                    br 5 (;@3;)
                  end
                  i64.const 1
                  i64.const 2
                  local.get 1
                  local.get 4
                  local.get 1
                  i32.load
                  i32.load offset=24
                  call_indirect (type 3)
                  select
                  local.set 21
                  br 4 (;@3;)
                end
                i64.const 1
                i64.const 2
                local.get 3
                i32.load16_u offset=12
                local.tee 1
                local.get 3
                i32.load16_u offset=14
                local.tee 4
                local.get 1
                local.get 4
                i32.gt_u
                select
                i32.const 255
                i32.lt_u
                select
                local.set 21
                br 3 (;@3;)
              end
              local.get 3
              i32.load16_u offset=12
              local.tee 1
              local.get 3
              i32.load16_u offset=14
              local.tee 4
              local.get 1
              local.get 4
              i32.gt_u
              select
              i32.const 256
              i32.gt_u
              br_if 2 (;@3;)
              i64.const 1
              i64.const 2
              local.get 7
              i32.const 14
              i32.and
              i32.const 10
              i32.eq
              select
              local.set 21
              br 2 (;@3;)
            end
            i64.const 1
            i64.const 2
            local.get 1
            local.get 4
            local.get 1
            i32.load
            i32.load offset=28
            call_indirect (type 3)
            select
            local.set 21
            br 1 (;@3;)
          end
          i64.const 1
          i64.const 2
          local.get 1
          local.get 4
          local.get 1
          i32.load
          i32.load offset=32
          call_indirect (type 3)
          select
          local.set 21
        end
        local.get 3
        local.get 3
        i32.load16_u offset=5 align=1
        local.get 5
        i32.const -1
        i32.xor
        i32.const 4
        i32.shl
        i32.const 15
        i32.or
        i32.and
        local.get 21
        local.get 2
        i64.extend_i32_u
        i64.shl
        i32.wrap_i64
        i32.const 4
        i32.shl
        i32.or
        i32.store16 offset=5 align=1
      end
    end
    local.get 0
    local.get 3
    v128.load align=8
    v128.store align=8
    local.get 12
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 1052
  ;; Public source: SkGlyph::imageSize() const | src/core/SkGlyph.cpp | match: close
  (func $fn_1052 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load16_u
      local.tee 2
      i32.const -8192
      i32.add
      i32.const 65535
      i32.and
      i32.const 57345
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load16_u offset=2
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1
      local.set 1
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.load8_u offset=28
                  local.tee 0
                  br_table 0 (;@7;) 4 (;@3;) 4 (;@3;) 3 (;@4;) 1 (;@6;) 4 (;@3;) 2 (;@5;)
                end
                local.get 2
                i32.const 7
                i32.add
                i32.const 3
                i32.shr_u
                br 4 (;@2;)
              end
              i32.const 2
              local.set 1
              br 2 (;@3;)
            end
            unreachable
          end
          i32.const 4
          local.set 1
        end
        local.get 1
        local.get 2
        i32.mul
      end
      local.get 3
      i32.mul
      local.tee 1
      i32.const 3
      i32.mul
      local.get 1
      local.get 0
      i32.const 2
      i32.eq
      select
      local.set 1
    end
    local.get 1)
  ;; Function 1053
  ;; Public source: RunBasedAdditiveBlitter::flush() | src/core/SkScan_AAAPath.cpp | match: exact
  (func $fn_1053 (type 0) (param i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=16
    local.get 0
    i32.load offset=28
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.load offset=44
      local.tee 1
      i32.load16_u
      if  ;; label = @2
        loop  ;; label = @3
          local.get 0
          i32.load offset=48
          local.get 2
          i32.add
          local.tee 1
          i32.const -1
          local.get 1
          i32.load8_u
          local.tee 1
          i32.const 0
          local.get 1
          i32.const 8
          i32.ge_u
          select
          local.get 1
          i32.const 247
          i32.gt_u
          select
          i32.store8
          local.get 0
          i32.load offset=44
          local.tee 1
          local.get 2
          local.get 1
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          i32.load16_s
          i32.add
          local.tee 2
          i32.const 1
          i32.shl
          i32.add
          i32.load16_u
          br_if 0 (;@3;)
        end
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=48
        local.tee 2
        i32.load8_u
        i32.eqz
        if  ;; label = @3
          local.get 1
          local.get 1
          i32.load16_s
          i32.const 1
          i32.shl
          i32.add
          i32.load16_u
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 0
        i32.load offset=12
        local.tee 3
        local.get 0
        i32.load offset=24
        local.get 0
        i32.load offset=16
        local.get 2
        local.get 1
        local.get 3
        i32.load
        i32.load offset=12
        call_indirect (type 9)
        local.get 0
        local.get 0
        i32.load offset=40
        i32.const 1
        i32.add
        local.get 0
        i32.load offset=32
        i32.rem_s
        local.tee 2
        i32.store offset=40
        local.get 0
        local.get 0
        i32.load offset=36
        local.get 2
        local.get 0
        i32.load offset=20
        local.tee 1
        local.get 1
        i32.const 2
        i32.add
        i32.const 2
        i32.div_s
        i32.add
        i32.const 1
        i32.add
        i32.mul
        i32.const 1
        i32.shl
        i32.add
        local.tee 2
        i32.store offset=44
        local.get 0
        local.get 2
        local.get 1
        i32.const 1
        i32.shl
        i32.add
        i32.const 2
        i32.add
        i32.store offset=48
        local.get 0
        i32.load offset=44
        local.tee 2
        local.get 1
        i32.store16
        local.get 2
        local.get 1
        i32.const 1
        i32.shl
        i32.add
        i32.const 0
        i32.store16
        local.get 0
        i32.load offset=48
        i32.const 0
        i32.store8
        local.get 0
        i32.const 0
        i32.store offset=52
      end
      local.get 0
      local.get 0
      i32.load offset=28
      i32.const 1
      i32.sub
      i32.store offset=16
    end)
  ;; Function 1054
  ;; Public source: SkRasterPipeline::run(unsigned long, unsigned long, unsigned long, unsigned long) const | src/core/SkRasterPipeline.cpp | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_1054 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 832
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      block (result i32)  ;; label = @2
        local.get 0
        i32.load offset=16
        i32.const 2
        i32.const 1
        local.get 0
        i32.load offset=4
        select
        i32.add
        local.tee 5
        i32.const 33
        i32.ge_u
        if  ;; label = @3
          local.get 5
          i32.const 8
          call $fn_277
          br 1 (;@2;)
        end
        local.get 3
        i32.const 576
        i32.add
        i32.const 0
        local.get 5
        select
      end
      i32.store offset=572
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load offset=48
                local.tee 9
                i32.const 3
                i32.ge_u
                if  ;; label = @7
                  local.get 3
                  local.get 9
                  i32.const 272
                  call $fn_277
                  i32.store offset=24
                  br 1 (;@6;)
                end
                local.get 3
                local.get 3
                i32.const 28
                i32.add
                i32.const 0
                local.get 9
                select
                i32.store offset=24
                local.get 9
                i32.eqz
                br_if 1 (;@5;)
              end
              loop  ;; label = @6
                local.get 4
                local.get 0
                i32.load offset=48
                i32.ge_s
                br_if 2 (;@4;)
                local.get 4
                i32.const 272
                i32.mul
                local.tee 6
                local.get 3
                i32.load offset=24
                i32.add
                local.tee 8
                local.get 0
                i32.load offset=44
                local.get 4
                i32.const 12
                i32.mul
                i32.add
                local.tee 7
                i64.load align=4
                i64.store offset=256 align=4
                local.get 8
                local.get 7
                i32.load offset=8
                i32.store offset=264
                local.get 3
                i32.load offset=24
                local.get 6
                i32.add
                local.tee 6
                i32.const 0
                i32.store offset=268
                local.get 6
                i32.const 0
                i32.const 256
                memory.fill
                local.get 4
                i32.const 1
                i32.add
                local.tee 4
                local.get 9
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 3
            i32.load offset=572
            local.tee 11
            local.get 5
            i32.const 3
            i32.shl
            i32.add
            local.set 6
            local.get 0
            i32.load offset=4
            local.tee 10
            i32.const 1853372
            i32.load8_u
            i32.or
            if  ;; label = @5
              local.get 0
              i32.load offset=8
              local.set 4
              br 2 (;@3;)
            end
            i32.const 912424
            i32.load
            local.set 4
            local.get 6
            i32.const 4
            i32.sub
            i32.const 0
            i32.store
            local.get 6
            i32.const 8
            i32.sub
            local.tee 8
            local.get 4
            i32.store
            i32.const 912428
            local.set 7
            local.get 0
            i32.load offset=8
            local.tee 4
            i32.eqz
            br_if 2 (;@2;)
            local.get 4
            local.set 5
            loop  ;; label = @5
              local.get 5
              i32.load offset=4
              local.tee 7
              i32.const 109
              i32.gt_s
              br_if 2 (;@3;)
              local.get 7
              i32.const 2
              i32.shl
              i32.const 911984
              i32.add
              i32.load
              local.tee 7
              i32.eqz
              br_if 2 (;@3;)
              local.get 8
              i32.const 4
              i32.sub
              local.get 5
              i32.load offset=8
              i32.store
              local.get 8
              i32.const 8
              i32.sub
              local.tee 8
              local.get 7
              i32.store
              i32.const 912428
              local.set 7
              local.get 5
              i32.load
              local.tee 5
              br_if 0 (;@5;)
            end
            br 2 (;@2;)
          end
          unreachable
        end
        i32.const 911968
        i32.load
        local.set 8
        local.get 6
        i32.const 4
        i32.sub
        i32.const 0
        i32.store
        local.get 6
        i32.const 8
        i32.sub
        local.tee 5
        local.get 8
        i32.store
        local.get 4
        if  ;; label = @3
          loop  ;; label = @4
            local.get 4
            i32.load offset=4
            i32.const 2
            i32.shl
            i32.const 909856
            i32.add
            i32.load
            local.set 6
            local.get 5
            i32.const 4
            i32.sub
            local.get 4
            i32.load offset=8
            i32.store
            local.get 5
            i32.const 8
            i32.sub
            local.tee 5
            local.get 6
            i32.store
            local.get 4
            i32.load
            local.tee 4
            br_if 0 (;@4;)
          end
        end
        i32.const 911972
        local.set 7
        local.get 10
        i32.eqz
        br_if 0 (;@2;)
        i32.const 910300
        i32.load
        local.set 4
        local.get 5
        i32.const 4
        i32.sub
        local.get 10
        i32.store
        local.get 5
        i32.const 8
        i32.sub
        local.get 4
        i32.store
      end
      local.get 7
      i32.load
      local.set 4
      local.get 3
      local.get 9
      i32.store offset=20
      local.get 3
      local.get 3
      i32.load offset=24
      i32.store offset=16
      local.get 0
      i32.load offset=12
      local.set 0
      local.get 3
      local.get 3
      i64.load offset=16 align=4
      i64.store offset=8
      i32.const 0
      i32.const 0
      local.get 1
      local.get 2
      local.get 11
      local.get 3
      i32.const 8
      i32.add
      local.get 0
      local.get 4
      call_indirect (type 13)
      local.get 3
      i32.load offset=24
      local.tee 0
      local.get 3
      i32.const 28
      i32.add
      i32.ne
      if  ;; label = @2
        local.get 0
        call $free_if_nonzero_208
      end
      local.get 3
      i32.load offset=572
      local.tee 0
      local.get 3
      i32.const 576
      i32.add
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      call $free_if_nonzero_208
    end
    local.get 3
    i32.const 832
    i32.add
    global.set 0)
  ;; Function 1055
  ;; Public source: SkRasterPipeline::appendLoadDst(SkColorType, SkRasterPipelineContexts::MemoryCtx const*) | src/core/SkRasterPipeline.cpp | match: exact
  (func $fn_1055 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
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
                                                              block  ;; label = @30
                                                                block  ;; label = @31
                                                                  block  ;; label = @32
                                                                    block  ;; label = @33
                                                                      local.get 1
                                                                      i32.const 1
                                                                      i32.sub
                                                                      br_table 0 (;@33;) 3 (;@30;) 4 (;@29;) 10 (;@23;) 18 (;@15;) 25 (;@8;) 11 (;@22;) 19 (;@14;) 20 (;@13;) 21 (;@12;) 22 (;@11;) 23 (;@10;) 15 (;@18;) 16 (;@17;) 13 (;@20;) 13 (;@20;) 24 (;@9;) 14 (;@19;) 5 (;@28;) 2 (;@31;) 7 (;@26;) 9 (;@24;) 1 (;@32;) 6 (;@27;) 8 (;@25;) 12 (;@21;) 27 (;@6;) 17 (;@16;) 26 (;@7;) 28 (;@5;)
                                                                    end
                                                                    local.get 0
                                                                    i32.const 19
                                                                    local.get 2
                                                                    call $via_image_encode_to_bytes_227
                                                                    return
                                                                  end
                                                                  local.get 0
                                                                  i32.const 123
                                                                  local.get 2
                                                                  call $via_image_encode_to_bytes_227
                                                                  return
                                                                end
                                                                local.get 0
                                                                i32.const 139
                                                                local.get 2
                                                                call $via_image_encode_to_bytes_227
                                                                return
                                                              end
                                                              local.get 0
                                                              i32.const 23
                                                              local.get 2
                                                              call $via_image_encode_to_bytes_227
                                                              return
                                                            end
                                                            local.get 0
                                                            i32.const 27
                                                            local.get 2
                                                            call $via_image_encode_to_bytes_227
                                                            return
                                                          end
                                                          local.get 0
                                                          i32.const 35
                                                          local.get 2
                                                          call $via_image_encode_to_bytes_227
                                                          return
                                                        end
                                                        local.get 0
                                                        i32.const 127
                                                        local.get 2
                                                        call $via_image_encode_to_bytes_227
                                                        return
                                                      end
                                                      local.get 0
                                                      i32.const 143
                                                      local.get 2
                                                      call $via_image_encode_to_bytes_227
                                                      return
                                                    end
                                                    local.get 0
                                                    i32.const 131
                                                    local.get 2
                                                    call $via_image_encode_to_bytes_227
                                                    return
                                                  end
                                                  local.get 0
                                                  i32.const 147
                                                  local.get 2
                                                  call $via_image_encode_to_bytes_227
                                                  return
                                                end
                                                local.get 0
                                                i32.const 31
                                                local.get 2
                                                call $via_image_encode_to_bytes_227
                                                return
                                              end
                                              local.get 0
                                              i32.const 155
                                              local.get 2
                                              call $via_image_encode_to_bytes_227
                                              return
                                            end
                                            local.get 0
                                            i32.const 119
                                            local.get 2
                                            call $via_image_encode_to_bytes_227
                                            return
                                          end
                                          local.get 0
                                          i32.const 135
                                          local.get 2
                                          call $via_image_encode_to_bytes_227
                                          return
                                        end
                                        local.get 0
                                        i32.const 151
                                        local.get 2
                                        call $via_image_encode_to_bytes_227
                                        return
                                      end
                                      local.get 0
                                      i32.const 163
                                      local.get 2
                                      call $via_image_encode_to_bytes_227
                                      return
                                    end
                                    local.get 0
                                    i32.const 19
                                    local.get 2
                                    call $via_image_encode_to_bytes_227
                                    local.get 0
                                    i32.load offset=8
                                    local.set 4
                                    i32.const 0
                                    local.get 0
                                    i32.load
                                    local.tee 1
                                    i32.load offset=4
                                    local.tee 2
                                    i32.sub
                                    i32.const 3
                                    i32.and
                                    local.tee 3
                                    i32.const 12
                                    i32.or
                                    local.get 1
                                    i32.load offset=8
                                    local.get 2
                                    i32.sub
                                    i32.gt_u
                                    if  ;; label = @17
                                      local.get 1
                                      i32.const 12
                                      i32.const 4
                                      call $fn_232
                                      i32.const 0
                                      local.get 1
                                      i32.load offset=4
                                      local.tee 2
                                      i32.sub
                                      i32.const 3
                                      i32.and
                                      local.set 3
                                    end
                                    local.get 1
                                    local.get 2
                                    local.get 3
                                    i32.add
                                    local.tee 1
                                    i32.const 12
                                    i32.add
                                    i32.store offset=4
                                    local.get 1
                                    i64.const 40
                                    i64.store offset=4 align=4
                                    br 14 (;@2;)
                                  end
                                  local.get 0
                                  i32.const 19
                                  local.get 2
                                  call $via_image_encode_to_bytes_227
                                  local.get 0
                                  i32.load offset=8
                                  local.set 4
                                  i32.const 0
                                  local.get 0
                                  i32.load
                                  local.tee 1
                                  i32.load offset=4
                                  local.tee 2
                                  i32.sub
                                  i32.const 3
                                  i32.and
                                  local.tee 3
                                  i32.const 12
                                  i32.or
                                  local.get 1
                                  i32.load offset=8
                                  local.get 2
                                  i32.sub
                                  i32.gt_u
                                  if  ;; label = @16
                                    local.get 1
                                    i32.const 12
                                    i32.const 4
                                    call $fn_232
                                    i32.const 0
                                    local.get 1
                                    i32.load offset=4
                                    local.tee 2
                                    i32.sub
                                    i32.const 3
                                    i32.and
                                    local.set 3
                                  end
                                  local.get 1
                                  local.get 2
                                  local.get 3
                                  i32.add
                                  local.tee 1
                                  i32.const 12
                                  i32.add
                                  i32.store offset=4
                                  local.get 1
                                  i64.const 42
                                  i64.store offset=4 align=4
                                  br 13 (;@2;)
                                end
                                local.get 0
                                i32.const 31
                                local.get 2
                                call $via_image_encode_to_bytes_227
                                br 10 (;@4;)
                              end
                              local.get 0
                              i32.const 155
                              local.get 2
                              call $via_image_encode_to_bytes_227
                              br 10 (;@3;)
                            end
                            local.get 0
                            i32.const 155
                            local.get 2
                            call $via_image_encode_to_bytes_227
                            br 8 (;@4;)
                          end
                          local.get 0
                          i32.const 155
                          local.get 2
                          call $via_image_encode_to_bytes_227
                          br 10 (;@1;)
                        end
                        local.get 0
                        i32.const 159
                        local.get 2
                        call $via_image_encode_to_bytes_227
                        br 9 (;@1;)
                      end
                      local.get 0
                      i32.const 168
                      local.get 2
                      call $via_image_encode_to_bytes_227
                      br 6 (;@3;)
                    end
                    local.get 0
                    i32.const 135
                    local.get 2
                    call $via_image_encode_to_bytes_227
                    br 4 (;@4;)
                  end
                  local.get 0
                  i32.const 31
                  local.get 2
                  call $via_image_encode_to_bytes_227
                  br 4 (;@3;)
                end
                local.get 0
                i32.const 31
                local.get 2
                call $via_image_encode_to_bytes_227
                br 5 (;@1;)
              end
              local.get 0
              i32.const 31
              local.get 2
              call $via_image_encode_to_bytes_227
              local.get 0
              i32.load offset=8
              local.set 4
              i32.const 0
              local.get 0
              i32.load
              local.tee 1
              i32.load offset=4
              local.tee 2
              i32.sub
              i32.const 3
              i32.and
              local.tee 3
              i32.const 12
              i32.or
              local.get 1
              i32.load offset=8
              local.get 2
              i32.sub
              i32.gt_u
              if  ;; label = @6
                local.get 1
                i32.const 12
                i32.const 4
                call $fn_232
                i32.const 0
                local.get 1
                i32.load offset=4
                local.tee 2
                i32.sub
                i32.const 3
                i32.and
                local.set 3
              end
              local.get 1
              local.get 2
              local.get 3
              i32.add
              local.tee 1
              i32.const 12
              i32.add
              i32.store offset=4
              local.get 1
              i64.const 2
              i64.store offset=4 align=4
              local.get 1
              local.get 4
              i32.store
              local.get 0
              local.get 1
              i32.store offset=8
              local.get 0
              local.get 0
              i32.load offset=16
              i32.const 1
              i32.add
              i32.store offset=16
              local.get 0
              i32.const 126576
              call $via_image_encode_to_bytes_1253
              local.get 0
              i32.load offset=8
              local.set 4
              i32.const 0
              local.get 0
              i32.load
              local.tee 1
              i32.load offset=4
              local.tee 2
              i32.sub
              i32.const 3
              i32.and
              local.tee 3
              i32.const 12
              i32.or
              local.get 1
              i32.load offset=8
              local.get 2
              i32.sub
              i32.gt_u
              if  ;; label = @6
                local.get 1
                i32.const 12
                i32.const 4
                call $fn_232
                i32.const 0
                local.get 1
                i32.load offset=4
                local.tee 2
                i32.sub
                i32.const 3
                i32.and
                local.set 3
              end
              local.get 1
              local.get 2
              local.get 3
              i32.add
              local.tee 1
              i32.const 12
              i32.add
              i32.store offset=4
              local.get 1
              i64.const 2
              i64.store offset=4 align=4
              local.get 1
              local.get 4
              i32.store
              local.get 0
              local.get 1
              i32.store offset=8
              local.get 0
              local.get 0
              i32.load offset=16
              i32.const 1
              i32.add
              i32.store offset=16
            end
            return
          end
          local.get 0
          i32.load offset=8
          local.set 4
          i32.const 0
          local.get 0
          i32.load
          local.tee 1
          i32.load offset=4
          local.tee 2
          i32.sub
          i32.const 3
          i32.and
          local.tee 3
          i32.const 12
          i32.or
          local.get 1
          i32.load offset=8
          local.get 2
          i32.sub
          i32.gt_u
          if  ;; label = @4
            local.get 1
            i32.const 12
            i32.const 4
            call $fn_232
            i32.const 0
            local.get 1
            i32.load offset=4
            local.tee 2
            i32.sub
            i32.const 3
            i32.and
            local.set 3
          end
          local.get 1
          local.get 2
          local.get 3
          i32.add
          local.tee 1
          i32.const 12
          i32.add
          i32.store offset=4
          local.get 1
          i64.const 9
          i64.store offset=4 align=4
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=8
        local.set 4
        i32.const 0
        local.get 0
        i32.load
        local.tee 1
        i32.load offset=4
        local.tee 2
        i32.sub
        i32.const 3
        i32.and
        local.tee 3
        i32.const 12
        i32.or
        local.get 1
        i32.load offset=8
        local.get 2
        i32.sub
        i32.gt_u
        if  ;; label = @3
          local.get 1
          i32.const 12
          i32.const 4
          call $fn_232
          i32.const 0
          local.get 1
          i32.load offset=4
          local.tee 2
          i32.sub
          i32.const 3
          i32.and
          local.set 3
        end
        local.get 1
        local.get 2
        local.get 3
        i32.add
        local.tee 1
        i32.const 12
        i32.add
        i32.store offset=4
        local.get 1
        i64.const 12
        i64.store offset=4 align=4
      end
      local.get 1
      local.get 4
      i32.store
      local.get 0
      local.get 1
      i32.store offset=8
      local.get 0
      local.get 0
      i32.load offset=16
      i32.const 1
      i32.add
      i32.store offset=16
      return
    end
    local.get 0
    i32.load offset=8
    local.set 5
    i32.const 0
    local.get 0
    i32.load
    local.tee 2
    i32.load offset=4
    local.tee 1
    i32.sub
    i32.const 3
    i32.and
    local.tee 3
    i32.const 12
    i32.or
    local.get 2
    i32.load offset=8
    local.get 1
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 2
      i32.const 12
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 2
      i32.load offset=4
      local.tee 1
      i32.sub
      i32.const 3
      i32.and
      local.set 3
    end
    local.get 2
    local.get 1
    local.get 3
    i32.add
    local.tee 4
    i32.const 12
    i32.add
    i32.store offset=4
    local.get 4
    i64.const 9
    i64.store offset=4 align=4
    local.get 4
    local.get 5
    i32.store
    local.get 0
    local.get 4
    i32.store offset=8
    local.get 0
    local.get 0
    i32.load offset=16
    i32.const 1
    i32.add
    local.tee 1
    i32.store offset=16
    i32.const 0
    local.get 0
    i32.load
    local.tee 5
    i32.load offset=4
    local.tee 3
    i32.sub
    i32.const 3
    i32.and
    local.tee 2
    i32.const 12
    i32.or
    local.get 5
    i32.load offset=8
    local.get 3
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 5
      i32.const 12
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 5
      i32.load offset=4
      local.tee 3
      i32.sub
      i32.const 3
      i32.and
      local.set 2
      local.get 0
      i32.load offset=16
      local.set 1
    end
    local.get 5
    local.get 2
    local.get 3
    i32.add
    local.tee 2
    i32.const 12
    i32.add
    i32.store offset=4
    local.get 2
    i64.const 12
    i64.store offset=4 align=4
    local.get 2
    local.get 4
    i32.store
    local.get 0
    local.get 1
    i32.const 1
    i32.add
    i32.store offset=16
    local.get 0
    local.get 2
    i32.store offset=8)
  ;; Function 1056
  ;; Public source: tanf | match: exact
  (func $fn_1056 (type 52) (param f32) (result f32)
    (local i32 i32 i32 f64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.reinterpret_f32
      local.tee 2
      i32.const 2147483647
      i32.and
      local.tee 1
      i32.const 1061752794
      i32.le_u
      if  ;; label = @2
        local.get 1
        i32.const 964689920
        i32.lt_u
        br_if 1 (;@1;)
        local.get 0
        f64.promote_f32
        i32.const 0
        call $fn_1821
        local.set 0
        br 1 (;@1;)
      end
      local.get 1
      i32.const 1081824209
      i32.le_u
      if  ;; label = @2
        local.get 0
        f64.promote_f32
        local.set 4
        local.get 1
        i32.const 1075235811
        i32.le_u
        if  ;; label = @3
          f64.const 0x1.921fb54442d18p+0 (;=1.5708;)
          f64.const -0x1.921fb54442d18p+0 (;=-1.5708;)
          local.get 2
          i32.const 0
          i32.lt_s
          select
          local.get 4
          f64.add
          i32.const 1
          call $fn_1821
          local.set 0
          br 2 (;@1;)
        end
        f64.const 0x1.921fb54442d18p+1 (;=3.14159;)
        f64.const -0x1.921fb54442d18p+1 (;=-3.14159;)
        local.get 2
        i32.const 0
        i32.lt_s
        select
        local.get 4
        f64.add
        i32.const 0
        call $fn_1821
        local.set 0
        br 1 (;@1;)
      end
      local.get 1
      i32.const 1088565717
      i32.le_u
      if  ;; label = @2
        local.get 0
        f64.promote_f32
        local.set 4
        local.get 1
        i32.const 1085271519
        i32.le_u
        if  ;; label = @3
          f64.const 0x1.2d97c7f3321d2p+2 (;=4.71239;)
          f64.const -0x1.2d97c7f3321d2p+2 (;=-4.71239;)
          local.get 2
          i32.const 0
          i32.lt_s
          select
          local.get 4
          f64.add
          i32.const 1
          call $fn_1821
          local.set 0
          br 2 (;@1;)
        end
        f64.const 0x1.921fb54442d18p+2 (;=6.28319;)
        f64.const -0x1.921fb54442d18p+2 (;=-6.28319;)
        local.get 2
        i32.const 0
        i32.lt_s
        select
        local.get 4
        f64.add
        i32.const 0
        call $fn_1821
        local.set 0
        br 1 (;@1;)
      end
      local.get 1
      i32.const 2139095040
      i32.ge_u
      if  ;; label = @2
        local.get 0
        local.get 0
        f32.sub
        local.set 0
        br 1 (;@1;)
      end
      local.get 0
      local.get 3
      i32.const 8
      i32.add
      call $fn_3663
      local.set 1
      local.get 3
      f64.load offset=8
      local.get 1
      i32.const 1
      i32.and
      call $fn_1821
      local.set 0
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 1057
  ;; Public source: __shlim | match: exact
  (func $fn_1057 (type 41) (param i32 i64)
    (local i32 i32)
    local.get 0
    local.get 1
    i64.store offset=112
    local.get 0
    local.get 0
    i32.load offset=44
    local.get 0
    i32.load offset=4
    local.tee 3
    i32.sub
    i64.extend_i32_s
    i64.store offset=120
    local.get 0
    i32.load offset=8
    local.set 2
    block  ;; label = @1
      local.get 1
      i64.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      local.get 3
      i32.sub
      i64.extend_i32_s
      i64.ge_s
      br_if 0 (;@1;)
      local.get 3
      local.get 1
      i32.wrap_i64
      i32.add
      local.set 2
    end
    local.get 0
    local.get 2
    i32.store offset=104)
  ;; Function 1058
  ;; Public source: __qsort_r | match: likely
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_1058 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 208
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i64.const 1
    i64.store offset=8
    block  ;; label = @1
      local.get 1
      local.get 2
      i32.mul
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      local.get 2
      i32.store offset=16
      local.get 4
      local.get 2
      i32.store offset=20
      i32.const 2
      local.set 1
      loop  ;; label = @2
        local.get 4
        i32.const 16
        i32.add
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.tee 6
        local.get 6
        i32.const 4
        i32.sub
        i32.load
        local.get 6
        i32.const 8
        i32.sub
        i32.load
        local.get 2
        i32.add
        i32.add
        local.tee 6
        i32.store
        local.get 1
        i32.const 1
        i32.add
        local.set 1
        local.get 5
        local.get 6
        i32.gt_u
        br_if 0 (;@2;)
      end
      block (result i32)  ;; label = @2
        local.get 5
        local.get 2
        i32.sub
        local.tee 1
        i32.const 0
        i32.le_s
        if  ;; label = @3
          i32.const 0
          local.set 6
          i32.const 1
          local.set 5
          i32.const 1
          local.set 1
          i32.const 0
          br 1 (;@2;)
        end
        local.get 0
        local.get 1
        i32.add
        local.set 6
        i32.const 1
        local.set 5
        i32.const 1
        local.set 1
        loop  ;; label = @3
          block (result i32)  ;; label = @4
            local.get 5
            i32.const 3
            i32.and
            i32.const 3
            i32.eq
            if  ;; label = @5
              local.get 0
              local.get 2
              local.get 3
              local.get 1
              local.get 4
              i32.const 16
              i32.add
              call $via_image_encode_to_bytes_3655
              local.get 4
              i32.const 8
              i32.add
              i32.const 2
              call $via_image_encode_to_bytes_2709
              local.get 1
              i32.const 2
              i32.add
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 4
              i32.const 16
              i32.add
              local.tee 8
              local.get 1
              i32.const 1
              i32.sub
              local.tee 7
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.get 6
              local.get 0
              i32.sub
              i32.ge_u
              if  ;; label = @6
                local.get 0
                local.get 2
                local.get 3
                local.get 5
                local.get 4
                i32.load offset=12
                local.get 1
                i32.const 0
                local.get 8
                call $via_image_encode_to_bytes_2708
                br 1 (;@5;)
              end
              local.get 0
              local.get 2
              local.get 3
              local.get 1
              local.get 4
              i32.const 16
              i32.add
              call $via_image_encode_to_bytes_3655
            end
            local.get 1
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 4
              i32.const 8
              i32.add
              i32.const 1
              call $via_image_encode_to_bytes_2707
              i32.const 0
              br 1 (;@4;)
            end
            local.get 4
            i32.const 8
            i32.add
            local.get 7
            call $via_image_encode_to_bytes_2707
            i32.const 1
          end
          local.set 1
          local.get 4
          local.get 4
          i32.load offset=8
          i32.const 1
          i32.or
          local.tee 5
          i32.store offset=8
          local.get 0
          local.get 2
          i32.add
          local.tee 0
          local.get 6
          i32.lt_u
          br_if 0 (;@3;)
        end
        local.get 4
        i32.load offset=12
        local.tee 6
        i32.const 0
        i32.ne
      end
      local.set 7
      i32.const 0
      local.get 2
      i32.sub
      local.set 8
      local.get 0
      local.get 2
      local.get 3
      local.get 5
      local.get 6
      local.get 1
      i32.const 0
      local.get 4
      i32.const 16
      i32.add
      call $via_image_encode_to_bytes_2708
      local.get 4
      i32.load offset=8
      local.set 5
      block  ;; label = @2
        local.get 1
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 5
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 7
        i32.eqz
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        block (result i32)  ;; label = @3
          local.get 1
          i32.const 1
          i32.le_s
          if  ;; label = @4
            local.get 4
            i32.const 8
            i32.add
            local.get 5
            local.get 6
            call $via_image_encode_to_bytes_6006
            local.tee 5
            call $via_image_encode_to_bytes_2709
            local.get 1
            local.get 5
            i32.add
            br 1 (;@3;)
          end
          local.get 4
          i32.const 8
          i32.add
          local.tee 7
          i32.const 2
          call $via_image_encode_to_bytes_2707
          local.get 4
          local.get 4
          i32.load offset=8
          i32.const 7
          i32.xor
          i32.store offset=8
          local.get 7
          i32.const 1
          call $via_image_encode_to_bytes_2709
          local.get 0
          local.get 8
          i32.add
          local.tee 6
          local.get 4
          i32.const 16
          i32.add
          local.tee 9
          local.get 1
          i32.const 2
          i32.sub
          local.tee 5
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.sub
          local.get 2
          local.get 3
          local.get 4
          i32.load offset=8
          local.get 4
          i32.load offset=12
          local.get 1
          i32.const 1
          i32.sub
          i32.const 1
          local.get 9
          call $via_image_encode_to_bytes_2708
          local.get 7
          i32.const 1
          call $via_image_encode_to_bytes_2707
          local.get 4
          local.get 4
          i32.load offset=8
          i32.const 1
          i32.or
          local.tee 1
          i32.store offset=8
          local.get 6
          local.get 2
          local.get 3
          local.get 1
          local.get 4
          i32.load offset=12
          local.get 5
          i32.const 1
          local.get 9
          call $via_image_encode_to_bytes_2708
          local.get 5
        end
        local.set 1
        local.get 0
        local.get 8
        i32.add
        local.set 0
        local.get 4
        i32.load offset=12
        local.set 6
        local.get 4
        i32.load offset=8
        local.set 5
        local.get 1
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 5
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 6
        br_if 0 (;@2;)
      end
    end
    local.get 4
    i32.const 208
    i32.add
    global.set 0)
  ;; Function 1059
  (func $fn_1059 (type 173) (param f64) (result i64)
    local.get 0
    call $fn_429
    i64.trunc_sat_f64_s)
  ;; Function 1060
  ;; Public source: __sindf | match: exact
  (func $fn_1060 (type 123) (param f64) (result f32)
    (local f64 f64)
    local.get 0
    local.get 0
    local.get 0
    f64.mul
    local.tee 1
    f64.mul
    local.tee 2
    local.get 1
    local.get 1
    f64.mul
    f64.mul
    local.get 1
    f64.const 0x1.6cd878c3b46a7p-19 (;=2.71831e-06;)
    f64.mul
    f64.const -0x1.a00f9e2cae774p-13 (;=-0.000198393;)
    f64.add
    f64.mul
    local.get 2
    local.get 1
    f64.const 0x1.11110896efbb2p-7 (;=0.00833333;)
    f64.mul
    f64.const -0x1.5555554cbac77p-3 (;=-0.166667;)
    f64.add
    f64.mul
    local.get 0
    f64.add
    f64.add
    f32.demote_f64)
  ;; Function 1061
  ;; Public source: __cosdf | match: exact
  (func $fn_1061 (type 123) (param f64) (result f32)
    (local f64)
    local.get 0
    local.get 0
    f64.mul
    local.tee 0
    local.get 0
    local.get 0
    f64.mul
    local.tee 1
    f64.mul
    local.get 0
    f64.const 0x1.99342e0ee5069p-16 (;=2.43904e-05;)
    f64.mul
    f64.const -0x1.6c087e80f1e27p-10 (;=-0.00138868;)
    f64.add
    f64.mul
    local.get 1
    f64.const 0x1.55553e1053a42p-5 (;=0.0416666;)
    f64.mul
    local.get 0
    f64.const -0x1.ffffffd0c5e81p-2 (;=-0.5;)
    f64.mul
    f64.const 0x1p+0 (;=1;)
    f64.add
    f64.add
    f64.add
    f32.demote_f64)
  ;; Function 1062
  ;; Direct callers in the API: pencil_font_mgr_make_from_data, pencil_path_count_points, pencil_path_effect_make_dash, pencil_path_get_segments, pencil_runtime_effect_make_shader, pencil_shader_make_linear_gradient, pencil_shader_make_radial_gradient, pencil_shader_make_sweep_gradient ...
  (func $fn_1062 (type 25)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 109073
    i32.store offset=8
    local.get 0
    i32.const 17
    i32.store offset=4
    local.get 0
    i32.const 56624
    i32.store
    i32.const 125774
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 1063
  ;; Public source: __memcpy | match: close
  (func $fn_1063 (type 4) (param i32 i32 i32)
    (local i32 i32)
    local.get 2
    i32.const 512
    i32.ge_u
    if  ;; label = @1
      local.get 2
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        memory.copy
      end
      return
    end
    local.get 0
    local.get 2
    i32.add
    local.set 3
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.xor
      i32.const 3
      i32.and
      i32.eqz
      if  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.const 3
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.set 2
            br 1 (;@3;)
          end
          local.get 2
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.set 2
            br 1 (;@3;)
          end
          local.get 0
          local.set 2
          loop  ;; label = @4
            local.get 2
            local.get 1
            i32.load8_u
            i32.store8
            local.get 1
            i32.const 1
            i32.add
            local.set 1
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            i32.const 3
            i32.and
            i32.eqz
            br_if 1 (;@3;)
            local.get 2
            local.get 3
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        local.get 3
        i32.const -4
        i32.and
        local.set 0
        block  ;; label = @3
          local.get 3
          i32.const 64
          i32.lt_u
          br_if 0 (;@3;)
          local.get 2
          local.get 0
          i32.const -64
          i32.add
          local.tee 4
          i32.gt_u
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 2
            local.get 1
            i32.load
            i32.store
            local.get 2
            local.get 1
            i32.load offset=4
            i32.store offset=4
            local.get 2
            local.get 1
            i32.load offset=8
            i32.store offset=8
            local.get 2
            local.get 1
            i32.load offset=12
            i32.store offset=12
            local.get 2
            local.get 1
            i32.load offset=16
            i32.store offset=16
            local.get 2
            local.get 1
            i32.load offset=20
            i32.store offset=20
            local.get 2
            local.get 1
            i32.load offset=24
            i32.store offset=24
            local.get 2
            local.get 1
            i32.load offset=28
            i32.store offset=28
            local.get 2
            local.get 1
            i32.load offset=32
            i32.store offset=32
            local.get 2
            local.get 1
            i32.load offset=36
            i32.store offset=36
            local.get 2
            local.get 1
            i32.load offset=40
            i32.store offset=40
            local.get 2
            local.get 1
            i32.load offset=44
            i32.store offset=44
            local.get 2
            local.get 1
            i32.load offset=48
            i32.store offset=48
            local.get 2
            local.get 1
            i32.load offset=52
            i32.store offset=52
            local.get 2
            local.get 1
            i32.load offset=56
            i32.store offset=56
            local.get 2
            local.get 1
            i32.load offset=60
            i32.store offset=60
            local.get 1
            i32.const -64
            i32.sub
            local.set 1
            local.get 2
            i32.const -64
            i32.sub
            local.tee 2
            local.get 4
            i32.le_u
            br_if 0 (;@4;)
          end
        end
        local.get 0
        local.get 2
        i32.le_u
        br_if 1 (;@1;)
        loop  ;; label = @3
          local.get 2
          local.get 1
          i32.load
          i32.store
          local.get 1
          i32.const 4
          i32.add
          local.set 1
          local.get 2
          i32.const 4
          i32.add
          local.tee 2
          local.get 0
          i32.lt_u
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 3
      i32.const 4
      i32.lt_u
      if  ;; label = @2
        local.get 0
        local.set 2
        br 1 (;@1;)
      end
      local.get 2
      i32.const 4
      i32.lt_u
      if  ;; label = @2
        local.get 0
        local.set 2
        br 1 (;@1;)
      end
      local.get 3
      i32.const 4
      i32.sub
      local.set 4
      local.get 0
      local.set 2
      loop  ;; label = @2
        local.get 2
        local.get 1
        i32.load8_u
        i32.store8
        local.get 2
        local.get 1
        i32.load8_u offset=1
        i32.store8 offset=1
        local.get 2
        local.get 1
        i32.load8_u offset=2
        i32.store8 offset=2
        local.get 2
        local.get 1
        i32.load8_u offset=3
        i32.store8 offset=3
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 2
        i32.const 4
        i32.add
        local.tee 2
        local.get 4
        i32.le_u
        br_if 0 (;@2;)
      end
    end
    local.get 2
    local.get 3
    i32.lt_u
    if  ;; label = @1
      loop  ;; label = @2
        local.get 2
        local.get 1
        i32.load8_u
        i32.store8
        local.get 1
        i32.const 1
        i32.add
        local.set 1
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 1064
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_1064 (type 52) (param f32) (result f32)
    (local f64 f64 i32 i64)
    block (result f32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.reinterpret_f32
        i32.const 20
        i32.shr_u
        i32.const 2047
        i32.and
        local.tee 3
        i32.const 1072
        i32.lt_u
        br_if 0 (;@2;)
        f32.const 0x0p+0 (;=0;)
        local.get 0
        f32.const -inf (;=-inf;)
        f32.eq
        br_if 1 (;@1;)
        drop
        local.get 3
        i32.const 2040
        i32.ge_u
        if  ;; label = @3
          local.get 0
          local.get 0
          f32.add
          return
        end
        local.get 0
        f32.const 0x0p+0 (;=0;)
        f32.gt
        if  ;; label = @3
          global.get 0
          i32.const 16
          i32.sub
          local.tee 3
          f32.const 0x1p+97 (;=1.58456e+29;)
          f32.store offset=12
          local.get 3
          f32.load offset=12
          f32.const 0x1p+97 (;=1.58456e+29;)
          f32.mul
          return
        end
        local.get 0
        f32.const -0x1.2cp+7 (;=-150;)
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        global.get 0
        i32.const 16
        i32.sub
        local.tee 3
        f32.const 0x1p-95 (;=2.52435e-29;)
        f32.store offset=12
        local.get 3
        f32.load offset=12
        f32.const 0x1p-95 (;=2.52435e-29;)
        f32.mul
        return
      end
      i32.const 879520
      f64.load
      local.get 0
      f64.promote_f32
      local.tee 1
      local.get 1
      i32.const 879512
      f64.load
      local.tee 1
      f64.add
      local.tee 2
      local.get 1
      f64.sub
      f64.sub
      local.tee 1
      f64.mul
      i32.const 879528
      f64.load
      f64.add
      local.get 1
      local.get 1
      f64.mul
      f64.mul
      i32.const 879536
      f64.load
      local.get 1
      f64.mul
      f64.const 0x1p+0 (;=1;)
      f64.add
      f64.add
      local.get 2
      i64.reinterpret_f64
      local.tee 4
      i64.const 47
      i64.shl
      local.get 4
      i32.wrap_i64
      i32.const 31
      i32.and
      i32.const 3
      i32.shl
      i64.load offset=879256
      i64.add
      f64.reinterpret_i64
      f64.mul
      f32.demote_f64
    end)
  ;; Function 1065
  ;; Public source: GrGLGpu::bindBuffer(GrGpuBufferType, GrBuffer const*) | src/gpu/ganesh/gl/GrGLGpu.cpp | match: exact
  (func $fn_1065 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=12
    local.tee 3
    if  ;; label = @1
      local.get 0
      local.get 3
      local.get 0
      i32.load
      i32.load offset=152
      call_indirect (type 2)
      local.get 0
      i32.const 0
      i32.store offset=12
    end
    block  ;; label = @1
      local.get 1
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=72
      local.tee 3
      i32.load offset=84
      i32.load8_u offset=168
      i32.const 8
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=188
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.load offset=184
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 3
      i32.load offset=4
      local.tee 3
      i32.const 252
      i32.add
      i32.const 0
      local.get 3
      i32.load offset=248
      call_indirect (type 2)
      local.get 0
      i32.const 0
      i32.store offset=184
      local.get 0
      i32.const 1
      i32.store8 offset=188
    end
    local.get 0
    local.get 1
    i32.const 12
    i32.mul
    i32.add
    local.set 1
    block  ;; label = @1
      local.get 2
      local.get 2
      i32.load
      i32.load offset=20
      call_indirect (type 1)
      if  ;; label = @2
        local.get 1
        i32.load8_u offset=672
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=72
        i32.load offset=4
        local.tee 0
        i32.const 112
        i32.add
        local.get 1
        i32.load offset=664
        i32.const 0
        local.get 0
        i32.load offset=108
        call_indirect (type 4)
        local.get 1
        i32.const 0
        i32.store offset=668
        local.get 1
        i32.const 1
        i32.store8 offset=672
        local.get 1
        i32.load offset=664
        return
      end
      local.get 2
      i32.const 16
      i32.sub
      local.tee 3
      i32.load
      local.get 1
      i32.load offset=668
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 0
      i32.const 112
      i32.add
      local.get 1
      i32.load offset=664
      local.get 2
      i32.load offset=24
      local.get 0
      i32.load offset=108
      call_indirect (type 4)
      local.get 1
      i32.const 0
      i32.store8 offset=672
      local.get 1
      local.get 3
      i32.load
      i32.store offset=668
    end
    local.get 1
    i32.load offset=664)
  ;; Function 1066
  ;; Public source: SkTDStorage::removeShuffle(int) | src/core/SkTDArray.cpp | match: exact
  ;; Direct call path from pencil_path_contains
  (func $via_path_contains_1066 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    i32.load offset=12
    local.tee 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      block  ;; label = @2
        local.get 1
        local.get 2
        i32.const 1
        i32.sub
        local.tee 3
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=4
        local.tee 6
        local.get 1
        local.get 4
        i32.mul
        i32.add
        local.get 6
        local.get 3
        local.get 4
        i32.mul
        i32.add
        local.get 4
        memory.copy
      end
      local.get 0
      i32.load offset=8
      local.get 3
      i32.lt_s
      if  ;; label = @2
        i32.const 2147483647
        local.set 1
        local.get 2
        i32.const 2147483643
        i32.le_u
        if  ;; label = @3
          i32.const 2147483647
          local.get 2
          i32.const 3
          i32.add
          i32.const 2
          i32.shr_u
          i32.const 4
          i32.add
          local.tee 1
          local.get 3
          i32.add
          i32.const -2147483648
          local.get 2
          i32.sub
          local.get 1
          i32.le_u
          select
          local.set 1
        end
        local.get 0
        local.get 1
        i32.const 15
        i32.add
        i32.const -16
        i32.and
        local.get 1
        local.get 0
        i32.load
        local.tee 1
        i32.const 1
        i32.eq
        select
        local.tee 2
        i32.store offset=8
        local.get 1
        i64.extend_i32_u
        local.get 2
        i64.extend_i32_u
        i64.mul
        i64.const 32
        i64.shr_u
        i64.const 0
        i64.ne
        if  ;; label = @3
          call $fn_2176
        end
        local.get 0
        local.get 0
        i32.load offset=4
        local.get 1
        local.get 2
        i32.mul
        call $fn_588
        i32.store offset=4
      end
      local.get 0
      local.get 3
      i32.store offset=12
      local.get 5
      i32.const 16
      i32.add
      global.set 0
      return
    end
    call $fn_3695
    unreachable)
  ;; Function 1067
  (func $fn_1067 (type 2) (param i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 1
      i32.load offset=24
      local.tee 2
      br_if 0 (;@1;)
      i32.const 32
      call $allocate_or_abort_207
      local.tee 2
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=8
      local.get 2
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16 align=8
      local.get 2
      i32.const 1
      i32.store
      local.get 2
      i32.const 4
      i32.add
      i32.const 0
      i32.const 0
      i32.const 1024
      call $fn_375
      drop
      local.get 2
      i32.const 20
      i32.add
      i32.const 1024
      call $fn_2803
      drop
      local.get 1
      i32.load offset=24
      local.set 3
      local.get 1
      local.get 2
      i32.store offset=24
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 3
        i32.const 20
        i32.add
        call $fn_438
        drop
        local.get 3
        i32.const 4
        i32.add
        call $fn_280
        drop
        local.get 3
        call $free
      end
      local.get 1
      i32.load offset=24
      local.tee 2
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store
      return
    end
    local.get 2
    i32.const 1
    i32.atomic.rmw.add
    drop
    local.get 0
    local.get 2
    i32.store)
  ;; Function 1068
  ;; Public source: skgpu::ganesh::SurfaceContext::readPixels(GrDirectContext*, GrPixmap, SkIPoint) | src/gpu/ganesh/SurfaceContext.cpp | match: likely
  (func $fn_1068 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64)
    global.get 0
    i32.const 656
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 5
      local.get 5
      i32.load
      i32.load offset=32
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      i32.load offset=16
      local.tee 5
      i32.load8_u offset=64
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 5
        i32.const 48
        i32.add
        local.get 4
        i32.const 504
        i32.add
        i32.const 35070
        call $fn_236
        local.tee 5
        call $fn_352
        local.get 5
        call $fn_209
        drop
      end
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=8
      i32.load offset=116
      local.get 0
      i32.load offset=4
      i32.load offset=8
      i32.load offset=116
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=16
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 5
            i32.const 37
            i32.lt_u
            if  ;; label = @5
              local.get 2
              i32.load offset=4
              local.get 5
              i32.const 2
              i32.shl
              i32.const 873036
              i32.add
              i32.load
              i32.rem_u
              br_if 4 (;@1;)
              local.get 4
              local.get 0
              i32.load offset=8
              i64.load offset=120
              local.tee 18
              i64.store offset=80
              local.get 4
              local.get 18
              i64.store offset=640
              local.get 4
              i32.const 504
              i32.add
              local.get 2
              local.get 4
              i32.const 80
              i32.add
              local.get 3
              call $fn_6152
              local.get 2
              local.get 4
              i64.load offset=504
              i64.store align=4
              local.get 2
              i32.const 8
              i32.add
              local.tee 10
              local.get 4
              i32.const 512
              i32.add
              local.tee 6
              call $fn_1422
              local.get 4
              i32.load offset=536
              local.set 9
              local.get 4
              i32.const 0
              i32.store offset=536
              local.get 2
              i32.load offset=32
              local.set 5
              local.get 2
              local.get 9
              i32.store offset=32
              block  ;; label = @6
                local.get 5
                i32.eqz
                br_if 0 (;@6;)
                local.get 5
                i32.const -1
                i32.atomic.rmw.add
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 5
                  i32.load offset=4
                  local.tee 9
                  if  ;; label = @8
                    local.get 5
                    i32.load offset=12
                    local.get 5
                    i32.load offset=8
                    local.get 9
                    call_indirect (type 2)
                  end
                  local.get 5
                  call $free
                end
                local.get 4
                i32.load offset=536
                local.tee 5
                i32.eqz
                br_if 0 (;@6;)
                local.get 5
                i32.const -1
                i32.atomic.rmw.add
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 5
                i32.load offset=4
                local.tee 9
                if  ;; label = @7
                  local.get 5
                  i32.load offset=12
                  local.get 5
                  i32.load offset=8
                  local.get 9
                  call_indirect (type 2)
                end
                local.get 5
                call $free
              end
              local.get 6
              call $fn_251
              local.get 2
              i32.load
              i32.eqz
              br_if 4 (;@1;)
              local.get 0
              i32.load offset=32
              i32.eqz
              local.get 2
              i32.load offset=20
              i32.const 0
              i32.ne
              i32.eq
              br_if 4 (;@1;)
              local.get 0
              i32.const 8
              i32.add
              i32.load
              local.tee 9
              if  ;; label = @6
                local.get 9
                i32.const 1
                i32.atomic.rmw.add offset=4
                drop
              end
              local.get 9
              i32.load8_u offset=12
              i32.const 8
              i32.and
              br_if 3 (;@2;)
              local.get 9
              local.get 1
              i32.load offset=68
              local.get 9
              i32.load
              i32.load offset=8
              call_indirect (type 3)
              i32.eqz
              br_if 3 (;@2;)
              local.get 9
              i32.load offset=8
              local.set 11
              local.get 4
              i32.const 504
              i32.add
              local.get 0
              i32.const 20
              i32.add
              local.tee 12
              local.tee 5
              i32.load
              local.get 5
              i32.load offset=12
              local.get 10
              i32.load
              local.get 10
              i32.load offset=12
              call $fn_428
              local.tee 5
              i32.load8_u
              local.set 14
              block (result i32)  ;; label = @6
                i32.const 1
                local.get 5
                i32.load8_u offset=1
                i32.const 1
                i32.and
                br_if 0 (;@6;)
                drop
                i32.const 1
                local.get 5
                i32.load8_u offset=3
                i32.const 1
                i32.and
                br_if 0 (;@6;)
                drop
                local.get 5
                i32.load8_u offset=5
              end
              local.set 15
              local.get 5
              i32.load8_u offset=6
              local.set 17
              local.get 1
              i32.load offset=8
              i32.load offset=120
              local.set 6
              local.get 4
              i32.const 504
              i32.add
              local.tee 5
              local.get 11
              local.get 11
              i32.load
              i32.load offset=44
              call_indirect (type 2)
              local.get 5
              i32.load8_u offset=96
              i32.const 1
              i32.eq
              if (result i32)  ;; label = @6
                local.get 5
                local.get 5
                i32.load
                i32.load offset=8
                call_indirect (type 1)
              else
                i32.const 0
              end
              i32.const 0
              i32.ne
              local.set 13
              local.get 5
              i32.load8_u offset=80
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 5
                local.get 5
                i32.load
                i32.load
                call_indirect (type 1)
                drop
              end
              local.get 5
              i32.const 0
              i32.store8 offset=80
              local.get 5
              local.get 6
              i32.const 5
              i32.const 1
              call $fn_553
              block  ;; label = @6
                local.get 14
                i32.const 1
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                local.get 15
                i32.const 1
                i32.and
                br_if 0 (;@6;)
                block  ;; label = @7
                  local.get 2
                  i32.load offset=16
                  i32.const 5
                  i32.sub
                  br_table 0 (;@7;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 0 (;@7;) 1 (;@6;)
                end
                local.get 0
                i32.load offset=28
                local.set 5
                local.get 9
                local.get 9
                i32.load
                i32.load offset=12
                call_indirect (type 1)
                i32.eqz
                br_if 0 (;@6;)
                block  ;; label = @7
                  local.get 5
                  i32.const 5
                  i32.sub
                  br_table 0 (;@7;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 0 (;@7;) 1 (;@6;)
                end
                local.get 4
                i32.load8_u offset=600
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 1
                i32.load8_u offset=76
                i32.eqz
                if  ;; label = @7
                  local.get 4
                  i64.const 0
                  i64.store offset=496 align=4
                  local.get 4
                  local.get 1
                  i32.store offset=136
                  local.get 4
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=408 align=8
                  local.get 4
                  i64.const 0
                  i64.store offset=72
                  local.get 4
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=392 align=8
                  local.get 4
                  i32.const 176
                  i32.add
                  local.get 4
                  i32.const 136
                  i32.add
                  local.get 4
                  i32.const 72
                  i32.add
                  local.get 4
                  i32.const 392
                  i32.add
                  call $fn_1264
                  local.get 4
                  i32.load8_u offset=176
                  i32.const 1
                  i32.ne
                  br_if 4 (;@3;)
                end
                local.get 4
                local.get 1
                i32.store offset=392
                local.get 4
                i32.const 392
                i32.add
                call $fn_6155
                local.set 8
              end
              local.get 0
              i32.load offset=4
              local.tee 5
              local.get 5
              i32.load
              i32.load offset=32
              call_indirect (type 1)
              if  ;; label = @6
                br 3 (;@3;)
              end
              local.get 6
              local.get 11
              local.get 6
              i32.load
              i32.load offset=40
              call_indirect (type 3)
              local.tee 5
              i32.const 2
              i32.eq
              br_if 2 (;@3;)
              local.get 0
              i32.const 32
              i32.add
              local.set 16
              block  ;; label = @6
                block  ;; label = @7
                  local.get 8
                  i32.const -1
                  i32.xor
                  local.get 5
                  i32.const 1
                  i32.ne
                  i32.and
                  i32.eqz
                  if  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 0
                        i32.load offset=8
                        local.tee 5
                        if (result i32)  ;; label = @11
                          local.get 5
                          local.get 5
                          i32.load
                          i32.load offset=12
                          call_indirect (type 1)
                        else
                          i32.const 0
                        end
                        if  ;; label = @11
                          i32.const 5
                          local.set 7
                          local.get 8
                          local.get 13
                          i32.or
                          i32.eqz
                          if  ;; label = @12
                            local.get 4
                            i32.const 392
                            i32.add
                            local.tee 5
                            local.get 6
                            local.get 0
                            i32.load offset=28
                            local.tee 7
                            i32.const 1
                            call $fn_553
                            local.get 7
                            i32.const 5
                            local.get 4
                            i32.load8_u offset=488
                            select
                            local.set 7
                            local.get 5
                            i32.load8_u offset=80
                            i32.const 1
                            i32.eq
                            if  ;; label = @13
                              local.get 5
                              local.get 5
                              i32.load
                              i32.load
                              call_indirect (type 1)
                              drop
                            end
                            local.get 5
                            i32.const 0
                            i32.store8 offset=80
                          end
                          local.get 2
                          i32.const 20
                          i32.add
                          local.get 16
                          local.get 8
                          select
                          i32.load
                          local.set 6
                          local.get 12
                          i32.load
                          local.tee 5
                          if  ;; label = @12
                            local.get 5
                            i32.const 1
                            i32.atomic.rmw.add
                            drop
                          end
                          local.get 4
                          i32.const 388
                          i32.add
                          local.tee 11
                          local.get 5
                          i32.store
                          local.get 4
                          local.get 2
                          i64.load offset=24 align=4
                          i64.store offset=392
                          local.get 4
                          i32.const 136
                          i32.add
                          local.get 7
                          local.get 6
                          local.get 11
                          local.get 4
                          i32.const 392
                          i32.add
                          call $fn_938
                          local.set 5
                          block  ;; label = @12
                            local.get 4
                            i32.load offset=388
                            local.tee 7
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 7
                            i32.const -1
                            i32.atomic.rmw.add
                            i32.const 1
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 7
                            call $free
                          end
                          local.get 4
                          local.get 1
                          i32.store offset=392
                          local.get 4
                          i32.const 364
                          i32.add
                          local.get 5
                          call $fn_347
                          local.set 11
                          local.get 4
                          i32.const 25
                          i32.store offset=360
                          local.get 4
                          i32.const 35097
                          i32.store offset=356
                          local.get 4
                          local.get 4
                          i64.load offset=356 align=4
                          i64.store offset=40
                          i32.const 0
                          local.set 7
                          local.get 4
                          i32.const 392
                          i32.add
                          local.get 11
                          local.get 4
                          i32.const 40
                          i32.add
                          i32.const 0
                          i32.const 0
                          i32.const 0
                          call $fn_1832
                          local.set 6
                          local.get 11
                          call $fn_251
                          local.get 6
                          i32.eqz
                          br_if 5 (;@6;)
                          block  ;; label = @12
                            local.get 8
                            if  ;; label = @13
                              local.get 4
                              local.get 1
                              i32.store offset=392
                              local.get 0
                              i32.load offset=8
                              local.tee 8
                              if  ;; label = @14
                                local.get 8
                                i32.const 1
                                i32.atomic.rmw.add offset=4
                                drop
                              end
                              local.get 4
                              local.get 8
                              i32.store offset=344
                              local.get 4
                              local.get 0
                              i32.load16_u offset=16
                              i32.store16 offset=352
                              local.get 4
                              local.get 0
                              i32.load offset=12
                              i32.store offset=348
                              local.get 4
                              i32.const 344
                              i32.add
                              local.get 0
                              i32.load offset=32
                              i32.const 908636
                              i32.const 0
                              call $fn_535
                              call $fn_3728
                              local.set 0
                              block  ;; label = @14
                                local.get 4
                                i32.load offset=344
                                local.tee 8
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 8
                                i32.const -1
                                i32.atomic.rmw.add offset=4
                                i32.const 1
                                i32.ne
                                br_if 0 (;@14;)
                                local.get 8
                                local.get 8
                                i32.load
                                i32.load offset=4
                                call_indirect (type 0)
                              end
                              local.get 2
                              i32.load offset=16
                              i32.const 9
                              i32.ne
                              br_if 1 (;@12;)
                              local.get 4
                              i32.const 12306
                              i32.store16 offset=392
                              local.get 0
                              local.get 4
                              i32.const 392
                              i32.add
                              local.tee 11
                              call $fn_2820
                              local.set 0
                              local.get 4
                              i32.const 320
                              i32.add
                              local.tee 8
                              local.get 10
                              i32.const 5
                              call $fn_1273
                              local.get 2
                              local.get 11
                              local.get 8
                              local.get 2
                              i32.load
                              local.get 2
                              i32.load offset=4
                              call $fn_3727
                              local.tee 11
                              call $fn_2749
                              local.get 11
                              call $fn_570
                              local.get 8
                              call $fn_251
                              br 1 (;@12;)
                            end
                            local.get 0
                            i32.load offset=8
                            local.tee 8
                            if  ;; label = @13
                              local.get 8
                              i32.const 1
                              i32.atomic.rmw.add offset=4
                              drop
                            end
                            local.get 4
                            local.get 8
                            i32.store offset=308
                            local.get 4
                            local.get 0
                            i32.load16_u offset=16
                            i32.store16 offset=316
                            local.get 4
                            local.get 0
                            i32.load offset=12
                            i32.store offset=312
                            local.get 4
                            i32.const 308
                            i32.add
                            local.get 0
                            i32.load offset=32
                            i32.const 908636
                            i32.const 0
                            call $fn_535
                            local.set 0
                            local.get 4
                            i32.load offset=308
                            local.tee 8
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 8
                            i32.const -1
                            i32.atomic.rmw.add offset=4
                            i32.const 1
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 8
                            local.get 8
                            i32.load
                            i32.load offset=4
                            call_indirect (type 0)
                          end
                          local.get 0
                          i32.eqz
                          br_if 4 (;@7;)
                          local.get 2
                          i64.load offset=24 align=4
                          local.set 18
                          local.get 4
                          local.get 3
                          i64.load align=4
                          local.tee 19
                          i64.store32 offset=392
                          local.get 4
                          local.get 19
                          i64.const 32
                          i64.shr_u
                          i64.store32 offset=396
                          local.get 4
                          i64.const -2147483647
                          i64.const 2147483647
                          local.get 18
                          i64.const 32
                          i64.shr_s
                          local.get 19
                          i64.const 32
                          i64.shr_s
                          i64.add
                          local.tee 20
                          local.get 20
                          i64.const 2147483647
                          i64.ge_s
                          select
                          local.tee 20
                          local.get 20
                          i64.const -2147483647
                          i64.le_s
                          select
                          i64.store32 offset=404
                          local.get 4
                          i64.const -2147483647
                          i64.const 2147483647
                          local.get 18
                          i64.extend32_s
                          local.get 19
                          i64.extend32_s
                          i64.add
                          local.tee 19
                          local.get 19
                          i64.const 2147483647
                          i64.ge_s
                          select
                          local.tee 19
                          local.get 19
                          i64.const -2147483647
                          i64.le_s
                          select
                          i64.store32 offset=400
                          local.get 4
                          local.get 18
                          i64.const 32
                          i64.shr_u
                          i64.store32 offset=188
                          local.get 4
                          local.get 18
                          i64.store32 offset=184
                          local.get 4
                          i64.const 0
                          i64.store offset=176 align=4
                          local.get 6
                          local.get 4
                          i32.const 392
                          i32.add
                          local.get 4
                          i32.const 176
                          i32.add
                          local.get 0
                          call $fn_6151
                          local.get 3
                          i64.const 0
                          i64.store align=4
                          local.get 5
                          call $fn_251
                          br 1 (;@10;)
                        end
                        local.get 4
                        i32.const 136
                        i32.add
                        local.get 0
                        i32.load offset=4
                        i32.load offset=8
                        i32.load offset=120
                        local.tee 7
                        local.get 0
                        i32.load offset=8
                        local.tee 5
                        if (result i32)  ;; label = @11
                          local.get 5
                          local.get 5
                          i32.load
                          i32.load offset=20
                          call_indirect (type 1)
                        else
                          i32.const 0
                        end
                        local.get 0
                        i32.load offset=28
                        local.get 7
                        i32.load
                        i32.load offset=48
                        call_indirect (type 6)
                        block  ;; label = @11
                          local.get 4
                          i32.load8_u offset=137
                          i32.const 1
                          i32.eq
                          if  ;; label = @12
                            local.get 0
                            i32.load offset=4
                            local.set 5
                            local.get 4
                            local.get 9
                            i32.store offset=304
                            local.get 0
                            i32.load offset=12
                            local.set 7
                            local.get 4
                            i32.const 41
                            i32.store offset=300
                            local.get 4
                            i32.const 68567
                            i32.store offset=296
                            local.get 4
                            local.get 4
                            i64.load offset=296 align=4
                            i64.store offset=8
                            local.get 4
                            i32.const 392
                            i32.add
                            local.get 5
                            local.get 4
                            i32.const 304
                            i32.add
                            local.get 7
                            i32.const 0
                            i32.const 1
                            local.get 4
                            i32.const 8
                            i32.add
                            i32.const 0
                            call $fn_2170
                            local.get 4
                            i32.load offset=392
                            local.set 7
                            local.get 4
                            i32.const 0
                            i32.store offset=392
                            local.get 4
                            i32.load offset=304
                            local.tee 5
                            i32.eqz
                            br_if 1 (;@11;)
                            local.get 5
                            i32.const -1
                            i32.atomic.rmw.add offset=4
                            i32.const 1
                            i32.ne
                            br_if 1 (;@11;)
                            local.get 5
                            local.get 5
                            i32.load
                            i32.load offset=4
                            call_indirect (type 0)
                            br 1 (;@11;)
                          end
                          local.get 2
                          i64.load offset=24 align=4
                          local.set 19
                          local.get 3
                          i64.load align=4
                          local.set 18
                          local.get 0
                          i32.load offset=4
                          local.set 5
                          local.get 4
                          local.get 9
                          i32.store offset=292
                          local.get 0
                          i32.load offset=12
                          local.set 7
                          local.get 4
                          i64.const -2147483647
                          i64.const 2147483647
                          local.get 19
                          i64.extend32_s
                          local.get 18
                          i64.extend32_s
                          i64.add
                          local.tee 20
                          local.get 20
                          i64.const 2147483647
                          i64.ge_s
                          select
                          local.tee 20
                          local.get 20
                          i64.const -2147483647
                          i64.le_s
                          select
                          i64.store32 offset=284
                          local.get 4
                          i64.const -2147483647
                          i64.const 2147483647
                          local.get 19
                          i64.const 32
                          i64.shr_s
                          local.get 18
                          i64.const 32
                          i64.shr_s
                          i64.add
                          local.tee 19
                          local.get 19
                          i64.const 2147483647
                          i64.ge_s
                          select
                          local.tee 19
                          local.get 19
                          i64.const -2147483647
                          i64.le_s
                          select
                          i64.store32 offset=288
                          local.get 4
                          local.get 4
                          i64.load offset=284 align=4
                          i64.store offset=32
                          local.get 4
                          i32.const 25
                          i32.store offset=272
                          local.get 4
                          i32.const 35097
                          i32.store offset=268
                          local.get 4
                          local.get 18
                          i64.store offset=276 align=4
                          local.get 4
                          local.get 18
                          i64.store offset=24
                          local.get 4
                          local.get 4
                          i64.load offset=268 align=4
                          i64.store offset=16
                          local.get 4
                          i32.const 392
                          i32.add
                          local.get 5
                          local.get 4
                          i32.const 292
                          i32.add
                          local.get 7
                          i32.const 0
                          local.get 4
                          i32.const 24
                          i32.add
                          i32.const 1
                          i32.const 1
                          local.get 4
                          i32.const 16
                          i32.add
                          local.get 4
                          i32.load8_u offset=136
                          i32.const 0
                          call $fn_2738
                          local.get 4
                          i32.load offset=392
                          local.set 7
                          local.get 4
                          i32.const 0
                          i32.store offset=392
                          block  ;; label = @12
                            local.get 4
                            i32.load offset=292
                            local.tee 5
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 5
                            i32.const -1
                            i32.atomic.rmw.add offset=4
                            i32.const 1
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 5
                            local.get 5
                            i32.load
                            i32.load offset=4
                            call_indirect (type 0)
                          end
                          local.get 3
                          i64.const 0
                          i64.store align=4
                        end
                        local.get 7
                        i32.eqz
                        br_if 1 (;@9;)
                        local.get 0
                        i32.load offset=12
                        local.set 5
                        local.get 4
                        local.get 0
                        i32.load16_u offset=16
                        i32.store16 offset=264
                        local.get 4
                        local.get 5
                        i32.store offset=260
                        local.get 4
                        local.get 7
                        i32.store offset=256
                        local.get 4
                        local.get 1
                        i32.store offset=392
                        local.get 4
                        i32.const 392
                        i32.add
                        local.get 4
                        i32.const 256
                        i32.add
                        local.get 12
                        call $fn_1590
                        local.set 6
                        block  ;; label = @11
                          local.get 4
                          i32.load offset=256
                          local.tee 0
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 0
                          i32.const -1
                          i32.atomic.rmw.add offset=4
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 0
                          local.get 0
                          i32.load
                          i32.load offset=4
                          call_indirect (type 0)
                        end
                        i32.const 0
                        local.set 9
                      end
                      local.get 4
                      local.get 2
                      i64.load align=4
                      i64.store offset=216
                      local.get 4
                      i32.const 224
                      i32.add
                      local.get 10
                      call $fn_347
                      drop
                      local.get 2
                      i32.load offset=32
                      local.tee 0
                      if  ;; label = @10
                        local.get 0
                        i32.const 1
                        i32.atomic.rmw.add
                        drop
                      end
                      local.get 4
                      local.get 0
                      i32.store offset=248
                      local.get 4
                      local.get 3
                      i64.load align=4
                      local.tee 18
                      i64.store
                      local.get 4
                      local.get 18
                      i64.store offset=208
                      local.get 6
                      local.get 1
                      local.get 4
                      i32.const 216
                      i32.add
                      local.tee 0
                      local.get 4
                      call $fn_1068
                      local.set 7
                      local.get 0
                      call $fn_570
                      local.get 6
                      local.get 6
                      i32.load
                      i32.load offset=4
                      call_indirect (type 0)
                      local.get 4
                      i32.const 504
                      i32.add
                      local.tee 0
                      i32.load8_u offset=80
                      i32.const 1
                      i32.eq
                      if  ;; label = @10
                        local.get 0
                        local.get 0
                        i32.load
                        i32.load
                        call_indirect (type 1)
                        drop
                      end
                      local.get 0
                      i32.const 0
                      i32.store8 offset=80
                      local.get 9
                      br_if 7 (;@2;)
                      br 8 (;@1;)
                    end
                    local.get 4
                    i32.const 504
                    i32.add
                    local.tee 0
                    i32.load8_u offset=80
                    i32.const 1
                    i32.eq
                    if  ;; label = @9
                      local.get 0
                      local.get 0
                      i32.load
                      i32.load
                      call_indirect (type 1)
                      drop
                    end
                    local.get 0
                    i32.const 0
                    i32.store8 offset=80
                    i32.const 0
                    local.set 7
                    br 7 (;@1;)
                  end
                  local.get 0
                  i32.load offset=12
                  local.set 13
                  local.get 4
                  i32.const 200
                  i32.add
                  local.get 6
                  local.get 0
                  i32.load offset=28
                  local.get 9
                  i32.const 16
                  i32.add
                  local.get 2
                  i32.load offset=16
                  call $fn_2226
                  local.get 6
                  i32.load8_u offset=20
                  i32.const 32
                  i32.and
                  i32.eqz
                  if  ;; label = @8
                    local.get 10
                    i32.load offset=8
                    local.tee 5
                    i32.const 37
                    i32.ge_u
                    if  ;; label = @9
                      unreachable
                    end
                    local.get 2
                    i32.load offset=4
                    local.get 10
                    i32.load offset=16
                    local.get 5
                    i32.const 2
                    i32.shl
                    i32.const 873876
                    i32.add
                    i32.load
                    i32.mul
                    i32.ne
                    local.set 7
                  end
                  i32.const 1
                  local.set 6
                  block  ;; label = @8
                    local.get 13
                    i32.const 1
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 14
                    local.get 17
                    i32.or
                    local.get 15
                    i32.or
                    i32.const 1
                    i32.and
                    br_if 0 (;@8;)
                    local.get 7
                    br_if 0 (;@8;)
                    local.get 2
                    i32.load offset=16
                    local.get 4
                    i32.load offset=200
                    i32.ne
                    local.set 6
                  end
                  local.get 4
                  i64.const 0
                  i64.store offset=392 align=4
                  local.get 4
                  i32.const 400
                  i32.add
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store align=4
                  i32.const 0
                  local.set 7
                  local.get 4
                  i32.const 0
                  i32.store offset=424
                  block (result i32)  ;; label = @8
                    local.get 6
                    i32.eqz
                    if  ;; label = @9
                      local.get 2
                      i32.load offset=4
                      local.set 8
                      i32.const 0
                      local.set 6
                      local.get 2
                      i32.load
                      br 1 (;@8;)
                    end
                    local.get 16
                    i32.load
                    local.set 6
                    local.get 4
                    i32.load offset=200
                    local.set 8
                    local.get 12
                    i32.load
                    local.tee 5
                    if  ;; label = @9
                      local.get 5
                      i32.const 1
                      i32.atomic.rmw.add
                      drop
                    end
                    local.get 4
                    i32.const 172
                    i32.add
                    local.tee 10
                    local.get 5
                    i32.store
                    local.get 4
                    local.get 2
                    i64.load offset=24 align=4
                    i64.store offset=136
                    local.get 4
                    i32.const 176
                    i32.add
                    local.get 8
                    local.get 6
                    local.get 10
                    local.get 4
                    i32.const 136
                    i32.add
                    call $fn_938
                    local.set 5
                    block  ;; label = @9
                      local.get 4
                      i32.load offset=172
                      local.tee 6
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 6
                      i32.const -1
                      i32.atomic.rmw.add
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 6
                      call $free
                    end
                    local.get 5
                    i32.load offset=8
                    local.tee 6
                    i32.const 37
                    i32.ge_u
                    if  ;; label = @9
                      unreachable
                    end
                    local.get 5
                    i64.load32_u offset=20
                    local.get 5
                    i32.load offset=16
                    local.get 6
                    i32.const 2
                    i32.shl
                    i32.const 873876
                    i32.add
                    i32.load
                    i32.mul
                    local.tee 8
                    i64.extend_i32_u
                    i64.mul
                    local.tee 18
                    i64.const 32
                    i64.shr_u
                    i32.wrap_i64
                    br_if 4 (;@4;)
                    local.get 18
                    i32.wrap_i64
                    local.tee 10
                    call $allocate_or_abort_207
                    local.set 6
                    local.get 10
                    if  ;; label = @9
                      local.get 6
                      i32.const 0
                      local.get 10
                      memory.fill
                    end
                    local.get 4
                    i32.const 392
                    i32.add
                    local.get 4
                    i32.const 136
                    i32.add
                    local.get 4
                    i32.const 112
                    i32.add
                    local.get 5
                    call $fn_347
                    local.tee 10
                    local.get 6
                    local.get 8
                    call $fn_3727
                    local.tee 12
                    call $fn_2749
                    local.get 12
                    call $fn_570
                    local.get 10
                    call $fn_251
                    local.get 3
                    block (result i32)  ;; label = @9
                      local.get 13
                      i32.const 1
                      i32.eq
                      if  ;; label = @10
                        local.get 11
                        i32.load offset=144
                        local.get 3
                        i32.load offset=4
                        local.get 2
                        i32.load offset=28
                        i32.add
                        i32.sub
                        br 1 (;@9;)
                      end
                      local.get 3
                      i32.load offset=4
                    end
                    i32.store offset=4
                    local.get 5
                    call $fn_251
                    local.get 6
                  end
                  local.set 14
                  local.get 4
                  local.get 1
                  i32.store offset=104
                  local.get 4
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=152 align=8
                  local.get 4
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=136 align=8
                  local.get 4
                  local.get 9
                  i32.store offset=652
                  local.get 4
                  local.get 4
                  i32.const 652
                  i32.add
                  i32.store offset=176
                  local.get 4
                  i32.const 1
                  i32.store offset=180
                  local.get 4
                  local.get 4
                  i64.load offset=176 align=4
                  i64.store offset=64
                  local.get 4
                  i32.const 110
                  i32.add
                  local.get 4
                  i32.const 104
                  i32.add
                  local.get 4
                  i32.const -64
                  i32.sub
                  local.get 4
                  i32.const 136
                  i32.add
                  local.tee 5
                  call $fn_1264
                  block  ;; label = @8
                    local.get 4
                    i32.load8_u offset=110
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 4
                    i64.const 0
                    i64.store offset=144
                    local.get 4
                    i32.const 0
                    i32.store16 offset=136
                    local.get 1
                    local.get 5
                    call $fn_3741
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 1
                    i32.load offset=60
                    local.set 1
                    local.get 4
                    i64.const -2147483647
                    i64.const 2147483647
                    local.get 2
                    i64.load offset=24 align=4
                    local.tee 19
                    i64.extend32_s
                    local.get 3
                    i64.load align=4
                    local.tee 18
                    i64.extend32_s
                    i64.add
                    local.tee 20
                    local.get 20
                    i64.const 2147483647
                    i64.ge_s
                    select
                    local.tee 20
                    local.get 20
                    i64.const -2147483647
                    i64.le_s
                    select
                    i64.store32 offset=96
                    local.get 4
                    local.get 18
                    i64.store offset=88 align=4
                    local.get 4
                    i64.const -2147483647
                    i64.const 2147483647
                    local.get 19
                    i64.const 32
                    i64.shr_s
                    local.get 18
                    i64.const 32
                    i64.shr_s
                    i64.add
                    local.tee 19
                    local.get 19
                    i64.const 2147483647
                    i64.ge_s
                    select
                    local.tee 19
                    local.get 19
                    i64.const -2147483647
                    i64.le_s
                    select
                    i64.store32 offset=100
                    local.get 0
                    i32.load offset=28
                    local.set 15
                    local.get 4
                    local.get 4
                    i64.load offset=96 align=4
                    i64.store offset=56
                    local.get 4
                    local.get 18
                    i64.store offset=48
                    block (result i32)  ;; label = @9
                      local.get 1
                      local.set 0
                      local.get 4
                      i32.load offset=200
                      local.set 1
                      i32.const 0
                      local.set 5
                      global.get 0
                      i32.const 16
                      i32.sub
                      local.tee 3
                      global.set 0
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 4
                          i32.load offset=56
                          local.tee 10
                          i64.extend_i32_s
                          local.get 4
                          i32.load offset=48
                          local.tee 12
                          i64.extend_i32_s
                          i64.sub
                          local.tee 18
                          i64.const 0
                          i64.le_s
                          br_if 0 (;@11;)
                          local.get 4
                          i32.load offset=60
                          local.tee 16
                          i64.extend_i32_s
                          local.get 4
                          i32.load offset=52
                          local.tee 17
                          i64.extend_i32_s
                          i64.sub
                          local.tee 19
                          i64.const 0
                          i64.le_s
                          br_if 0 (;@11;)
                          local.get 18
                          local.get 19
                          i64.or
                          i64.const 2147483647
                          i64.gt_u
                          br_if 0 (;@11;)
                          local.get 10
                          local.get 11
                          i64.load offset=140 align=4
                          local.tee 18
                          i32.wrap_i64
                          i32.gt_s
                          br_if 0 (;@11;)
                          local.get 12
                          local.get 17
                          i32.or
                          i32.const 0
                          i32.lt_s
                          br_if 0 (;@11;)
                          local.get 18
                          i64.const 32
                          i64.shr_s
                          local.tee 19
                          i64.const 0
                          i64.le_s
                          br_if 0 (;@11;)
                          local.get 18
                          i64.extend32_s
                          local.tee 20
                          i64.const 0
                          i64.le_s
                          br_if 0 (;@11;)
                          local.get 19
                          local.get 20
                          i64.or
                          i64.const 2147483647
                          i64.gt_u
                          br_if 0 (;@11;)
                          local.get 16
                          local.get 18
                          i64.const 32
                          i64.shr_u
                          i32.wrap_i64
                          i32.gt_s
                          br_if 0 (;@11;)
                          local.get 1
                          i32.const 37
                          i32.ge_u
                          br_if 1 (;@10;)
                          local.get 1
                          i32.const 2
                          i32.shl
                          i32.const 858264
                          i32.add
                          i32.load
                          local.get 10
                          local.get 12
                          i32.sub
                          i32.mul
                          local.set 10
                          block  ;; label = @12
                            local.get 0
                            i32.load offset=8
                            i32.load8_u offset=20
                            i32.const 32
                            i32.and
                            i32.eqz
                            if  ;; label = @13
                              local.get 8
                              local.get 10
                              i32.eq
                              br_if 1 (;@12;)
                              br 2 (;@11;)
                            end
                            local.get 8
                            local.get 10
                            i32.lt_u
                            br_if 1 (;@11;)
                            local.get 8
                            local.get 1
                            i32.const 2
                            i32.shl
                            i32.const 858116
                            i32.add
                            i32.load
                            i32.rem_u
                            br_if 1 (;@11;)
                          end
                          local.get 0
                          i32.load offset=12
                          local.tee 5
                          if  ;; label = @12
                            local.get 0
                            local.get 5
                            local.get 0
                            i32.load
                            i32.load offset=152
                            call_indirect (type 2)
                            local.get 0
                            i32.const 0
                            i32.store offset=12
                          end
                          local.get 0
                          i32.load
                          i32.load offset=192
                          local.set 5
                          local.get 3
                          local.get 4
                          v128.load offset=48 align=4
                          v128.store align=8
                          local.get 0
                          local.get 11
                          local.get 3
                          local.get 15
                          local.get 1
                          local.get 14
                          local.get 8
                          local.get 5
                          call_indirect (type 17)
                          local.set 5
                        end
                        local.get 3
                        i32.const 16
                        i32.add
                        global.set 0
                        local.get 5
                        br 1 (;@9;)
                      end
                      unreachable
                    end
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 4
                    i32.load offset=392
                    i32.eqz
                    if  ;; label = @9
                      i32.const 1
                      local.set 7
                      br 1 (;@8;)
                    end
                    local.get 2
                    local.get 4
                    i32.const 136
                    i32.add
                    local.get 4
                    i32.const 392
                    i32.add
                    call $fn_3866
                    local.tee 0
                    local.get 13
                    i32.const 1
                    i32.eq
                    call $fn_1421
                    local.set 7
                    local.get 0
                    call $fn_570
                  end
                  local.get 4
                  i32.const 392
                  i32.add
                  call $fn_570
                  local.get 6
                  i32.eqz
                  br_if 4 (;@3;)
                  local.get 6
                  call $free
                  br 4 (;@3;)
                end
                local.get 6
                local.get 6
                i32.load
                i32.load offset=4
                call_indirect (type 0)
              end
              local.get 5
              call $fn_251
              br 2 (;@3;)
            end
            unreachable
          end
          local.get 5
          call $fn_251
          local.get 4
          i32.const 392
          i32.add
          call $fn_570
        end
        local.get 4
        i32.const 504
        i32.add
        local.tee 0
        i32.load8_u offset=80
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          i32.load
          call_indirect (type 1)
          drop
        end
        local.get 0
        i32.const 0
        i32.store8 offset=80
      end
      local.get 9
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 9
      local.get 9
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 4
    i32.const 656
    i32.add
    global.set 0
    local.get 7)
  ;; Function 1069
  ;; Public source: GrAAConvexTessellator::Ring::computeBisectors(GrAAConvexTessellator const&) | src/gpu/ganesh/geometry/GrAAConvexTessellator.cpp | match: exact
  (func $fn_1069 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 f32 f32)
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 2
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 2
        i32.const 1
        i32.sub
        local.set 3
        loop  ;; label = @3
          local.get 3
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 2
          local.get 3
          i32.le_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=4
          local.tee 2
          local.get 3
          i32.const 24
          i32.mul
          local.tee 7
          i32.add
          local.tee 5
          f32.load
          local.set 9
          local.get 2
          local.get 4
          i32.const 24
          i32.mul
          local.tee 6
          i32.add
          local.tee 2
          local.get 2
          f32.load offset=4
          local.get 5
          f32.load offset=4
          f32.add
          f32.store offset=12
          local.get 2
          local.get 9
          local.get 2
          f32.load
          f32.add
          f32.store offset=8
          local.get 4
          local.get 0
          i32.load offset=12
          i32.ge_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=4
          local.get 6
          i32.add
          i32.const 8
          i32.add
          call $fn_412
          local.set 5
          local.get 0
          i32.load offset=12
          local.set 2
          block  ;; label = @4
            local.get 5
            i32.eqz
            if  ;; label = @5
              local.get 2
              local.get 4
              i32.le_s
              br_if 4 (;@1;)
              local.get 2
              local.get 3
              i32.le_u
              br_if 4 (;@1;)
              local.get 0
              i32.load offset=4
              local.tee 3
              local.get 7
              i32.add
              local.tee 2
              f32.load offset=4
              local.set 9
              local.get 3
              local.get 6
              i32.add
              local.tee 3
              local.get 3
              f32.load
              local.tee 8
              local.get 8
              f32.neg
              local.get 1
              i32.load offset=96
              local.tee 7
              i32.const -1
              i32.eq
              local.tee 5
              select
              local.get 2
              f32.load
              local.tee 8
              local.get 8
              f32.neg
              local.get 7
              i32.const 1
              i32.eq
              local.tee 2
              select
              f32.add
              f32.store offset=12
              local.get 3
              local.get 3
              f32.load offset=4
              local.tee 8
              f32.neg
              local.get 8
              local.get 5
              select
              local.get 9
              f32.neg
              local.get 9
              local.get 2
              select
              f32.add
              f32.store offset=8
              local.get 4
              local.get 0
              i32.load offset=12
              i32.ge_s
              br_if 4 (;@1;)
              local.get 0
              i32.load offset=4
              local.get 6
              i32.add
              i32.const 8
              i32.add
              call $fn_412
              drop
              local.get 0
              i32.load offset=12
              local.set 2
              br 1 (;@4;)
            end
            local.get 2
            local.get 4
            i32.le_s
            br_if 3 (;@1;)
            local.get 0
            i32.load offset=4
            local.get 6
            i32.add
            local.tee 3
            local.get 3
            f32.load offset=8
            f32.neg
            f32.store offset=8
            local.get 3
            local.get 3
            f32.load offset=12
            f32.neg
            f32.store offset=12
          end
          local.get 4
          local.tee 3
          i32.const 1
          i32.add
          local.tee 4
          local.get 2
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      return
    end
    unreachable)
  ;; Function 1070
  ;; Public source: GrAAConvexTessellator::Ring::computeNormals(GrAAConvexTessellator const&) | src/gpu/ganesh/geometry/GrAAConvexTessellator.cpp | match: exact
  (func $fn_1070 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 f32 f32)
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 2
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        loop  ;; label = @3
          local.get 2
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=4
          local.tee 4
          local.get 3
          i32.const 1
          i32.add
          local.tee 8
          local.get 2
          i32.rem_u
          i32.const 24
          i32.mul
          i32.add
          i32.load offset=16
          local.tee 5
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 5
          local.get 1
          i32.load offset=12
          local.tee 2
          i32.ge_s
          br_if 2 (;@1;)
          local.get 4
          local.get 3
          i32.const 24
          i32.mul
          local.tee 6
          i32.add
          local.tee 7
          i32.load offset=16
          local.tee 4
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 2
          local.get 4
          i32.le_s
          br_if 2 (;@1;)
          local.get 1
          i32.load offset=4
          local.tee 2
          local.get 4
          i32.const 3
          i32.shl
          i32.add
          local.tee 4
          f32.load
          local.set 9
          local.get 2
          local.get 5
          i32.const 3
          i32.shl
          i32.add
          local.tee 2
          f32.load
          local.set 10
          local.get 7
          local.get 2
          f32.load offset=4
          local.get 4
          f32.load offset=4
          f32.sub
          f32.store offset=4
          local.get 7
          local.get 10
          local.get 9
          f32.sub
          f32.store
          local.get 3
          local.get 0
          i32.load offset=12
          i32.ge_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=4
          local.get 6
          i32.add
          call $fn_4465
          drop
          local.get 3
          local.get 0
          i32.load offset=12
          i32.ge_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=4
          local.get 6
          i32.add
          local.tee 2
          f32.load offset=4
          local.set 9
          local.get 2
          local.get 2
          f32.load
          local.tee 10
          local.get 10
          f32.neg
          local.get 1
          i32.load offset=96
          i32.const 1
          i32.eq
          local.tee 3
          select
          f32.store offset=4
          local.get 2
          local.get 9
          f32.neg
          local.get 9
          local.get 3
          select
          f32.store
          local.get 0
          i32.load offset=12
          local.tee 2
          local.get 8
          local.tee 3
          i32.gt_s
          br_if 0 (;@3;)
        end
      end
      return
    end
    unreachable)
  ;; Function 1071
  ;; Public source: SkUTF::ToUTF16(int, unsigned short*) | src/core/SkUTF.cpp | match: exact
  (func $fn_1071 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1114111
    i32.le_u
    if (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const 65536
        i32.ge_u
        if  ;; label = @3
          local.get 1
          local.get 0
          i32.const 1023
          i32.and
          i32.const 56320
          i32.or
          i32.store16 offset=2
          local.get 1
          local.get 0
          i32.const 10
          i32.shr_u
          i32.const 10304
          i32.sub
          i32.store16
          br 1 (;@2;)
        end
        local.get 1
        local.get 0
        i32.store16
      end
      i32.const 2
      i32.const 1
      local.get 0
      i32.const 65535
      i32.gt_u
      select
    else
      i32.const 0
    end)
  ;; Function 1072
  ;; Public source: GrResourceAllocator::addInterval(GrSurfaceProxy*, unsigned int, unsigned int, GrResourceAllocator::ActualUse, GrResourceAllocator::AllowRecycling) | src/gpu/ganesh/GrResourceAllocator.cpp | match: close
  (func $fn_1072 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 12
    global.set 0
    block  ;; label = @1
      block (result i32)  ;; label = @2
        i32.const 1
        local.get 1
        i32.load offset=136
        i32.eqz
        br_if 0 (;@2;)
        drop
        i32.const 0
        local.get 1
        i32.load offset=8
        local.tee 6
        i32.eqz
        br_if 0 (;@2;)
        drop
        local.get 6
        i32.load offset=32
        i32.load16_u offset=4
        i32.eqz
      end
      br_if 0 (;@1;)
      local.get 1
      i32.load8_u offset=12
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 1
        i32.load offset=8
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=160
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load
        i32.load offset=68
        local.set 2
        local.get 12
        local.get 1
        i32.store offset=12
        local.get 12
        i32.const 12
        i32.add
        local.get 2
        call $fn_2169
        br_if 1 (;@1;)
        local.get 0
        i32.const 1
        i32.store8 offset=3684
        local.get 1
        i32.load8_u offset=170
        br_if 1 (;@1;)
        local.get 0
        i32.const 1
        i32.store8 offset=3685
        br 1 (;@1;)
      end
      i32.const 1
      local.get 1
      i32.load offset=140
      local.tee 10
      i32.const 16
      i32.shr_u
      local.get 10
      i32.xor
      i32.const -2048144789
      i32.mul
      local.tee 6
      i32.const 16
      i32.shr_u
      local.get 6
      i32.xor
      local.tee 6
      local.get 6
      i32.const 1
      i32.le_u
      select
      local.set 9
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=3636
              local.tee 7
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              local.get 9
              local.get 7
              i32.const 1
              i32.sub
              i32.and
              local.set 6
              local.get 0
              i32.load offset=3640
              local.set 13
              loop  ;; label = @6
                local.get 13
                local.get 6
                i32.const 12
                i32.mul
                i32.add
                local.tee 8
                i32.load
                local.tee 14
                i32.eqz
                br_if 1 (;@5;)
                local.get 9
                local.get 14
                i32.eq
                if  ;; label = @7
                  local.get 10
                  local.get 8
                  i32.load offset=4
                  i32.eq
                  br_if 3 (;@4;)
                end
                local.get 6
                local.get 7
                i32.const 0
                local.get 6
                i32.const 0
                i32.le_s
                select
                i32.add
                i32.const 1
                i32.sub
                local.set 6
                local.get 11
                i32.const 1
                i32.add
                local.tee 11
                local.get 7
                i32.ne
                br_if 0 (;@6;)
              end
            end
            i32.const 0
            local.get 0
            i32.load offset=3592
            local.tee 6
            i32.sub
            i32.const 3
            i32.and
            local.tee 8
            i32.const 28
            i32.or
            local.get 0
            i32.load offset=3596
            local.get 6
            i32.sub
            i32.gt_u
            if  ;; label = @5
              local.get 0
              i32.const 3588
              i32.add
              i32.const 28
              i32.const 4
              call $fn_232
              i32.const 0
              local.get 0
              i32.load offset=3592
              local.tee 6
              i32.sub
              i32.const 3
              i32.and
              local.set 8
            end
            local.get 0
            local.get 6
            local.get 8
            i32.add
            local.tee 7
            i32.const 28
            i32.add
            i32.store offset=3592
            local.get 7
            i32.const 1
            i32.store8 offset=24
            local.get 7
            i32.const 0
            i32.store offset=20
            local.get 7
            i64.const 0
            i64.store offset=12 align=4
            local.get 7
            local.get 3
            i32.store offset=8
            local.get 7
            local.get 2
            i32.store offset=4
            local.get 7
            local.get 1
            i32.store
            local.get 4
            if  ;; label = @5
              local.get 7
              i32.const 1
              i32.store offset=16
            end
            local.get 5
            i32.eqz
            if  ;; label = @5
              local.get 7
              i32.const 0
              i32.store8 offset=24
            end
            local.get 0
            i32.load offset=3644
            local.tee 6
            br_if 1 (;@3;)
            local.get 0
            local.get 7
            i32.store offset=3644
            local.get 0
            local.get 7
            i32.store offset=3648
            br 2 (;@2;)
          end
          local.get 8
          i32.load offset=8
          local.set 0
          local.get 4
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load offset=16
            i32.const 1
            i32.add
            i32.store offset=16
          end
          local.get 5
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.const 0
            i32.store8 offset=24
          end
          local.get 3
          local.get 0
          i32.load offset=8
          i32.le_u
          br_if 2 (;@1;)
          local.get 0
          local.get 3
          i32.store offset=8
          br 2 (;@1;)
        end
        local.get 6
        i32.load offset=4
        local.get 2
        i32.ge_u
        if  ;; label = @3
          local.get 7
          local.get 6
          i32.store offset=12
          local.get 0
          local.get 7
          i32.store offset=3644
          br 1 (;@2;)
        end
        local.get 2
        local.get 0
        i32.load offset=3648
        local.tee 1
        i32.load offset=4
        i32.ge_u
        if  ;; label = @3
          local.get 1
          local.get 7
          i32.store offset=12
          local.get 0
          local.get 7
          i32.store offset=3648
          br 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 2
          local.get 6
          local.tee 1
          i32.load offset=12
          local.tee 6
          i32.load offset=4
          i32.gt_u
          br_if 0 (;@3;)
        end
        local.get 7
        local.get 6
        i32.store offset=12
        local.get 1
        local.get 7
        i32.store offset=12
      end
      local.get 0
      i32.const 3632
      i32.add
      local.set 1
      local.get 0
      i32.load offset=3636
      local.tee 8
      i32.const 3
      i32.mul
      local.get 0
      i32.load offset=3632
      i32.const 2
      i32.shl
      i32.le_s
      if  ;; label = @2
        local.get 1
        i32.const 4
        local.get 8
        i32.const 1
        i32.shl
        local.get 8
        i32.const 0
        i32.le_s
        select
        call $fn_2809
        local.get 0
        i32.load offset=3636
        local.set 8
      end
      local.get 8
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 8
      i32.const 1
      i32.sub
      local.get 9
      i32.and
      local.set 6
      local.get 0
      i32.load offset=3640
      local.set 2
      i32.const 0
      local.set 11
      loop  ;; label = @2
        local.get 2
        local.get 6
        i32.const 12
        i32.mul
        i32.add
        local.tee 0
        i32.load
        local.tee 3
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 7
          i32.store offset=8
          local.get 0
          local.get 10
          i32.store offset=4
          local.get 0
          local.get 9
          i32.store
          local.get 1
          local.get 1
          i32.load
          i32.const 1
          i32.add
          i32.store
          br 2 (;@1;)
        end
        block  ;; label = @3
          local.get 3
          local.get 9
          i32.ne
          br_if 0 (;@3;)
          local.get 10
          local.get 0
          i32.load offset=4
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          local.get 9
          i32.store
          local.get 0
          local.get 7
          i32.store offset=8
          br 2 (;@1;)
        end
        local.get 6
        local.get 8
        i32.const 0
        local.get 6
        i32.const 0
        i32.le_s
        select
        i32.add
        i32.const 1
        i32.sub
        local.set 6
        local.get 11
        i32.const 1
        i32.add
        local.tee 11
        local.get 8
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 12
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1073
  (func $fn_1073 (type 15) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 v128)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 8
    global.set 0
    local.get 0
    i32.load
    local.set 9
    local.get 8
    i64.const 4539628425446424576
    i64.store offset=36 align=4
    local.get 8
    local.get 3
    v128.load align=4
    v128.store offset=8 align=8
    local.get 8
    i64.const 4539628425446424576
    i64.store
    local.get 8
    i32.const 44
    i32.add
    local.get 9
    local.get 8
    i32.const 8
    i32.add
    local.get 4
    local.get 5
    local.get 7
    i32.const 0
    local.get 6
    local.get 8
    call $fn_2202
    local.set 4
    i32.const 124
    call $fn_357
    local.set 3
    local.get 0
    i32.load
    local.set 6
    local.get 0
    i32.const 0
    i32.store
    local.get 8
    local.get 0
    i32.load16_u offset=8
    i32.store16 offset=32
    local.get 8
    local.get 0
    i32.load offset=4
    i32.store offset=28
    local.get 4
    i32.load16_u offset=16
    local.set 5
    i32.const 1
    local.set 0
    block  ;; label = @1
      local.get 4
      i32.load8_u
      i32.const 3
      i32.eq
      br_if 0 (;@1;)
      local.get 4
      i32.load8_u offset=1
      i32.const 3
      i32.eq
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 5
        i32.const 7
        i32.sub
        i32.const 65535
        i32.and
        i32.const 2
        i32.lt_u
        br_if 0 (;@2;)
        local.get 4
        i32.load16_u offset=18
        i32.const 7
        i32.sub
        i32.const 65535
        i32.and
        i32.const 2
        i32.lt_u
        br_if 0 (;@2;)
        i32.const 3
        i32.const 1
        local.get 1
        i32.const 1
        i32.eq
        select
        local.set 0
        br 1 (;@1;)
      end
      local.get 4
      f32.load offset=64
      f32.const 0x1p+0 (;=1;)
      f32.lt
      br_if 0 (;@1;)
      i32.const 3
      i32.const 1
      local.get 1
      i32.const 1
      i32.eq
      select
      local.set 0
    end
    local.get 3
    i32.const 45
    i32.store offset=4
    local.get 3
    i32.const 0
    i32.store8 offset=40
    local.get 3
    i32.const 0
    i32.store offset=36
    local.get 3
    i32.const 0
    i32.store offset=28
    local.get 3
    i64.const 17179869184
    i64.store offset=20 align=4
    local.get 3
    local.get 6
    i32.store offset=44
    local.get 3
    local.get 3
    i32.const 8
    i32.add
    i32.store offset=16
    local.get 3
    i32.const 1837984
    i32.store
    local.get 3
    local.get 8
    i32.load16_u offset=32
    i32.store16 offset=52
    local.get 3
    local.get 8
    i32.load offset=28
    i32.store offset=48
    local.get 3
    local.get 4
    v128.load align=4
    v128.store offset=56 align=4
    local.get 3
    local.get 4
    v128.load offset=20 align=4
    v128.store offset=88 align=4
    local.get 4
    v128.load offset=36 align=4
    local.set 10
    local.get 3
    local.get 5
    i32.store16 offset=120
    local.get 3
    local.get 10
    v128.store offset=104 align=4
    local.get 4
    i32.load16_u offset=18
    local.set 1
    local.get 3
    local.get 0
    i32.const 16
    i32.or
    i32.store offset=32
    local.get 3
    local.get 1
    i32.store16 offset=122
    local.get 3
    local.get 4
    v128.load offset=52 align=4
    v128.store offset=72 align=4
    local.get 2
    local.get 3
    call $fn_675
    local.get 8
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 1074
  ;; Public source: GrTextureEffect::Make(GrSurfaceProxyView, SkAlphaType, SkMatrix const&, GrSamplerState, GrCaps const&, SkSpan<float const, 4ul>) | src/gpu/ganesh/effects/GrTextureEffect.cpp | match: likely
  (func $fn_1074 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i64 v128)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 6
    global.set 0
    local.get 0
    i32.load
    local.tee 7
    i64.load offset=120
    local.set 8
    local.get 6
    i64.const 0
    i64.store offset=44 align=4
    local.get 6
    i64.const 4539628425446424576
    i64.store offset=36 align=4
    local.get 6
    local.get 8
    i32.wrap_i64
    f32.convert_i32_s
    f32.store offset=52
    local.get 6
    local.get 8
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    f32.convert_i32_s
    f32.store offset=56
    local.get 6
    local.get 3
    v128.load align=4
    v128.store offset=8 align=8
    local.get 6
    i64.const 4539628425446424576
    i64.store
    local.get 6
    i32.const 60
    i32.add
    local.get 7
    local.get 6
    i32.const 8
    i32.add
    local.get 6
    i32.const 44
    i32.add
    i32.const 0
    local.get 5
    i32.const 0
    local.get 4
    local.get 6
    call $fn_2202
    local.set 4
    i32.const 124
    call $fn_357
    local.set 3
    local.get 0
    i32.load
    local.set 7
    local.get 0
    i32.const 0
    i32.store
    local.get 6
    local.get 0
    i32.load16_u offset=8
    i32.store16 offset=32
    local.get 6
    local.get 0
    i32.load offset=4
    i32.store offset=28
    local.get 4
    i32.load16_u offset=16
    local.set 5
    i32.const 1
    local.set 0
    block  ;; label = @1
      local.get 4
      i32.load8_u
      i32.const 3
      i32.eq
      br_if 0 (;@1;)
      local.get 4
      i32.load8_u offset=1
      i32.const 3
      i32.eq
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 5
        i32.const 7
        i32.sub
        i32.const 65535
        i32.and
        i32.const 2
        i32.lt_u
        br_if 0 (;@2;)
        local.get 4
        i32.load16_u offset=18
        i32.const 7
        i32.sub
        i32.const 65535
        i32.and
        i32.const 2
        i32.lt_u
        br_if 0 (;@2;)
        i32.const 3
        i32.const 1
        local.get 1
        i32.const 1
        i32.eq
        select
        local.set 0
        br 1 (;@1;)
      end
      local.get 4
      f32.load offset=64
      f32.const 0x1p+0 (;=1;)
      f32.lt
      br_if 0 (;@1;)
      i32.const 3
      i32.const 1
      local.get 1
      i32.const 1
      i32.eq
      select
      local.set 0
    end
    local.get 3
    i32.const 45
    i32.store offset=4
    local.get 3
    i32.const 0
    i32.store8 offset=40
    local.get 3
    i32.const 0
    i32.store offset=36
    local.get 3
    i32.const 0
    i32.store offset=28
    local.get 3
    i64.const 17179869184
    i64.store offset=20 align=4
    local.get 3
    local.get 7
    i32.store offset=44
    local.get 3
    local.get 3
    i32.const 8
    i32.add
    i32.store offset=16
    local.get 3
    i32.const 1837984
    i32.store
    local.get 3
    local.get 6
    i32.load16_u offset=32
    i32.store16 offset=52
    local.get 3
    local.get 6
    i32.load offset=28
    i32.store offset=48
    local.get 3
    local.get 4
    v128.load align=4
    v128.store offset=56 align=4
    local.get 3
    local.get 4
    v128.load offset=20 align=4
    v128.store offset=88 align=4
    local.get 4
    v128.load offset=36 align=4
    local.set 9
    local.get 3
    local.get 5
    i32.store16 offset=120
    local.get 3
    local.get 9
    v128.store offset=104 align=4
    local.get 4
    i32.load16_u offset=18
    local.set 1
    local.get 3
    local.get 0
    i32.const 16
    i32.or
    i32.store offset=32
    local.get 3
    local.get 1
    i32.store16 offset=122
    local.get 3
    local.get 4
    v128.load offset=52 align=4
    v128.store offset=72 align=4
    local.get 2
    local.get 3
    call $fn_675
    local.get 6
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 1075
  ;; Public source: GrGLSLShaderBuilder::~GrGLSLShaderBuilder() | src/gpu/ganesh/glsl/GrGLSLFragmentShaderBuilder.cpp (shared by several files) | match: exact
  ;; Initial table slot: 6917
  (func $fn_1075 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 1836912
    i32.store
    local.get 0
    i32.load offset=292
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=288
      local.tee 2
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.set 1
      loop  ;; label = @2
        local.get 2
        call $fn_209
        i32.const 4
        i32.add
        local.tee 2
        local.get 1
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=296
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=288
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load offset=272
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=268
      local.tee 2
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.set 1
      loop  ;; label = @2
        local.get 2
        call $fn_209
        i32.const 4
        i32.add
        local.tee 2
        local.get 1
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=276
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=268
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 192
    i32.add
    local.tee 2
    call $fn_1616
    local.get 2
    call $fn_520
    local.get 0
    i32.const 128
    i32.add
    local.tee 2
    call $fn_1616
    local.get 2
    call $fn_520
    local.get 0
    i32.load offset=120
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=116
      local.tee 2
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.set 3
      loop  ;; label = @2
        local.get 2
        i32.load
        local.set 1
        local.get 2
        i32.const 0
        i32.store
        local.get 1
        if  ;; label = @3
          local.get 1
          local.get 1
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 2
        i32.const 4
        i32.add
        local.tee 2
        local.get 3
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=124
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=116
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 104
    i32.add
    call $fn_209
    drop
    local.get 0
    i32.const 100
    i32.add
    call $fn_209
    drop
    local.get 0
    i32.const 96
    i32.add
    call $fn_209
    drop
    local.get 0
    i32.load offset=88
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=84
      local.tee 2
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.set 1
      loop  ;; label = @2
        local.get 2
        call $fn_209
        i32.const 4
        i32.add
        local.tee 2
        local.get 1
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=92
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=84
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load8_s offset=19
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      i32.load offset=16
      drop
      local.get 0
      i32.load offset=8
      call $free
    end
    local.get 0)
  ;; Function 1076
  (func $fn_1076 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=112
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=156
      i32.const 4
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.const 0
      local.get 2
      i32.const 0
      local.get 0
      i32.load
      i32.load offset=72
      call_indirect (type 10)
      local.set 3
    end
    local.get 3)
  ;; Function 1077
  ;; Public source: GrBackendTexture::getBackendFormat() const | src/gpu/ganesh/GrBackendSurface.cpp | match: exact
  (func $fn_1077 (type 2) (param i32 i32)
    local.get 1
    i32.load8_u
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store8 offset=96
      local.get 0
      i64.const 5
      i64.store offset=88
      local.get 0
      i32.const 0
      i32.store8 offset=80
      return
    end
    local.get 0
    local.get 1
    i32.const 40
    i32.add
    local.get 1
    i32.load offset=40
    i32.load offset=16
    call_indirect (type 2))
  ;; Function 1078
  ;; Public source: SkPDFDevice::finishContentEntry(SkClipStack const*, SkBlendMode, SkPDFIndirectReference, SkPath*) | src/pdf/SkPDFDevice.cpp | match: likely
  (func $fn_1078 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i64 v128 v128)
    global.get 0
    i32.const 2704
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 2
      i32.const 3
      i32.sub
      local.tee 7
      i32.const 25
      i32.le_u
      if (result i32)  ;; label = @2
        local.get 7
        i32.const 2
        i32.shl
        i32.const 1833392
        i32.add
        i32.load
      else
        i32.const 0
      end
      br_if 0 (;@1;)
      local.get 0
      i32.const 2260
      i32.add
      call $fn_2855
      local.get 5
      i32.const 908668
      i64.load align=4
      i64.store offset=80
      local.get 5
      i32.const -64
      i32.sub
      local.tee 7
      i32.const 908652
      v128.load align=4
      v128.store align=8
      local.get 5
      i32.const 908636
      v128.load align=4
      v128.store offset=48 align=8
      local.get 5
      i32.const 2664
      i32.add
      i32.const 908668
      i64.load align=4
      i64.store
      local.get 5
      i32.const 2648
      i32.add
      i32.const 908652
      v128.load align=4
      v128.store align=8
      local.get 5
      i32.const 908636
      v128.load align=4
      v128.store offset=2632 align=8
      local.get 5
      i32.const 2608
      i32.add
      local.tee 6
      i32.const 908668
      i64.load align=4
      i64.store
      local.get 5
      i32.const 2592
      i32.add
      local.tee 8
      i32.const 908652
      v128.load align=4
      v128.store align=8
      local.get 5
      i32.const 908636
      v128.load align=4
      v128.store offset=2576 align=8
      local.get 7
      v128.load align=8
      local.set 12
      local.get 5
      i64.load offset=80
      local.set 11
      local.get 5
      v128.load offset=48 align=8
      local.set 13
      local.get 0
      i32.const 2
      i32.store offset=2300
      local.get 0
      v128.const i32x4 0x7fc00000 0x7fc00000 0x7fc00000 0x7fc00000
      v128.store offset=2304 align=4
      local.get 0
      i32.const -1
      i32.store offset=2328
      local.get 0
      i64.const -3229614080
      i64.store offset=2320 align=4
      local.get 0
      i32.const 2292
      i32.add
      local.get 11
      i64.store align=4
      local.get 0
      i32.const 2276
      i32.add
      local.get 12
      v128.store align=4
      local.get 0
      local.get 13
      v128.store offset=2260 align=4
      local.get 0
      local.get 5
      i64.load offset=2632
      i64.store offset=2332 align=4
      local.get 0
      i32.const 2340
      i32.add
      local.get 5
      i32.const 2640
      i32.add
      v128.load align=8
      v128.store align=4
      local.get 0
      i32.const 2356
      i32.add
      local.get 5
      i32.const 2656
      i32.add
      v128.load align=8
      v128.store align=4
      local.get 0
      i32.const -1
      i32.store offset=2400
      local.get 0
      i64.const -3229614080
      i64.store offset=2392 align=4
      local.get 0
      v128.const i32x4 0x7fc00000 0x7fc00000 0x7fc00000 0x7fc00000
      v128.store offset=2376 align=4
      local.get 0
      i32.const 2
      i32.store offset=2372
      local.get 0
      i32.const 2436
      i32.add
      local.get 6
      i64.load
      i64.store align=4
      local.get 0
      local.get 5
      v128.load offset=2576 align=8
      v128.store offset=2404 align=4
      local.get 0
      i32.const 2420
      i32.add
      local.get 8
      v128.load align=8
      v128.store align=4
      local.get 0
      i64.const 4294967295
      i64.store offset=2472 align=4
      local.get 0
      i64.const -3229614080
      i64.store offset=2464 align=4
      local.get 0
      i32.const 0
      i32.store offset=2480
      local.get 0
      v128.const i32x4 0x7fc00000 0x7fc00000 0x7fc00000 0x7fc00000
      v128.store offset=2448 align=4
      local.get 0
      i32.const 2
      i32.store offset=2444
      local.get 0
      i32.const 2240
      i32.add
      local.tee 6
      i32.load offset=8
      local.tee 7
      if (result i32)  ;; label = @2
        local.get 7
        i32.load offset=4
        local.get 6
        i32.load offset=12
        local.get 7
        i32.sub
        i32.add
        i32.const 12
        i32.sub
      else
        i32.const 0
      end
      local.set 7
      local.get 2
      i32.const 4
      i32.eq
      if  ;; label = @2
        local.get 7
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.const 2224
        i32.add
        local.tee 1
        i32.load offset=8
        local.tee 2
        if (result i32)  ;; label = @3
          local.get 2
          i32.load offset=4
          local.get 1
          i32.load offset=12
          local.get 2
          i32.sub
          i32.add
          i32.const 12
          i32.sub
        else
          i32.const 0
        end
        if  ;; label = @3
          local.get 6
          i32.const 117297
          i32.const 4
          local.get 0
          i32.load offset=2240
          i32.load offset=8
          call_indirect (type 5)
          drop
          local.get 0
          i32.const 1
          i32.store8 offset=2256
        end
        block  ;; label = @3
          local.get 6
          local.get 6
          i32.load
          i32.load offset=16
          call_indirect (type 1)
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          i32.load
          i32.load offset=16
          call_indirect (type 1)
          i32.eqz
          if  ;; label = @4
            local.get 1
            local.get 6
            i32.eq
            br_if 1 (;@3;)
            local.get 1
            local.get 1
            i32.load
            i32.load
            call_indirect (type 1)
            drop
            local.get 1
            i32.const 908872
            i32.store
            local.get 1
            local.get 6
            i32.load offset=4
            i32.store offset=4
            local.get 1
            local.get 6
            i32.load offset=8
            i32.store offset=8
            local.get 1
            local.get 6
            i32.load offset=12
            i32.store offset=12
            local.get 6
            i32.const 0
            i32.store offset=12
            local.get 6
            i64.const 0
            i64.store offset=4 align=4
            br 1 (;@3;)
          end
          local.get 6
          i32.load offset=8
          local.tee 0
          local.get 1
          i32.load offset=4
          i32.store
          local.get 1
          local.get 6
          i32.load offset=4
          i32.store offset=4
          local.get 1
          local.get 1
          i32.load offset=12
          local.get 0
          i32.load offset=4
          local.get 6
          i32.load offset=12
          local.get 0
          i32.sub
          i32.add
          i32.add
          i32.const 12
          i32.sub
          i32.store offset=12
          local.get 6
          i32.const 0
          i32.store offset=12
          local.get 6
          i64.const 0
          i64.store offset=4 align=4
        end
        br 1 (;@1;)
      end
      local.get 7
      if  ;; label = @2
        local.get 0
        i32.const 2224
        i32.add
        local.tee 7
        i32.load offset=8
        local.tee 8
        if (result i32)  ;; label = @3
          local.get 8
          i32.load offset=4
          local.get 7
          i32.load offset=12
          local.get 8
          i32.sub
          i32.add
          i32.const 12
          i32.sub
        else
          i32.const 0
        end
        if  ;; label = @3
          local.get 7
          i32.const 117297
          i32.const 4
          local.get 0
          i32.load offset=2224
          i32.load offset=8
          call_indirect (type 5)
          drop
          local.get 0
          i32.const 1
          i32.store8 offset=2256
        end
        local.get 6
        local.get 7
        call $fn_5312
      end
      local.get 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 5
      i32.const 2632
      i32.add
      local.tee 7
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      local.get 7
      i32.const 0
      i32.store offset=48
      local.get 7
      i64.const 4647714815446351872
      i64.store offset=40 align=4
      local.get 7
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16 align=4
      local.get 7
      i64.const 4575657221408423936
      i64.store offset=32 align=4
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 0
                        i32.const 2224
                        i32.add
                        local.tee 9
                        i32.load offset=8
                        local.tee 8
                        if (result i32)  ;; label = @11
                          local.get 8
                          i32.load offset=4
                          local.get 9
                          i32.load offset=12
                          local.get 8
                          i32.sub
                          i32.add
                          i32.const 12
                          i32.sub
                        else
                          i32.const 0
                        end
                        br_if 0 (;@10;)
                        local.get 6
                        i32.load offset=8
                        local.tee 8
                        if (result i32)  ;; label = @11
                          local.get 8
                          i32.load offset=4
                          local.get 6
                          i32.load offset=12
                          local.get 8
                          i32.sub
                          i32.add
                          i32.const 12
                          i32.sub
                        else
                          i32.const 0
                        end
                        br_if 0 (;@10;)
                        block  ;; label = @11
                          local.get 2
                          i32.const -2
                          i32.and
                          i32.const 8
                          i32.eq
                          br_if 0 (;@11;)
                          local.get 4
                          i32.eqz
                          br_if 0 (;@11;)
                          i32.const 0
                          local.set 2
                          i32.const -1
                          local.set 8
                          br 2 (;@9;)
                        end
                        local.get 0
                        local.get 3
                        local.get 5
                        i32.const 48
                        i32.add
                        local.get 0
                        i32.const 0
                        i32.const 908636
                        local.get 7
                        f32.const 0x0p+0 (;=0;)
                        call $fn_996
                        local.tee 0
                        i32.load offset=4
                        i32.const 0
                        call $fn_1620
                        local.get 0
                        i32.load offset=4
                        if  ;; label = @11
                          local.get 0
                          i32.const 16
                          i32.add
                          local.tee 1
                          i32.load
                          i32.load offset=56
                          i32.eqz
                          local.set 2
                          local.get 0
                          i32.load
                          local.get 0
                          i32.load offset=24
                          local.get 0
                          i32.load offset=8
                          local.get 0
                          i32.load offset=12
                          i32.const 0
                          local.get 1
                          local.get 2
                          select
                          call $fn_1078
                        end
                        local.get 0
                        i32.const 16
                        i32.add
                        call $fn_217
                        drop
                        br 8 (;@2;)
                      end
                      local.get 5
                      i64.const 0
                      i64.store offset=48 align=4
                      local.get 5
                      local.get 0
                      i32.load offset=20
                      i32.store offset=56
                      local.get 5
                      local.get 0
                      i32.load offset=24
                      i32.store offset=60
                      local.get 5
                      local.get 5
                      v128.load offset=48 align=4
                      v128.store offset=24 align=8
                      local.get 0
                      local.get 5
                      i32.const 24
                      i32.add
                      i32.const 0
                      call $fn_1622
                      local.set 8
                      local.get 2
                      i32.const 9
                      i32.eq
                      br_if 3 (;@6;)
                      local.get 4
                      i32.eqz
                      br_if 1 (;@8;)
                    end
                    local.get 5
                    i32.const 2576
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
                    i32.const -16777216
                    call $via_paint_set_color_int_625
                    local.get 6
                    local.get 6
                    i32.load offset=48
                    i32.const -193
                    i32.and
                    i32.store offset=48
                    local.get 5
                    i32.const 2540
                    i32.add
                    local.tee 9
                    i32.const 8
                    i32.store offset=28
                    local.get 9
                    i64.const 0
                    i64.store offset=20 align=4
                    local.get 9
                    i32.const 112
                    i32.store offset=16
                    local.get 9
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    v128.store align=4
                    local.get 9
                    i32.const 0
                    i32.store offset=32
                    local.get 5
                    local.get 0
                    i64.load offset=20 align=4
                    local.tee 11
                    i64.store offset=40
                    local.get 0
                    i32.load offset=2484
                    local.set 10
                    local.get 5
                    local.get 11
                    i64.store offset=16
                    local.get 5
                    i32.const 48
                    i32.add
                    local.get 5
                    i32.const 16
                    i32.add
                    local.get 10
                    local.get 0
                    i32.const 2108
                    i32.add
                    call $fn_1282
                    local.tee 10
                    local.get 1
                    local.get 9
                    local.get 1
                    select
                    i32.const 908636
                    local.get 4
                    local.get 6
                    call $fn_997
                    local.get 5
                    i64.const 0
                    i64.store offset=2688 align=4
                    local.get 5
                    i32.const 2696
                    i32.add
                    local.get 10
                    i32.load offset=20
                    i32.store
                    local.get 5
                    local.get 10
                    i32.load offset=24
                    i32.store offset=2700
                    local.get 5
                    local.get 5
                    v128.load offset=2688 align=4
                    v128.store align=8
                    local.get 0
                    local.get 3
                    local.get 10
                    local.get 5
                    i32.const 0
                    call $fn_1622
                    i32.const 3
                    i32.const 1
                    call $fn_1619
                    local.get 10
                    call $fn_2849
                    drop
                    local.get 9
                    call $fn_2920
                    local.get 6
                    call $fn_249
                    drop
                    br 1 (;@7;)
                  end
                  local.get 0
                  local.get 3
                  local.get 8
                  i32.const 3
                  i32.const 1
                  call $fn_1619
                end
                local.get 2
                i32.eqz
                br_if 4 (;@2;)
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    i32.const 1
                    i32.sub
                    br_table 0 (;@8;) 1 (;@7;) 1 (;@7;) 1 (;@7;) 1 (;@7;) 1 (;@7;) 1 (;@7;) 1 (;@7;) 1 (;@7;) 0 (;@8;) 1 (;@7;)
                  end
                  block  ;; label = @8
                    local.get 5
                    i32.const 48
                    i32.add
                    local.get 0
                    i32.const 0
                    i32.const 908636
                    local.get 7
                    f32.const 0x0p+0 (;=0;)
                    call $fn_996
                    local.tee 1
                    i32.load offset=4
                    local.tee 4
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 8
                    local.get 4
                    i32.const 0
                    call $fn_1620
                    local.get 1
                    i32.load offset=4
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 1
                    i32.const 16
                    i32.add
                    local.tee 4
                    i32.load
                    i32.load offset=56
                    i32.eqz
                    local.set 6
                    local.get 1
                    i32.load
                    local.get 1
                    i32.load offset=24
                    local.get 1
                    i32.load offset=8
                    local.get 1
                    i32.load offset=12
                    i32.const 0
                    local.get 4
                    local.get 6
                    select
                    call $fn_1078
                  end
                  local.get 1
                  i32.const 16
                  i32.add
                  call $fn_217
                  drop
                  local.get 2
                  i32.const 1
                  i32.eq
                  br_if 5 (;@2;)
                end
                local.get 2
                i32.const 7
                i32.eq
                local.set 4
                i32.const 3
                local.set 1
                local.get 2
                i32.const 5
                i32.sub
                br_table 1 (;@5;) 3 (;@3;) 1 (;@5;) 3 (;@3;) 1 (;@5;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 2 (;@4;) 3 (;@3;)
              end
              local.get 0
              local.get 8
              local.get 3
              i32.const 3
              i32.const 1
              call $fn_1619
              local.get 5
              i32.const 48
              i32.add
              local.get 0
              i32.const 0
              i32.const 908636
              local.get 7
              f32.const 0x0p+0 (;=0;)
              call $fn_996
              local.tee 1
              i32.load offset=4
              local.tee 2
              if  ;; label = @6
                local.get 0
                local.get 3
                local.get 2
                i32.const 0
                call $fn_1620
              end
              local.get 1
              call $fn_3950
              i32.const 0
              local.set 4
            end
            local.get 0
            local.get 8
            local.get 3
            i32.const 3
            local.get 4
            call $fn_1619
            br 2 (;@2;)
          end
          local.get 0
          local.get 8
          local.get 3
          i32.const 3
          i32.const 0
          call $fn_1619
          i32.const 24
          local.set 1
        end
        local.get 0
        local.get 3
        local.get 8
        local.get 1
        local.get 2
        i32.const 8
        i32.eq
        call $fn_1619
      end
      local.get 7
      call $fn_249
      drop
    end
    local.get 5
    i32.const 2704
    i32.add
    global.set 0)
  ;; Function 1079
  (func $fn_1079 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.const 4
    i32.add
    local.set 5
    loop  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load
        local.tee 2
        i32.load8_u offset=36
        i32.eqz
        if  ;; label = @3
          local.get 2
          local.get 5
          call $fn_221
          drop
          br 1 (;@2;)
        end
        local.get 3
        local.get 5
        i32.load
        local.tee 1
        i32.store offset=12
        local.get 1
        i32.const -2
        i32.eq
        if  ;; label = @3
          local.get 5
          i32.const -1
          i32.store
          br 1 (;@2;)
        end
        local.get 3
        local.get 1
        i32.store offset=8
        local.get 2
        local.get 3
        i32.const 8
        i32.add
        local.tee 4
        call $fn_221
        drop
        local.get 5
        local.get 1
        i32.const 1
        i32.add
        local.tee 6
        local.get 3
        i32.load offset=8
        i32.ge_u
        if (result i32)  ;; label = @3
          local.get 3
          local.get 1
          i32.store offset=8
          local.get 2
          local.get 3
          i32.const 12
          i32.add
          local.get 4
          call $fn_256
          local.get 3
          i32.load offset=8
          i32.const 1
          i32.add
        else
          local.get 6
        end
        i32.store
      end
      local.get 0
      i32.load offset=8
      local.tee 1
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 1
        i32.sub
        i32.store offset=8
      end
      local.get 5
      i32.load
      local.tee 1
      i32.const -1
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        local.get 0
        i32.load offset=12
        local.get 1
        i32.add
        i32.and
        local.tee 8
        i32.const 9
        i32.shr_u
        local.set 6
        local.get 0
        i32.load offset=20
        local.tee 2
        i32.atomic.load offset=20
        local.set 1
        local.get 2
        i32.load offset=32
        local.set 9
        block (result i32)  ;; label = @3
          i32.const 0
          block (result i32)  ;; label = @4
            block  ;; label = @5
              local.get 1
              local.get 2
              i32.load offset=28
              local.tee 4
              i32.ge_u
              br_if 0 (;@5;)
              local.get 9
              local.get 1
              i32.const 3
              i32.shl
              i32.add
              local.tee 1
              i32.load
              local.get 6
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              i32.load offset=44
              local.get 1
              i32.load offset=4
              i32.const 72
              i32.mul
              i32.add
              br 1 (;@4;)
            end
            i32.const 0
            local.get 4
            i32.const 0
            i32.le_s
            br_if 1 (;@3;)
            drop
            local.get 4
            i32.const 1
            i32.sub
            local.set 1
            i32.const 0
            local.set 4
            block  ;; label = @5
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 9
                  local.get 1
                  local.get 4
                  i32.add
                  i32.const 1
                  i32.shr_u
                  local.tee 7
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 10
                  i32.load
                  local.tee 11
                  local.get 6
                  i32.gt_s
                  if  ;; label = @8
                    local.get 7
                    i32.const 1
                    i32.sub
                    local.set 1
                    br 1 (;@7;)
                  end
                  local.get 6
                  local.get 11
                  i32.eq
                  br_if 2 (;@5;)
                  local.get 7
                  i32.const 1
                  i32.add
                  local.set 4
                end
                local.get 1
                local.get 4
                i32.ge_s
                br_if 0 (;@6;)
              end
              i32.const 0
              br 2 (;@3;)
            end
            local.get 2
            local.get 7
            i32.atomic.store offset=20
            local.get 2
            i32.load offset=44
            local.get 10
            i32.load offset=4
            i32.const 72
            i32.mul
            i32.add
          end
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          drop
          local.get 1
          local.get 8
          i32.const 3
          i32.shr_u
          i32.const 56
          i32.and
          i32.add
          i64.load offset=8
          local.get 8
          i32.const 63
          i32.and
          i64.extend_i32_u
          i64.shr_u
          i32.wrap_i64
          i32.const 1
          i32.and
        end
        local.get 2
        i32.load8_u offset=48
        i32.eq
        br_if 1 (;@1;)
      end
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 1080
  (func $fn_1080 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    loop  ;; label = @1
      local.get 0
      call $fn_638
      i32.const 0
      local.set 1
      local.get 0
      i32.load offset=24
      local.tee 2
      if  ;; label = @2
        local.get 0
        local.get 2
        i32.const 1
        i32.sub
        local.tee 1
        i32.store offset=24
        local.get 0
        local.get 0
        i32.load offset=28
        i32.const 1
        i32.add
        i32.store offset=28
        local.get 0
        local.get 0
        i32.load offset=20
        i32.const 2
        i32.add
        i32.store offset=20
        local.get 1
        i32.const 0
        i32.ne
        local.set 1
      end
      block  ;; label = @2
        local.get 0
        i32.load
        local.tee 5
        i32.const 1
        i32.sub
        i32.const 1
        i32.gt_u
        br_if 0 (;@2;)
        local.get 1
        i32.const 1
        i32.xor
        local.get 0
        i32.load offset=8
        local.tee 1
        local.get 0
        i32.load offset=4
        local.tee 4
        i32.load16_u offset=2 align=1
        local.tee 2
        i32.const 8
        i32.shl
        local.get 2
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        i32.ge_u
        i32.or
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=32
        local.set 2
        block (result i32)  ;; label = @3
          local.get 5
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 4
            local.get 1
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u offset=4 align=1
            local.tee 1
            i32.const 8
            i32.shl
            local.get 1
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=16
        end
        local.tee 5
        i32.const 9
        i32.shr_u
        local.set 4
        local.get 2
        i32.load offset=32
        local.set 7
        block (result i32)  ;; label = @3
          i32.const 0
          block (result i32)  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.load offset=28
              local.tee 1
              local.get 2
              i32.atomic.load offset=20
              local.tee 3
              i32.le_u
              br_if 0 (;@5;)
              local.get 7
              local.get 3
              i32.const 3
              i32.shl
              i32.add
              local.tee 3
              i32.load
              local.get 4
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              i32.load offset=44
              local.get 3
              i32.load offset=4
              i32.const 72
              i32.mul
              i32.add
              br 1 (;@4;)
            end
            i32.const 0
            local.get 1
            i32.const 0
            i32.le_s
            br_if 1 (;@3;)
            drop
            local.get 1
            i32.const 1
            i32.sub
            local.set 1
            i32.const 0
            local.set 3
            block  ;; label = @5
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 7
                  local.get 1
                  local.get 3
                  i32.add
                  i32.const 1
                  i32.shr_u
                  local.tee 6
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 8
                  i32.load
                  local.tee 9
                  local.get 4
                  i32.gt_s
                  if  ;; label = @8
                    local.get 6
                    i32.const 1
                    i32.sub
                    local.set 1
                    br 1 (;@7;)
                  end
                  local.get 4
                  local.get 9
                  i32.eq
                  br_if 2 (;@5;)
                  local.get 6
                  i32.const 1
                  i32.add
                  local.set 3
                end
                local.get 1
                local.get 3
                i32.ge_s
                br_if 0 (;@6;)
              end
              i32.const 0
              br 2 (;@3;)
            end
            local.get 2
            local.get 6
            i32.atomic.store offset=20
            local.get 2
            i32.load offset=44
            local.get 8
            i32.load offset=4
            i32.const 72
            i32.mul
            i32.add
          end
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          drop
          local.get 1
          local.get 5
          i32.const 3
          i32.shr_u
          i32.const 56
          i32.and
          i32.add
          i64.load offset=8
          local.get 5
          i32.const 63
          i32.and
          i64.extend_i32_u
          i64.shr_u
          i32.wrap_i64
          i32.const 1
          i32.and
        end
        local.get 2
        i32.load8_u offset=48
        i32.eq
        br_if 1 (;@1;)
      end
    end
    local.get 0)
  ;; Function 1081
  ;; Public source: SkOpSegment::nextChase(SkOpSpanBase**, int*, SkOpSpan**, SkOpSpanBase**) const | src/pathops/SkOpSegment.cpp | match: exact
  (func $fn_1081 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 f64)
    local.get 0
    i32.load
    local.set 6
    block  ;; label = @1
      block  ;; label = @2
        block (result i32)  ;; label = @3
          block (result i32)  ;; label = @4
            local.get 1
            i32.load
            local.tee 7
            i32.const 0
            i32.gt_s
            if  ;; label = @5
              local.get 6
              i32.load offset=64
              local.tee 8
              i32.const 40
              i32.add
              br 1 (;@4;)
            end
            local.get 6
            i32.load offset=44
            local.tee 8
            i32.const 60
            i32.add
          end
          i32.load
          local.tee 4
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 4
            local.get 8
            f64.load
            local.tee 13
            f64.const 0x0p+0 (;=0;)
            f64.ne
            local.get 13
            f64.const 0x1p+0 (;=1;)
            f64.ne
            i32.and
            br_if 2 (;@2;)
            local.get 8
            i32.load offset=20
            local.tee 5
            i32.load offset=16
            i32.load offset=32
            local.set 10
            local.get 5
            i32.load offset=16
            local.set 5
            local.get 7
            i32.const 0
            i32.gt_s
            if  ;; label = @5
              local.get 5
              f64.load
              f64.const 0x1p+0 (;=1;)
              f64.eq
              br_if 3 (;@2;)
              local.get 5
              i32.const -64
              i32.sub
              br 2 (;@3;)
            end
            local.get 5
            i32.const 44
            i32.add
            br 1 (;@3;)
          end
          local.get 4
          call $fn_4265
          i32.const 3
          i32.ge_s
          if  ;; label = @4
            i32.const 0
            local.set 4
            local.get 3
            i32.eqz
            br_if 2 (;@2;)
            br 3 (;@1;)
          end
          local.get 4
          i32.load offset=200
          local.tee 4
          i32.eqz
          if  ;; label = @4
            i32.const 0
            return
          end
          local.get 4
          i32.load offset=208
          local.tee 5
          i32.load offset=32
          local.set 10
          local.get 5
          local.set 8
          local.get 4
          i32.const 212
          i32.add
        end
        i32.const 0
        local.set 4
        i32.load
        local.tee 9
        i32.eqz
        br_if 0 (;@2;)
        i32.const 1
        i32.const -1
        local.get 5
        f64.load
        local.get 9
        f64.load
        f64.lt
        local.tee 11
        select
        local.tee 12
        local.get 1
        i32.load
        i32.ne
        if  ;; label = @3
          local.get 3
          i32.eqz
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 7
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 6
          i32.load offset=44
          local.set 6
        end
        block  ;; label = @3
          local.get 5
          local.get 9
          local.get 11
          select
          local.tee 7
          i32.load offset=76
          local.get 6
          i32.load offset=76
          i32.eq
          if  ;; label = @4
            local.get 7
            i32.load offset=80
            local.get 6
            i32.load offset=80
            i32.eq
            br_if 1 (;@3;)
          end
          local.get 3
          i32.eqz
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 0
        local.get 5
        i32.store
        local.get 1
        local.get 12
        i32.store
        local.get 2
        if  ;; label = @3
          local.get 2
          local.get 7
          i32.store
        end
        local.get 10
        local.set 4
      end
      local.get 4
      return
    end
    local.get 3
    local.get 8
    i32.store
    i32.const 0)
  ;; Function 1082
  ;; Public source: SkIntersections::removeOne(int) | src/pathops/SkIntersections.cpp | match: exact
  (func $fn_1082 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    local.get 0
    i32.load8_u offset=454
    i32.const 1
    i32.sub
    local.tee 2
    i32.store8 offset=454
    local.get 2
    i32.const 255
    i32.and
    local.get 1
    i32.sub
    local.tee 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.add
      local.set 3
      local.get 2
      i32.const 4
      i32.shl
      local.tee 4
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 4
        i32.shl
        i32.add
        local.get 0
        local.get 3
        i32.const 4
        i32.shl
        i32.add
        local.get 4
        memory.copy
      end
      local.get 1
      i32.const 3
      i32.shl
      local.set 4
      local.get 3
      i32.const 3
      i32.shl
      local.set 3
      local.get 2
      i32.const 3
      i32.shl
      local.tee 2
      i32.eqz
      local.tee 5
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 240
        i32.add
        local.tee 6
        local.get 4
        i32.add
        local.get 3
        local.get 6
        i32.add
        local.get 2
        memory.copy
      end
      local.get 5
      i32.eqz
      if  ;; label = @2
        local.get 4
        local.get 0
        i32.const 344
        i32.add
        local.tee 4
        i32.add
        local.get 3
        local.get 4
        i32.add
        local.get 2
        memory.copy
      end
      local.get 0
      local.get 0
      i32.load16_u offset=448
      local.tee 2
      i32.const 0
      i32.const 1
      local.get 1
      i32.shl
      local.tee 1
      i32.sub
      local.tee 3
      local.get 2
      i32.const 1
      i32.shr_u
      i32.and
      local.get 1
      local.get 2
      i32.and
      local.tee 1
      i32.add
      i32.sub
      i32.store16 offset=448
      local.get 0
      local.get 0
      i32.load16_u offset=450
      local.tee 0
      local.get 0
      i32.const 1
      i32.shr_u
      local.get 3
      i32.and
      local.get 1
      i32.add
      i32.sub
      i32.store16 offset=450
    end)
  ;; Function 1083
  ;; Public source: SkDLine::ptAtT(double) const | src/pathops/SkPathOpsLine.cpp | match: exact
  (func $fn_1083 (type 29) (param i32 i32 f64)
    (local f64)
    local.get 2
    f64.const 0x0p+0 (;=0;)
    f64.eq
    if  ;; label = @1
      local.get 0
      local.get 1
      v128.load align=8
      v128.store align=8
      return
    end
    local.get 2
    f64.const 0x1p+0 (;=1;)
    f64.eq
    if  ;; label = @1
      local.get 0
      local.get 1
      v128.load offset=16 align=8
      v128.store align=8
      return
    end
    local.get 0
    f64.const 0x1p+0 (;=1;)
    local.get 2
    f64.sub
    local.tee 3
    local.get 1
    f64.load
    f64.mul
    local.get 2
    local.get 1
    f64.load offset=16
    f64.mul
    f64.add
    f64.store
    local.get 0
    local.get 3
    local.get 1
    f64.load offset=8
    f64.mul
    local.get 2
    local.get 1
    f64.load offset=24
    f64.mul
    f64.add
    f64.store offset=8)
  ;; Function 1084
  ;; Public source: skia::textlayout::TextLine::iterateThroughVisualRuns(bool, std::__2::function<bool (skia::textlayout::Run const*, float, skia::textlayout::SkRange<unsigned long>, float*)> const&) const | modules/skparagraph/src/TextLine.cpp | match: exact
  (func $fn_1084 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 i64 i64 i64)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 0
    i32.store offset=64
    local.get 0
    i32.const 28
    i32.const 12
    local.get 1
    select
    i32.add
    i64.load align=4
    local.set 18
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=96
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load
            i32.load offset=320
            br_if 0 (;@4;)
            local.get 4
            f32.load offset=56
            local.set 15
            local.get 3
            local.get 4
            i64.load offset=4 align=4
            i64.store offset=24
            local.get 3
            local.get 4
            i32.store offset=76
            local.get 3
            local.get 15
            f32.store offset=72
            local.get 3
            local.get 3
            i32.const -64
            i32.sub
            i32.store offset=68
            local.get 2
            i32.load offset=16
            local.tee 4
            i32.eqz
            br_if 2 (;@2;)
            local.get 4
            local.get 3
            i32.const 76
            i32.add
            local.get 3
            i32.const 72
            i32.add
            local.get 3
            i32.const 24
            i32.add
            local.get 3
            i32.const 68
            i32.add
            local.get 4
            i32.load
            i32.load offset=24
            call_indirect (type 10)
            i32.eqz
            br_if 1 (;@3;)
          end
          block  ;; label = @4
            local.get 0
            i32.load offset=100
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load
            i32.load offset=320
            br_if 0 (;@4;)
            local.get 4
            f32.load offset=56
            local.set 15
            local.get 3
            local.get 4
            i64.load offset=4 align=4
            i64.store offset=24
            local.get 3
            local.get 4
            i32.store offset=76
            local.get 3
            local.get 15
            f32.store offset=72
            local.get 3
            local.get 3
            i32.const -64
            i32.sub
            i32.store offset=68
            local.get 2
            i32.load offset=16
            local.tee 4
            i32.eqz
            br_if 2 (;@2;)
            local.get 4
            local.get 3
            i32.const 76
            i32.add
            local.get 3
            i32.const 72
            i32.add
            local.get 3
            i32.const 24
            i32.add
            local.get 3
            i32.const 68
            i32.add
            local.get 4
            i32.load
            i32.load offset=24
            call_indirect (type 10)
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 0
          i32.load offset=64
          local.tee 5
          if  ;; label = @4
            local.get 18
            i32.wrap_i64
            local.set 4
            local.get 18
            i64.const 32
            i64.shr_u
            local.tee 18
            i32.wrap_i64
            local.set 10
            local.get 0
            i32.load offset=60
            local.tee 11
            local.get 5
            i32.const 2
            i32.shl
            i32.add
            local.set 14
            loop  ;; label = @5
              local.get 11
              i32.load
              local.tee 5
              i32.const 0
              i32.lt_s
              br_if 4 (;@1;)
              local.get 5
              local.get 0
              i32.load
              local.tee 8
              i32.load offset=504
              i32.ge_s
              br_if 4 (;@1;)
              local.get 8
              i32.load offset=500
              local.get 5
              i32.const 192
              i32.mul
              i32.add
              local.tee 12
              i64.load offset=4 align=4
              local.tee 17
              i64.const 32
              i64.shr_u
              local.tee 19
              i32.wrap_i64
              local.set 6
              block  ;; label = @6
                local.get 4
                local.get 17
                i32.wrap_i64
                local.tee 7
                i32.eq
                if  ;; label = @7
                  local.get 4
                  local.set 5
                  local.get 10
                  local.set 8
                  local.get 18
                  local.get 19
                  i64.eq
                  br_if 1 (;@6;)
                end
                local.get 10
                local.get 6
                local.get 6
                local.get 10
                i32.gt_u
                select
                local.tee 8
                local.get 7
                local.get 4
                local.get 4
                local.get 7
                i32.lt_u
                select
                local.tee 5
                i32.ge_u
                br_if 0 (;@6;)
                i32.const 1868320
                i64.load
                local.tee 17
                i32.wrap_i64
                local.set 5
                local.get 17
                i64.const 32
                i64.shr_u
                i32.wrap_i64
                local.set 8
              end
              block  ;; label = @6
                local.get 5
                local.get 8
                i32.eq
                if  ;; label = @7
                  f32.const 0x0p+0 (;=0;)
                  local.set 16
                  local.get 0
                  f32.load offset=72
                  local.get 0
                  i32.load offset=96
                  local.tee 9
                  if (result f32)  ;; label = @8
                    local.get 9
                    f32.load offset=48
                  else
                    f32.const 0x0p+0 (;=0;)
                  end
                  f32.add
                  local.get 0
                  i32.load offset=100
                  local.tee 9
                  if (result f32)  ;; label = @8
                    local.get 9
                    f32.load offset=48
                  else
                    f32.const 0x0p+0 (;=0;)
                  end
                  f32.add
                  f32.const 0x0p+0 (;=0;)
                  f32.ne
                  br_if 1 (;@6;)
                end
                block  ;; label = @7
                  local.get 1
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 12
                  i32.load8_u offset=181
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 15
                  f32.const 0x0p+0 (;=0;)
                  f32.ne
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    local.get 7
                    local.get 0
                    i32.load offset=16
                    local.tee 13
                    i32.eq
                    local.get 0
                    i32.load offset=32
                    local.tee 9
                    local.get 6
                    i32.eq
                    i32.and
                    br_if 0 (;@8;)
                    local.get 6
                    local.get 9
                    local.get 6
                    local.get 9
                    i32.lt_u
                    select
                    local.tee 6
                    local.get 13
                    local.get 7
                    local.get 7
                    local.get 13
                    i32.lt_u
                    select
                    local.tee 7
                    i32.ge_u
                    br_if 0 (;@8;)
                    i32.const 1868320
                    i64.load
                    local.tee 17
                    i32.wrap_i64
                    local.set 7
                    local.get 17
                    i64.const 32
                    i64.shr_u
                    i32.wrap_i64
                    local.set 6
                  end
                  local.get 6
                  local.get 7
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 3
                  local.get 7
                  i64.extend_i32_u
                  local.get 6
                  i64.extend_i32_u
                  i64.const 32
                  i64.shl
                  i64.or
                  local.tee 17
                  i64.store offset=16
                  local.get 3
                  local.get 17
                  i64.store offset=8
                  local.get 3
                  i32.const 24
                  i32.add
                  local.get 0
                  local.get 3
                  i32.const 8
                  i32.add
                  local.get 12
                  local.get 15
                  f32.const 0x0p+0 (;=0;)
                  i32.const 1
                  i32.const 1
                  call $fn_1660
                  local.get 15
                  local.get 3
                  f32.load offset=48
                  local.get 3
                  f32.load offset=40
                  f32.sub
                  f32.sub
                  local.set 15
                end
                local.get 3
                f32.load offset=64
                local.set 16
                local.get 3
                local.get 12
                i32.store offset=76
                local.get 3
                local.get 5
                i64.extend_i32_u
                local.get 8
                i64.extend_i32_u
                i64.const 32
                i64.shl
                i64.or
                i64.store offset=24
                local.get 3
                local.get 15
                local.get 16
                f32.add
                local.tee 15
                f32.store offset=72
                local.get 3
                local.get 3
                i32.const -64
                i32.sub
                i32.store offset=68
                local.get 2
                i32.load offset=16
                local.tee 5
                i32.eqz
                br_if 4 (;@2;)
                local.get 5
                local.get 3
                i32.const 76
                i32.add
                local.get 3
                i32.const 72
                i32.add
                local.get 3
                i32.const 24
                i32.add
                local.get 3
                i32.const 68
                i32.add
                local.get 5
                i32.load
                i32.load offset=24
                call_indirect (type 10)
                i32.eqz
                br_if 3 (;@3;)
              end
              local.get 11
              i32.const 4
              i32.add
              local.tee 11
              local.get 14
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 15
          local.get 3
          f32.load offset=64
          f32.add
          local.set 15
          block  ;; label = @4
            local.get 0
            i32.load offset=96
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load
            i32.load offset=320
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 3
            local.get 1
            i64.load offset=4 align=4
            i64.store offset=24
            local.get 3
            local.get 1
            i32.store offset=76
            local.get 3
            local.get 15
            f32.store offset=72
            local.get 3
            local.get 3
            i32.const -64
            i32.sub
            i32.store offset=68
            local.get 2
            i32.load offset=16
            local.tee 1
            i32.eqz
            br_if 2 (;@2;)
            local.get 1
            local.get 3
            i32.const 76
            i32.add
            local.get 3
            i32.const 72
            i32.add
            local.get 3
            i32.const 24
            i32.add
            local.get 3
            i32.const 68
            i32.add
            local.get 1
            i32.load
            i32.load offset=24
            call_indirect (type 10)
            drop
          end
          local.get 0
          i32.load offset=100
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load
          i32.load offset=320
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          local.get 1
          i64.load offset=4 align=4
          i64.store offset=24
          local.get 3
          local.get 1
          i32.store offset=76
          local.get 3
          local.get 15
          f32.store offset=72
          local.get 3
          local.get 3
          i32.const -64
          i32.sub
          i32.store offset=68
          local.get 2
          i32.load offset=16
          local.tee 0
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          local.get 3
          i32.const 76
          i32.add
          local.get 3
          i32.const 72
          i32.add
          local.get 3
          i32.const 24
          i32.add
          local.get 3
          i32.const 68
          i32.add
          local.get 0
          i32.load
          i32.load offset=24
          call_indirect (type 10)
          drop
        end
        local.get 3
        i32.const 80
        i32.add
        global.set 0
        return
      end
      call $fn_237
    end
    unreachable)
  ;; Function 1085
  ;; Public source: skia::textlayout::Cluster::runOrNull(skia::textlayout::ParagraphImpl*) const | modules/skparagraph/src/Run.cpp | match: exact
  (func $fn_1085 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 0
      local.get 1
      i32.load offset=504
      local.tee 3
      i32.lt_u
      if (result i32)  ;; label = @2
        local.get 0
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 0
        local.get 3
        i32.ge_s
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=500
        local.get 0
        i32.const 192
        i32.mul
        i32.add
      else
        i32.const 0
      end
      return
    end
    unreachable)
  ;; Function 1086
  ;; Public source: SkCodec::applyColorXform(void*, void const*, int) const | src/codec/SkCodec.cpp | match: exact
  ;; Initial table slot: 5797
  (func $fn_1086 (type 6) (param i32 i32 i32 i32)
    local.get 2
    local.get 0
    i32.load offset=144
    local.get 0
    i32.load offset=24
    local.get 1
    local.get 0
    i32.load offset=204
    local.get 0
    i32.load offset=1168
    local.get 0
    i32.load offset=1164
    local.get 3
    call $via_images_deferred_from_encoded_data_3325
    drop)
  ;; Function 1087
  ;; Public source: WebPMuxNumChunks | third_party/externals/libwebp/src/mux/muxread.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  ;; Direct callers in the API: pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_1087 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    i32.const -1
    local.set 3
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.const 6
          i32.gt_u
          br_if 0 (;@3;)
          i32.const 1
          local.get 1
          i32.shl
          i32.const 104
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load
          local.get 1
          call $via_image_encode_to_bytes_2336
          local.set 0
          br 1 (;@2;)
        end
        i32.const 10
        local.set 4
        local.get 1
        i32.const 8
        i32.le_u
        if (result i32)  ;; label = @3
          local.get 1
          i32.const 2
          i32.shl
          i32.const 842260
          i32.add
          i32.load
        else
          i32.const 24
        end
        local.get 0
        i32.add
        block  ;; label = @3
          i32.const 842132
          i32.load
          local.tee 3
          i32.const 10
          i32.eq
          br_if 0 (;@3;)
          i32.const 0
          local.set 0
          loop  ;; label = @4
            local.get 1
            local.get 3
            i32.eq
            if  ;; label = @5
              local.get 0
              local.set 4
              br 2 (;@3;)
            end
            local.get 0
            i32.const 12
            i32.mul
            local.get 0
            i32.const 1
            i32.add
            local.set 0
            i32.const 842128
            i32.add
            i32.load offset=16
            local.tee 3
            i32.const 10
            i32.ne
            br_if 0 (;@4;)
          end
        end
        i32.load
        local.tee 1
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 0
          br 1 (;@2;)
        end
        i32.const 0
        local.set 0
        local.get 4
        i32.const 12
        i32.mul
        i32.const 842128
        i32.add
        i32.load
        local.tee 4
        i32.eqz
        if  ;; label = @3
          loop  ;; label = @4
            local.get 0
            i32.const 1
            i32.add
            local.set 0
            local.get 1
            i32.load offset=16
            local.tee 1
            br_if 0 (;@4;)
            br 2 (;@2;)
          end
          unreachable
        end
        loop  ;; label = @3
          local.get 0
          local.get 1
          i32.load
          local.get 4
          i32.eq
          i32.add
          local.set 0
          local.get 1
          i32.load offset=16
          local.tee 1
          br_if 0 (;@3;)
        end
      end
      local.get 2
      local.get 0
      i32.store
      i32.const 1
      local.set 3
    end
    local.get 3)
  ;; Function 1088
  ;; Public source: WebPRescalerImport | third_party/externals/libwebp/src/utils/rescaler_utils.c | match: exact
  (func $fn_1088 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.const -64
      i32.sub
      local.set 6
      loop  ;; label = @2
        local.get 6
        i32.load
        local.get 0
        i32.load offset=56
        i32.lt_s
        if  ;; label = @3
          local.get 0
          i32.load offset=24
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
        end
        local.get 0
        i32.load offset=4
        if  ;; label = @3
          local.get 0
          local.get 0
          i64.load offset=76 align=4
          i64.const 32
          i64.rotl
          i64.store offset=76 align=4
        end
        local.get 0
        local.get 2
        i32.const 1868260
        i32.const 1868256
        local.get 0
        i32.load
        select
        i32.load
        call_indirect (type 2)
        block  ;; label = @3
          local.get 0
          i32.load offset=4
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=52
          local.get 0
          i32.load offset=8
          i32.mul
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=76
          local.set 7
          local.get 0
          i32.load offset=80
          local.set 8
          i32.const 0
          local.set 4
          loop  ;; label = @4
            local.get 7
            local.get 4
            i32.const 2
            i32.shl
            local.tee 9
            i32.add
            local.tee 10
            local.get 10
            i32.load
            local.get 8
            local.get 9
            i32.add
            i32.load
            i32.add
            i32.store
            local.get 4
            i32.const 1
            i32.add
            local.tee 4
            local.get 0
            i32.load offset=52
            local.get 0
            i32.load offset=8
            i32.mul
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        local.get 0
        local.get 0
        i32.load offset=60
        i32.const 1
        i32.add
        i32.store offset=60
        local.get 0
        local.get 0
        i32.load offset=24
        local.get 0
        i32.load offset=32
        i32.sub
        i32.store offset=24
        local.get 2
        local.get 3
        i32.add
        local.set 2
        local.get 5
        i32.const 1
        i32.add
        local.tee 5
        local.get 1
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 1
      local.set 5
    end
    local.get 5)
  ;; Function 1089
  ;; Public source: PopulationCost | third_party/externals/libwebp/src/enc/histogram_enc.c | match: exact
  (func $fn_1089 (type 121) (param i32 i32 i32 i32) (result f32)
    (local i32 f32 f32 v128 v128)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    local.get 1
    local.get 4
    i32.const 28
    i32.add
    local.get 4
    i32.const 1868108
    i32.load
    call_indirect (type 6)
    local.get 4
    i32.load offset=36
    local.set 0
    local.get 2
    if  ;; label = @1
      local.get 2
      i32.const -1
      local.get 4
      i32.load offset=44
      local.get 0
      i32.const 1
      i32.ne
      select
      i32.store
    end
    local.get 3
    local.get 4
    i32.load offset=16
    local.tee 1
    local.get 4
    i32.load offset=20
    local.tee 2
    i32.or
    i32.const 0
    i32.ne
    i32.store8
    block (result f32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.const 4
        i32.gt_s
        if  ;; label = @3
          f32.const 0x1.410624p-1 (;=0.627;)
          local.set 5
          br 1 (;@2;)
        end
        f32.const 0x0p+0 (;=0;)
        local.get 0
        i32.const 2
        i32.lt_s
        br_if 1 (;@1;)
        drop
        f32.const 0x1.e66666p-1 (;=0.95;)
        local.set 5
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.const 2
            i32.sub
            br_table 0 (;@4;) 2 (;@2;) 1 (;@3;)
          end
          local.get 4
          i32.load offset=32
          f32.convert_i32_u
          f32.const 0x1.fae148p-1 (;=0.99;)
          f32.mul
          local.get 4
          f32.load offset=28
          f32.const 0x1.47ae14p-7 (;=0.01;)
          f32.mul
          f32.add
          br 2 (;@1;)
        end
        f32.const 0x1.666666p-1 (;=0.7;)
        local.set 5
      end
      f32.const 0x1p+0 (;=1;)
      local.get 5
      f32.sub
      local.get 4
      f32.load offset=28
      local.tee 6
      f32.mul
      local.get 5
      local.get 4
      i32.load offset=32
      f32.convert_i32_u
      local.tee 5
      local.get 5
      f32.add
      local.get 4
      i32.load offset=40
      f32.convert_i32_u
      f32.sub
      f32.mul
      f32.add
      local.tee 5
      local.get 6
      local.get 5
      local.get 6
      f32.gt
      select
    end
    local.get 4
    i32.const 12
    i32.add
    local.get 4
    v128.load64_zero
    local.tee 7
    v128.load32_lane 0
    local.set 8
    local.get 4
    i32.load offset=8
    local.set 0
    local.get 4
    i32.const 48
    i32.add
    global.set 0
    local.get 1
    f32.convert_i32_s
    f32.const 0x1.a4p+1 (;=3.28125;)
    f32.mul
    local.get 0
    f32.convert_i32_s
    f32.const 0x1.ccp+0 (;=1.79688;)
    f32.mul
    local.get 7
    local.get 2
    i32x4.replace_lane 1
    f32x4.convert_i32x4_s
    v128.const i32x4 0x3fc80000 0x3f340000 0x00000000 0x00000000
    f32x4.mul
    local.get 8
    f32x4.convert_i32x4_s
    v128.const i32x4 0x3e700000 0x40250000 0x00000000 0x00000000
    f32x4.mul
    f32x4.add
    local.tee 7
    f32x4.extract_lane 0
    f32.const 0x1.7f3334p+5 (;=47.9;)
    f32.add
    local.get 7
    f32x4.extract_lane 1
    f32.add
    f32.add
    f32.add
    f32.add)
  ;; Function 1090
  ;; Public source: FilterLoop24_C | third_party/externals/libwebp/src/dsp/dec.c | match: exact
  (func $fn_1090 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.const 3
    i32.mul
    local.set 16
    i32.const 0
    local.get 1
    i32.sub
    local.set 17
    local.get 1
    i32.const -3
    i32.mul
    local.set 18
    i32.const 0
    local.get 1
    i32.const 2
    i32.shl
    i32.sub
    local.set 19
    i32.const 0
    local.get 1
    i32.const 1
    i32.shl
    local.tee 20
    i32.sub
    local.set 21
    local.get 4
    i32.const 1
    i32.shl
    i32.const 1
    i32.or
    local.set 22
    i32.const 1827976
    i32.load
    local.set 23
    i32.const 1827984
    i32.load
    local.set 10
    i32.const 1827980
    i32.load
    local.set 12
    i32.const 1827988
    i32.load
    local.set 8
    loop  ;; label = @1
      local.get 3
      local.set 4
      block  ;; label = @2
        local.get 8
        local.get 0
        local.get 21
        i32.add
        local.tee 24
        i32.load8_u
        local.tee 9
        local.get 0
        local.get 1
        i32.add
        local.tee 25
        i32.load8_u
        local.tee 11
        i32.sub
        local.tee 14
        i32.add
        i32.load8_u
        local.get 8
        local.get 0
        local.get 17
        i32.add
        local.tee 15
        i32.load8_u
        local.tee 3
        local.get 0
        i32.load8_u
        local.tee 13
        i32.sub
        i32.add
        i32.load8_u
        i32.const 2
        i32.shl
        i32.add
        local.get 22
        i32.gt_s
        br_if 0 (;@2;)
        local.get 5
        local.get 8
        local.get 0
        local.get 19
        i32.add
        i32.load8_u
        local.get 0
        local.get 18
        i32.add
        i32.load8_u
        local.tee 7
        i32.sub
        i32.add
        i32.load8_u
        i32.lt_s
        br_if 0 (;@2;)
        local.get 5
        local.get 8
        local.get 7
        local.get 9
        i32.sub
        i32.add
        i32.load8_u
        i32.lt_u
        br_if 0 (;@2;)
        local.get 5
        local.get 8
        local.get 9
        local.get 3
        i32.sub
        i32.add
        i32.load8_u
        local.tee 26
        i32.lt_u
        br_if 0 (;@2;)
        local.get 5
        local.get 8
        local.get 0
        local.get 16
        i32.add
        i32.load8_u
        local.get 0
        local.get 20
        i32.add
        i32.load8_u
        local.tee 7
        i32.sub
        i32.add
        i32.load8_u
        i32.lt_u
        br_if 0 (;@2;)
        local.get 5
        local.get 8
        local.get 7
        local.get 11
        i32.sub
        i32.add
        i32.load8_u
        i32.lt_u
        br_if 0 (;@2;)
        local.get 5
        local.get 8
        local.get 11
        local.get 13
        i32.sub
        i32.add
        i32.load8_u
        local.tee 27
        i32.lt_u
        br_if 0 (;@2;)
        local.get 13
        local.get 3
        i32.sub
        i32.const 3
        i32.mul
        local.set 7
        local.get 6
        local.get 26
        i32.ge_s
        local.get 6
        local.get 27
        i32.ge_u
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 12
          local.get 7
          local.get 14
          local.get 23
          i32.add
          i32.load8_s
          i32.add
          local.tee 9
          i32.const 4
          i32.add
          i32.const 3
          i32.shr_s
          i32.add
          i32.load8_s
          local.set 11
          local.get 15
          local.get 12
          local.get 9
          i32.const 3
          i32.add
          i32.const 3
          i32.shr_s
          i32.add
          i32.load8_s
          local.get 3
          local.get 10
          i32.add
          i32.add
          i32.load8_u
          i32.store8
          local.get 0
          local.get 10
          local.get 13
          local.get 11
          i32.sub
          i32.add
          i32.load8_u
          i32.store8
          br 1 (;@2;)
        end
        local.get 12
        local.get 7
        i32.const 3
        i32.add
        i32.const 3
        i32.shr_s
        i32.add
        i32.load8_s
        local.set 14
        local.get 24
        local.get 9
        local.get 10
        local.get 12
        local.get 7
        i32.const 4
        i32.add
        i32.const 3
        i32.shr_s
        i32.add
        i32.load8_s
        local.tee 9
        i32.const 1
        i32.add
        i32.const 1
        i32.shr_s
        local.tee 7
        i32.add
        i32.add
        i32.load8_u
        i32.store8
        local.get 15
        local.get 14
        local.get 3
        local.get 10
        i32.add
        i32.add
        i32.load8_u
        i32.store8
        local.get 0
        local.get 10
        local.get 13
        local.get 9
        i32.sub
        i32.add
        i32.load8_u
        i32.store8
        local.get 25
        local.get 10
        local.get 11
        local.get 7
        i32.sub
        i32.add
        i32.load8_u
        i32.store8
      end
      local.get 4
      i32.const 1
      i32.sub
      local.set 3
      local.get 0
      local.get 2
      i32.add
      local.set 0
      local.get 4
      i32.const 1
      i32.gt_u
      br_if 0 (;@1;)
    end)
  ;; Function 1091
  ;; Public source: emit_dht | third_party/externals/libjpeg-turbo/src/jcmarker.c | match: exact
  (func $fn_1091 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.const 16
    i32.add
    local.get 1
    local.get 2
    select
    local.set 3
    local.get 0
    i32.const 104
    i32.const 88
    local.get 2
    select
    i32.add
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    i32.load
    local.tee 1
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 2
      local.get 3
      i32.store offset=24
      local.get 2
      i32.const 50
      i32.store offset=20
      local.get 0
      local.get 0
      i32.load
      i32.load
      call_indirect (type 0)
    end
    local.get 1
    i32.load offset=276
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.load offset=24
      local.tee 2
      local.get 2
      i32.load
      local.tee 5
      i32.const 1
      i32.add
      i32.store
      local.get 5
      i32.const 255
      i32.store8
      local.get 2
      local.get 2
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 5
      i32.store offset=4
      block  ;; label = @2
        local.get 5
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 2
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 2
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=24
      local.tee 2
      local.get 2
      i32.load
      local.tee 5
      i32.const 1
      i32.add
      i32.store
      local.get 5
      i32.const 196
      i32.store8
      local.get 2
      local.get 2
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 5
      i32.store offset=4
      block  ;; label = @2
        local.get 5
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 2
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 2
        i32.load
        call_indirect (type 0)
      end
      local.get 1
      i32.load8_u offset=16
      local.set 5
      local.get 1
      i32.load8_u offset=15
      local.set 4
      local.get 1
      i32.load8_u offset=14
      local.set 6
      local.get 1
      i32.load8_u offset=13
      local.set 7
      local.get 1
      i32.load8_u offset=12
      local.set 8
      local.get 1
      i32.load8_u offset=11
      local.set 9
      local.get 1
      i32.load8_u offset=10
      local.set 10
      local.get 1
      i32.load8_u offset=9
      local.set 11
      local.get 1
      i32.load8_u offset=8
      local.set 12
      local.get 1
      i32.load8_u offset=7
      local.set 13
      local.get 1
      i32.load8_u offset=6
      local.set 14
      local.get 1
      i32.load8_u offset=5
      local.set 15
      local.get 1
      i32.load8_u offset=4
      local.set 16
      local.get 1
      i32.load8_u offset=3
      local.set 17
      local.get 1
      i32.load8_u offset=2
      local.set 18
      local.get 1
      i32.load8_u offset=1
      local.set 19
      local.get 0
      i32.load offset=24
      local.tee 2
      local.get 2
      i32.load
      local.tee 20
      i32.const 1
      i32.add
      i32.store
      local.get 20
      local.get 5
      local.get 4
      local.get 6
      local.get 7
      local.get 8
      local.get 9
      local.get 10
      local.get 11
      local.get 12
      local.get 13
      local.get 14
      local.get 15
      local.get 16
      local.get 17
      local.get 18
      local.get 19
      i32.add
      i32.add
      i32.add
      i32.add
      i32.add
      i32.add
      i32.add
      i32.add
      i32.add
      i32.add
      i32.add
      i32.add
      i32.add
      i32.add
      i32.add
      local.tee 5
      i32.const 19
      i32.add
      local.tee 4
      i32.const 8
      i32.shr_u
      i32.store8
      local.get 2
      local.get 2
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 6
      i32.store offset=4
      block  ;; label = @2
        local.get 6
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 2
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 2
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=24
      local.tee 2
      local.get 2
      i32.load
      local.tee 6
      i32.const 1
      i32.add
      i32.store
      local.get 6
      local.get 4
      i32.store8
      local.get 2
      local.get 2
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 4
      i32.store offset=4
      block  ;; label = @2
        local.get 4
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 2
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 2
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=24
      local.tee 2
      local.get 2
      i32.load
      local.tee 4
      i32.const 1
      i32.add
      i32.store
      local.get 4
      local.get 3
      i32.store8
      local.get 2
      local.get 2
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 3
      i32.store offset=4
      block  ;; label = @2
        local.get 3
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 2
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 2
        i32.load
        call_indirect (type 0)
      end
      i32.const 1
      local.set 2
      loop  ;; label = @2
        local.get 1
        local.get 2
        i32.add
        i32.load8_u
        local.set 4
        local.get 0
        i32.load offset=24
        local.tee 3
        local.get 3
        i32.load
        local.tee 6
        i32.const 1
        i32.add
        i32.store
        local.get 6
        local.get 4
        i32.store8
        local.get 3
        local.get 3
        i32.load offset=4
        i32.const 1
        i32.sub
        local.tee 4
        i32.store offset=4
        block  ;; label = @3
          local.get 4
          br_if 0 (;@3;)
          local.get 0
          local.get 3
          i32.load offset=12
          call_indirect (type 1)
          br_if 0 (;@3;)
          local.get 0
          i32.load
          local.tee 3
          i32.const 24
          i32.store offset=20
          local.get 0
          local.get 3
          i32.load
          call_indirect (type 0)
        end
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        i32.const 17
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 5
      if  ;; label = @2
        local.get 1
        i32.const 17
        i32.add
        local.set 4
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 2
          local.get 4
          i32.add
          i32.load8_u
          local.set 6
          local.get 0
          i32.load offset=24
          local.tee 3
          local.get 3
          i32.load
          local.tee 7
          i32.const 1
          i32.add
          i32.store
          local.get 7
          local.get 6
          i32.store8
          local.get 3
          local.get 3
          i32.load offset=4
          i32.const 1
          i32.sub
          local.tee 6
          i32.store offset=4
          block  ;; label = @4
            local.get 6
            br_if 0 (;@4;)
            local.get 0
            local.get 3
            i32.load offset=12
            call_indirect (type 1)
            br_if 0 (;@4;)
            local.get 0
            i32.load
            local.tee 3
            i32.const 24
            i32.store offset=20
            local.get 0
            local.get 3
            i32.load
            call_indirect (type 0)
          end
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          local.get 5
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 1
      i32.const 1
      i32.store offset=276
    end)
  ;; Function 1092
  ;; Public source: jcopy_sample_rows | third_party/externals/libjpeg-turbo/src/jutils.c | match: exact
  (func $fn_1092 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32)
    block  ;; label = @1
      local.get 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.set 1
      local.get 2
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      local.set 3
      block  ;; label = @2
        local.get 4
        i32.const 3
        i32.and
        local.tee 6
        i32.eqz
        if  ;; label = @3
          local.get 4
          local.set 2
          br 1 (;@2;)
        end
        i32.const 0
        local.set 0
        local.get 4
        local.set 2
        loop  ;; label = @3
          local.get 5
          if  ;; label = @4
            local.get 3
            i32.load
            local.get 1
            i32.load
            local.get 5
            memory.copy
          end
          local.get 2
          i32.const 1
          i32.sub
          local.set 2
          local.get 3
          i32.const 4
          i32.add
          local.set 3
          local.get 1
          i32.const 4
          i32.add
          local.set 1
          local.get 0
          i32.const 1
          i32.add
          local.tee 0
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 4
      i32.const 4
      i32.lt_u
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 5
        i32.eqz
        local.tee 0
        i32.eqz
        if  ;; label = @3
          local.get 3
          i32.load
          local.get 1
          i32.load
          local.get 5
          memory.copy
        end
        local.get 0
        i32.eqz
        if  ;; label = @3
          local.get 3
          i32.load offset=4
          local.get 1
          i32.load offset=4
          local.get 5
          memory.copy
        end
        local.get 0
        i32.eqz
        if  ;; label = @3
          local.get 3
          i32.load offset=8
          local.get 1
          i32.load offset=8
          local.get 5
          memory.copy
        end
        local.get 0
        i32.eqz
        if  ;; label = @3
          local.get 3
          i32.load offset=12
          local.get 1
          i32.load offset=12
          local.get 5
          memory.copy
        end
        local.get 3
        i32.const 16
        i32.add
        local.set 3
        local.get 1
        i32.const 16
        i32.add
        local.set 1
        local.get 2
        i32.const 5
        i32.sub
        local.get 2
        i32.const 4
        i32.sub
        local.set 2
        i32.const -2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 1093
  ;; Public source: OT::CmapSubtable::get_glyph(unsigned int, unsigned int*, unsigned int) const | third_party/externals/harfbuzz/src/hb-face.cc (shared by several files) | match: likely
  (func $fn_1093 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.load16_u align=1
                  local.tee 3
                  i32.const 8
                  i32.shl
                  local.get 3
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.const 65535
                  i32.and
                  br_table 0 (;@7;) 6 (;@1;) 6 (;@1;) 6 (;@1;) 6 (;@1;) 6 (;@1;) 1 (;@6;) 6 (;@1;) 6 (;@1;) 6 (;@1;) 2 (;@5;) 6 (;@1;) 3 (;@4;) 4 (;@3;) 6 (;@1;)
                end
                local.get 1
                i32.const 255
                i32.gt_u
                br_if 5 (;@1;)
                local.get 0
                local.get 1
                i32.add
                i32.load8_u offset=6
                local.tee 0
                i32.eqz
                br_if 5 (;@1;)
                local.get 2
                local.get 0
                i32.store
                br 4 (;@2;)
              end
              local.get 1
              local.get 0
              i32.load16_u offset=6 align=1
              local.tee 1
              i32.const 8
              i32.shl
              local.get 1
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              i32.sub
              local.tee 1
              local.get 0
              i32.load16_u offset=8 align=1
              local.tee 3
              i32.const 8
              i32.shl
              local.get 3
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              i32.ge_u
              if (result i32)  ;; label = @6
                i32.const 810032
              else
                local.get 0
                local.get 1
                i32.const 1
                i32.shl
                i32.add
                i32.const 10
                i32.add
              end
              i32.load16_u align=1
              local.tee 0
              i32.eqz
              br_if 4 (;@1;)
              local.get 2
              local.get 0
              i32.const 8
              i32.shl
              local.get 0
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              i32.store
              br 3 (;@2;)
            end
            local.get 1
            local.get 0
            i32.load offset=12 align=1
            local.tee 1
            i32.const 24
            i32.shl
            local.get 1
            i32.const 65280
            i32.and
            i32.const 8
            i32.shl
            i32.or
            local.get 1
            i32.const 8
            i32.shr_u
            i32.const 65280
            i32.and
            local.get 1
            i32.const 24
            i32.shr_u
            i32.or
            i32.or
            i32.sub
            local.tee 3
            local.get 0
            i32.load offset=16 align=1
            local.tee 1
            i32.const 24
            i32.shl
            local.get 1
            i32.const 65280
            i32.and
            i32.const 8
            i32.shl
            i32.or
            local.get 1
            i32.const 8
            i32.shr_u
            i32.const 65280
            i32.and
            local.get 1
            i32.const 24
            i32.shr_u
            i32.or
            i32.or
            i32.ge_u
            if (result i32)  ;; label = @5
              i32.const 810032
            else
              local.get 0
              local.get 3
              i32.const 1
              i32.shl
              i32.add
              i32.const 20
              i32.add
            end
            i32.load16_u align=1
            local.tee 0
            i32.eqz
            br_if 3 (;@1;)
            local.get 2
            local.get 0
            i32.const 8
            i32.shl
            local.get 0
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            i32.store
            br 2 (;@2;)
          end
          block (result i32)  ;; label = @4
            i32.const 810691
            local.get 0
            i32.load offset=12 align=1
            local.tee 3
            i32.const 24
            i32.shl
            local.get 3
            i32.const 65280
            i32.and
            i32.const 8
            i32.shl
            i32.or
            local.get 3
            i32.const 8
            i32.shr_u
            i32.const 65280
            i32.and
            local.get 3
            i32.const 24
            i32.shr_u
            i32.or
            i32.or
            local.tee 3
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            drop
            local.get 0
            i32.const 16
            i32.add
            local.set 6
            local.get 3
            i32.const 1
            i32.sub
            local.set 0
            i32.const 0
            local.set 3
            loop  ;; label = @5
              block  ;; label = @6
                local.get 6
                local.get 0
                local.get 3
                i32.add
                i32.const 1
                i32.shr_u
                local.tee 4
                i32.const 12
                i32.mul
                i32.add
                local.tee 7
                i32.load align=1
                local.tee 5
                i32.const 24
                i32.shl
                local.get 5
                i32.const 65280
                i32.and
                i32.const 8
                i32.shl
                i32.or
                local.get 5
                i32.const 8
                i32.shr_u
                i32.const 65280
                i32.and
                local.get 5
                i32.const 24
                i32.shr_u
                i32.or
                i32.or
                local.get 1
                i32.le_u
                if  ;; label = @7
                  local.get 7
                  i32.load offset=4 align=1
                  local.tee 3
                  i32.const 24
                  i32.shl
                  local.get 3
                  i32.const 65280
                  i32.and
                  i32.const 8
                  i32.shl
                  i32.or
                  local.get 3
                  i32.const 8
                  i32.shr_u
                  i32.const 65280
                  i32.and
                  local.get 3
                  i32.const 24
                  i32.shr_u
                  i32.or
                  i32.or
                  local.get 1
                  i32.lt_u
                  if  ;; label = @8
                    local.get 4
                    i32.const 1
                    i32.add
                    local.set 3
                    br 2 (;@6;)
                  end
                  local.get 6
                  local.get 4
                  i32.const 12
                  i32.mul
                  i32.add
                  br 3 (;@4;)
                end
                local.get 4
                i32.const 1
                i32.sub
                local.set 0
              end
              local.get 0
              local.get 3
              i32.ge_s
              br_if 0 (;@5;)
            end
            i32.const 810691
          end
          local.tee 3
          i32.load align=1
          local.tee 0
          i32.const 24
          i32.shl
          local.get 0
          i32.const 65280
          i32.and
          i32.const 8
          i32.shl
          i32.or
          local.get 0
          i32.const 8
          i32.shr_u
          i32.const 65280
          i32.and
          local.get 0
          i32.const 24
          i32.shr_u
          i32.or
          i32.or
          local.tee 4
          local.get 3
          i32.load offset=4 align=1
          local.tee 0
          i32.const 24
          i32.shl
          local.get 0
          i32.const 65280
          i32.and
          i32.const 8
          i32.shl
          i32.or
          local.get 0
          i32.const 8
          i32.shr_u
          i32.const 65280
          i32.and
          local.get 0
          i32.const 24
          i32.shr_u
          i32.or
          i32.or
          i32.gt_u
          br_if 2 (;@1;)
          local.get 1
          local.get 4
          i32.sub
          local.get 3
          i32.load offset=8 align=1
          local.tee 0
          i32.const 24
          i32.shl
          local.get 0
          i32.const 65280
          i32.and
          i32.const 8
          i32.shl
          i32.or
          local.get 0
          i32.const 8
          i32.shr_u
          i32.const 65280
          i32.and
          local.get 0
          i32.const 24
          i32.shr_u
          i32.or
          i32.or
          i32.add
          local.tee 0
          i32.eqz
          br_if 2 (;@1;)
          local.get 2
          local.get 0
          i32.store
          br 1 (;@2;)
        end
        block (result i32)  ;; label = @3
          i32.const 810691
          local.get 0
          i32.load offset=12 align=1
          local.tee 3
          i32.const 24
          i32.shl
          local.get 3
          i32.const 65280
          i32.and
          i32.const 8
          i32.shl
          i32.or
          local.get 3
          i32.const 8
          i32.shr_u
          i32.const 65280
          i32.and
          local.get 3
          i32.const 24
          i32.shr_u
          i32.or
          i32.or
          local.tee 3
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          drop
          local.get 0
          i32.const 16
          i32.add
          local.set 6
          local.get 3
          i32.const 1
          i32.sub
          local.set 0
          i32.const 0
          local.set 3
          loop  ;; label = @4
            block  ;; label = @5
              local.get 6
              local.get 0
              local.get 3
              i32.add
              i32.const 1
              i32.shr_u
              local.tee 4
              i32.const 12
              i32.mul
              i32.add
              local.tee 7
              i32.load align=1
              local.tee 5
              i32.const 24
              i32.shl
              local.get 5
              i32.const 65280
              i32.and
              i32.const 8
              i32.shl
              i32.or
              local.get 5
              i32.const 8
              i32.shr_u
              i32.const 65280
              i32.and
              local.get 5
              i32.const 24
              i32.shr_u
              i32.or
              i32.or
              local.get 1
              i32.le_u
              if  ;; label = @6
                local.get 7
                i32.load offset=4 align=1
                local.tee 3
                i32.const 24
                i32.shl
                local.get 3
                i32.const 65280
                i32.and
                i32.const 8
                i32.shl
                i32.or
                local.get 3
                i32.const 8
                i32.shr_u
                i32.const 65280
                i32.and
                local.get 3
                i32.const 24
                i32.shr_u
                i32.or
                i32.or
                local.get 1
                i32.lt_u
                if  ;; label = @7
                  local.get 4
                  i32.const 1
                  i32.add
                  local.set 3
                  br 2 (;@5;)
                end
                local.get 6
                local.get 4
                i32.const 12
                i32.mul
                i32.add
                br 3 (;@3;)
              end
              local.get 4
              i32.const 1
              i32.sub
              local.set 0
            end
            local.get 0
            local.get 3
            i32.ge_s
            br_if 0 (;@4;)
          end
          i32.const 810691
        end
        i32.load offset=8 align=1
        local.tee 0
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        local.get 0
        i32.const 24
        i32.shl
        local.get 0
        i32.const 65280
        i32.and
        i32.const 8
        i32.shl
        i32.or
        local.get 0
        i32.const 8
        i32.shr_u
        i32.const 65280
        i32.and
        local.get 0
        i32.const 24
        i32.shr_u
        i32.or
        i32.or
        i32.store
      end
      i32.const 1
      local.set 9
    end
    local.get 8
    i32.const 32
    i32.add
    global.set 0
    local.get 9)
  ;; Function 1094
  ;; Public source: OT::CmapSubtableFormat4::accelerator_t::get_glyph(unsigned int, unsigned int*) const | third_party/externals/harfbuzz/src/hb-face.cc (shared by several files) | match: exact
  (func $fn_1094 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=20
    local.tee 6
    i32.const 0
    i32.le_s
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    i32.load
    local.set 9
    local.get 6
    i32.const 1
    i32.sub
    local.set 3
    block  ;; label = @1
      loop  ;; label = @2
        local.get 3
        local.get 4
        i32.add
        local.tee 7
        i32.const 1
        i32.shr_u
        local.set 8
        block  ;; label = @3
          local.get 9
          local.get 7
          i32.const -2
          i32.and
          local.tee 5
          i32.add
          local.tee 10
          i32.load16_u align=1
          local.tee 11
          i32.const 8
          i32.shl
          local.get 11
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          local.get 1
          i32.ge_u
          if  ;; label = @4
            local.get 1
            local.get 10
            local.get 6
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u offset=2 align=1
            local.tee 3
            i32.const 8
            i32.shl
            local.get 3
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            i32.ge_u
            br_if 3 (;@1;)
            local.get 8
            i32.const 1
            i32.sub
            local.set 3
            br 1 (;@3;)
          end
          local.get 8
          i32.const 1
          i32.add
          local.set 4
        end
        local.get 3
        local.get 4
        i32.ge_s
        br_if 0 (;@2;)
      end
      i32.const 0
      return
    end
    block  ;; label = @1
      block (result i32)  ;; label = @2
        local.get 0
        i32.load offset=12
        local.get 5
        i32.add
        i32.load16_u align=1
        local.tee 3
        i32.eqz
        if  ;; label = @3
          local.get 1
          local.get 0
          i32.load offset=8
          local.get 5
          i32.add
          i32.load16_u align=1
          local.tee 0
          i32.const 8
          i32.shl
          local.get 0
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          i32.add
          br 1 (;@2;)
        end
        i32.const 0
        local.set 4
        local.get 1
        local.get 6
        i32.sub
        local.get 7
        i32.const 1
        i32.shr_s
        i32.add
        local.get 3
        i32.const 8
        i32.shl
        local.get 3
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65534
        i32.and
        i32.const 1
        i32.shr_u
        i32.add
        local.get 0
        i32.load offset=4
        local.get 5
        i32.add
        i32.load16_u align=1
        local.tee 1
        i32.const 8
        i32.shl
        local.get 1
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        i32.sub
        local.tee 1
        local.get 0
        i32.load offset=24
        i32.ge_u
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=16
        local.get 1
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u align=1
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=8
        local.get 5
        i32.add
        i32.load16_u align=1
        local.tee 0
        i32.const 8
        i32.shl
        local.get 0
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        local.get 1
        i32.const 8
        i32.shl
        local.get 1
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        i32.add
      end
      i32.const 65535
      i32.and
      local.tee 0
      i32.eqz
      if  ;; label = @2
        i32.const 0
        return
      end
      local.get 2
      local.get 0
      i32.store
      i32.const 1
      local.set 4
    end
    local.get 4)
  ;; Function 1095
  (func $fn_1095 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    block (result i32)  ;; label = @1
      local.get 1
      i32.const 0
      local.get 1
      i32.const 0
      i32.gt_s
      select
      local.set 4
      local.get 0
      local.tee 3
      i32.load
      local.tee 1
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        block  ;; label = @3
          local.get 2
          if  ;; label = @4
            local.get 4
            local.get 0
            i32.load offset=4
            local.tee 0
            local.get 0
            local.get 4
            i32.lt_u
            select
            local.tee 0
            local.get 1
            i32.gt_u
            br_if 1 (;@3;)
            local.get 0
            local.get 1
            i32.const 2
            i32.shr_u
            i32.lt_u
            br_if 1 (;@3;)
            i32.const 1
            br 3 (;@1;)
          end
          i32.const 1
          local.get 1
          local.get 4
          i32.ge_u
          br_if 2 (;@1;)
          drop
          local.get 1
          local.set 0
          loop  ;; label = @4
            local.get 4
            local.get 0
            local.get 0
            i32.const 1
            i32.shr_u
            i32.add
            i32.const 8
            i32.add
            local.tee 0
            i32.gt_u
            br_if 0 (;@4;)
          end
        end
        block (result i32)  ;; label = @3
          local.get 0
          i32.const 82595525
          i32.ge_u
          if  ;; label = @4
            local.get 1
            i32.const -1
            i32.xor
            local.set 0
            i32.const 0
            br 1 (;@3;)
          end
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.eqz
              if  ;; label = @6
                i32.const 0
                local.set 2
                local.get 1
                i32.const 1
                i32.sub
                i32.const -3
                i32.gt_u
                br_if 1 (;@5;)
                local.get 3
                i32.load offset=8
                call $free
                br 1 (;@5;)
              end
              local.get 3
              i32.load offset=8
              local.set 2
              block  ;; label = @6
                local.get 1
                if (result i32)  ;; label = @7
                  local.get 2
                else
                  local.get 2
                  br_if 1 (;@6;)
                  i32.const 0
                end
                local.get 0
                i32.const 52
                i32.mul
                call $fn_229
                local.tee 2
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
              local.get 0
              i32.const 52
              i32.mul
              call $malloc
              local.tee 2
              i32.eqz
              br_if 1 (;@4;)
              local.get 3
              i32.load offset=4
              i32.const 52
              i32.mul
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              local.get 3
              i32.load offset=8
              local.get 1
              memory.copy
            end
            local.get 3
            local.get 2
            i32.store offset=8
            i32.const 1
            br 1 (;@3;)
          end
          i32.const 1
          local.get 0
          local.get 3
          i32.load
          local.tee 1
          i32.le_u
          br_if 2 (;@1;)
          drop
          local.get 1
          i32.const -1
          i32.xor
          local.set 0
          i32.const 0
        end
        local.set 5
        local.get 3
        local.get 0
        i32.store
      end
      local.get 5
    end
    local.tee 5
    if  ;; label = @1
      block  ;; label = @2
        local.get 4
        local.get 3
        i32.load offset=4
        local.tee 1
        i32.gt_u
        if  ;; label = @3
          loop  ;; label = @4
            local.get 3
            i32.load offset=8
            local.get 1
            i32.const 52
            i32.mul
            i32.add
            local.tee 0
            i32.const 1
            i32.atomic.store
            local.get 0
            i32.const 1
            i32.atomic.store8 offset=4
            local.get 0
            i32.const 0
            i32.atomic.store offset=8
            local.get 0
            i32.const 0
            i32.store offset=16
            local.get 0
            i32.const 1
            i32.store8 offset=12
            local.get 0
            i32.const 0
            i32.atomic.store offset=20
            local.get 0
            i32.const 0
            i32.store8 offset=48
            local.get 0
            i64.const 0
            i64.store offset=40 align=4
            local.get 0
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=24 align=4
            local.get 3
            local.get 3
            i32.load offset=4
            i32.const 1
            i32.add
            local.tee 1
            i32.store offset=4
            local.get 1
            local.get 4
            i32.lt_u
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 1
        local.get 4
        i32.le_u
        br_if 0 (;@2;)
        local.get 1
        local.get 4
        i32.sub
        local.set 2
        local.get 3
        i32.load offset=8
        local.get 1
        i32.const 52
        i32.mul
        i32.add
        local.set 1
        loop  ;; label = @3
          local.get 1
          i32.const 52
          i32.sub
          local.tee 0
          call $fn_267
          local.get 1
          i32.const 16
          i32.sub
          local.tee 6
          i32.load
          i32.const 1
          i32.sub
          i32.const -3
          i32.le_u
          if  ;; label = @4
            local.get 1
            i32.const 12
            i32.sub
            i32.const 0
            i32.store
            local.get 1
            i32.const 8
            i32.sub
            i32.load
            call $free
          end
          local.get 1
          i32.const 12
          i32.sub
          i32.const 0
          i32.store
          local.get 6
          i32.const 0
          i32.store
          local.get 1
          i32.const 8
          i32.sub
          i32.const 0
          i32.store
          local.get 1
          i32.const 28
          i32.sub
          local.tee 6
          i32.load
          i32.const 1
          i32.sub
          i32.const -3
          i32.le_u
          if  ;; label = @4
            local.get 1
            i32.const 24
            i32.sub
            i32.const 0
            i32.store
            local.get 1
            i32.const 20
            i32.sub
            i32.load
            call $free
          end
          local.get 1
          i32.const 24
          i32.sub
          i32.const 0
          i32.store
          local.get 6
          i32.const 0
          i32.store
          local.get 1
          i32.const 20
          i32.sub
          i32.const 0
          i32.store
          local.get 0
          local.set 1
          local.get 2
          i32.const 1
          i32.sub
          local.tee 2
          br_if 0 (;@3;)
        end
      end
      local.get 3
      local.get 4
      i32.store offset=4
    end
    local.get 5)
  ;; Function 1096
  ;; Public source: hb_buffer_t::unsafe_to_break(unsigned int, unsigned int) | third_party/externals/harfbuzz/src/hb-aat-layout.cc (shared by several files) | match: exact
  (func $fn_1096 (type 4) (param i32 i32 i32)
    (local i32)
    block  ;; label = @1
      local.get 2
      i32.const -1
      i32.ne
      local.get 2
      local.get 1
      i32.sub
      i32.const 255
      i32.gt_u
      i32.and
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.load offset=72
      local.tee 3
      local.get 2
      local.get 3
      i32.lt_u
      select
      local.tee 2
      local.get 1
      i32.sub
      i32.const 2
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.const 3
      local.get 1
      local.get 2
      i32.const 1
      i32.const 0
      call $fn_308
    end)
  ;; Function 1097
  ;; Public source: get_gsubgpos_table(hb_face_t*, unsigned int) | third_party/externals/harfbuzz/src/hb-ot-layout.cc | match: likely
  (func $fn_1097 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 1
      i32.const 1196445523
      i32.ne
      if  ;; label = @2
        local.get 1
        i32.const 1196643650
        i32.ne
        if  ;; label = @3
          i32.const 810032
          return
        end
        local.get 0
        i32.atomic.load offset=160
        local.tee 1
        br_if 1 (;@1;)
        local.get 0
        i32.const 160
        i32.add
        local.set 2
        loop  ;; label = @3
          local.get 0
          i32.load offset=56
          i32.eqz
          if  ;; label = @4
            i32.const 810032
            local.set 1
            br 3 (;@1;)
          end
          block  ;; label = @4
            local.get 2
            call $fn_1188
            local.tee 1
            if  ;; label = @5
              local.get 2
              i32.const 0
              local.get 1
              i32.atomic.rmw.cmpxchg
              i32.eqz
              br_if 4 (;@1;)
              local.get 1
              i32.const 810032
              i32.eq
              br_if 1 (;@4;)
              local.get 1
              call $via_font_collection_clear_caches_816
              br 1 (;@4;)
            end
            local.get 2
            i32.const 0
            i32.const 810032
            local.tee 1
            i32.atomic.rmw.cmpxchg
            i32.eqz
            br_if 3 (;@1;)
          end
          local.get 2
          i32.atomic.load
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 0
      i32.atomic.load offset=164
      local.tee 1
      br_if 0 (;@1;)
      local.get 0
      i32.const 164
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 0
        i32.load offset=56
        i32.eqz
        if  ;; label = @3
          i32.const 810032
          local.set 1
          br 2 (;@1;)
        end
        block  ;; label = @3
          local.get 2
          call $fn_2375
          local.tee 1
          if  ;; label = @4
            local.get 2
            i32.const 0
            local.get 1
            i32.atomic.rmw.cmpxchg
            i32.eqz
            br_if 3 (;@1;)
            local.get 1
            i32.const 810032
            i32.eq
            br_if 1 (;@3;)
            local.get 1
            call $via_font_collection_clear_caches_816
            br 1 (;@3;)
          end
          local.get 2
          i32.const 0
          i32.const 810032
          local.tee 1
          i32.atomic.rmw.cmpxchg
          i32.eqz
          br_if 2 (;@1;)
        end
        local.get 2
        i32.atomic.load
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
      end
    end
    i32.const 810032
    local.get 1
    i32.load
    local.tee 0
    i32.const 810032
    local.get 0
    select
    local.tee 0
    i32.load offset=12
    local.get 0
    i32.load offset=16
    i32.const 4
    i32.lt_u
    select)
  ;; Function 1098
  ;; Public source: hb_sanitize_context_t::return_t OT::Paint::dispatch<hb_sanitize_context_t>(hb_sanitize_context_t*) const | third_party/externals/harfbuzz/src/hb-ot-color.cc (shared by several files) | match: exact
  (func $fn_1098 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.load offset=12
              local.get 0
              local.get 1
              i32.load offset=4
              i32.sub
              i32.lt_u
              br_if 0 (;@5;)
              local.get 0
              local.get 1
              i32.load offset=8
              i32.eq
              br_if 0 (;@5;)
              i32.const 1
              local.set 4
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
                                                              block  ;; label = @30
                                                                block  ;; label = @31
                                                                  block  ;; label = @32
                                                                    block  ;; label = @33
                                                                      block  ;; label = @34
                                                                        block  ;; label = @35
                                                                          block  ;; label = @36
                                                                            block  ;; label = @37
                                                                              local.get 0
                                                                              i32.load8_u
                                                                              i32.const 1
                                                                              i32.sub
                                                                              br_table 0 (;@37;) 1 (;@36;) 2 (;@35;) 3 (;@34;) 4 (;@33;) 5 (;@32;) 6 (;@31;) 7 (;@30;) 8 (;@29;) 33 (;@4;) 9 (;@28;) 10 (;@27;) 11 (;@26;) 12 (;@25;) 13 (;@24;) 14 (;@23;) 15 (;@22;) 16 (;@21;) 17 (;@20;) 18 (;@19;) 19 (;@18;) 20 (;@17;) 21 (;@16;) 22 (;@15;) 23 (;@14;) 24 (;@13;) 25 (;@12;) 26 (;@11;) 27 (;@10;) 28 (;@9;) 29 (;@8;) 30 (;@7;) 31 (;@6;)
                                                                            end
                                                                            local.get 1
                                                                            i32.load offset=8
                                                                            local.get 0
                                                                            i32.sub
                                                                            i32.const 5
                                                                            i32.gt_u
                                                                            local.get 1
                                                                            i32.load offset=12
                                                                            local.get 0
                                                                            local.get 1
                                                                            i32.load offset=4
                                                                            i32.sub
                                                                            i32.ge_u
                                                                            i32.and
                                                                            return
                                                                          end
                                                                          local.get 1
                                                                          i32.load offset=8
                                                                          local.get 0
                                                                          i32.sub
                                                                          i32.const 4
                                                                          i32.gt_u
                                                                          local.get 1
                                                                          i32.load offset=12
                                                                          local.get 0
                                                                          local.get 1
                                                                          i32.load offset=4
                                                                          i32.sub
                                                                          i32.ge_u
                                                                          i32.and
                                                                          return
                                                                        end
                                                                        local.get 1
                                                                        i32.load offset=8
                                                                        local.get 0
                                                                        i32.sub
                                                                        i32.const 8
                                                                        i32.gt_u
                                                                        local.get 1
                                                                        i32.load offset=12
                                                                        local.get 0
                                                                        local.get 1
                                                                        i32.load offset=4
                                                                        i32.sub
                                                                        i32.ge_u
                                                                        i32.and
                                                                        return
                                                                      end
                                                                      local.get 1
                                                                      i32.load offset=12
                                                                      local.get 0
                                                                      local.get 1
                                                                      i32.load offset=4
                                                                      i32.sub
                                                                      i32.lt_u
                                                                      br_if 28 (;@5;)
                                                                      i32.const 0
                                                                      local.set 4
                                                                      local.get 1
                                                                      i32.load offset=8
                                                                      local.get 0
                                                                      i32.sub
                                                                      i32.const 16
                                                                      i32.lt_u
                                                                      br_if 27 (;@6;)
                                                                      local.get 0
                                                                      local.get 1
                                                                      call $fn_4756
                                                                      return
                                                                    end
                                                                    local.get 1
                                                                    i32.load offset=12
                                                                    local.get 0
                                                                    local.get 1
                                                                    i32.load offset=4
                                                                    i32.sub
                                                                    i32.lt_u
                                                                    br_if 27 (;@5;)
                                                                    i32.const 0
                                                                    local.set 4
                                                                    local.get 1
                                                                    i32.load offset=8
                                                                    local.get 0
                                                                    i32.sub
                                                                    i32.const 20
                                                                    i32.lt_u
                                                                    br_if 26 (;@6;)
                                                                    local.get 0
                                                                    local.get 1
                                                                    call $fn_4755
                                                                    return
                                                                  end
                                                                  local.get 1
                                                                  i32.load offset=12
                                                                  local.get 0
                                                                  local.get 1
                                                                  i32.load offset=4
                                                                  i32.sub
                                                                  i32.lt_u
                                                                  br_if 26 (;@5;)
                                                                  i32.const 0
                                                                  local.set 4
                                                                  local.get 1
                                                                  i32.load offset=8
                                                                  local.get 0
                                                                  i32.sub
                                                                  i32.const 16
                                                                  i32.lt_u
                                                                  br_if 25 (;@6;)
                                                                  local.get 0
                                                                  local.get 1
                                                                  call $fn_4756
                                                                  return
                                                                end
                                                                local.get 1
                                                                i32.load offset=12
                                                                local.get 0
                                                                local.get 1
                                                                i32.load offset=4
                                                                i32.sub
                                                                i32.lt_u
                                                                br_if 25 (;@5;)
                                                                i32.const 0
                                                                local.set 4
                                                                local.get 1
                                                                i32.load offset=8
                                                                local.get 0
                                                                i32.sub
                                                                i32.const 20
                                                                i32.lt_u
                                                                br_if 24 (;@6;)
                                                                local.get 0
                                                                local.get 1
                                                                call $fn_4755
                                                                return
                                                              end
                                                              local.get 1
                                                              i32.load offset=12
                                                              local.tee 7
                                                              local.get 0
                                                              local.get 1
                                                              i32.load offset=4
                                                              local.tee 8
                                                              i32.sub
                                                              i32.lt_u
                                                              br_if 24 (;@5;)
                                                              i32.const 0
                                                              local.set 4
                                                              local.get 1
                                                              i32.load offset=8
                                                              local.tee 9
                                                              local.get 0
                                                              i32.sub
                                                              i32.const 12
                                                              i32.lt_u
                                                              br_if 23 (;@6;)
                                                              block (result i32)  ;; label = @30
                                                                block  ;; label = @31
                                                                  local.get 7
                                                                  local.tee 3
                                                                  local.get 0
                                                                  local.get 8
                                                                  local.tee 2
                                                                  i32.sub
                                                                  i32.lt_u
                                                                  br_if 0 (;@31;)
                                                                  local.get 9
                                                                  local.tee 5
                                                                  local.get 0
                                                                  i32.sub
                                                                  i32.const 12
                                                                  i32.lt_u
                                                                  br_if 0 (;@31;)
                                                                  local.get 3
                                                                  local.get 0
                                                                  i32.const 1
                                                                  i32.add
                                                                  local.tee 6
                                                                  local.get 2
                                                                  i32.sub
                                                                  i32.lt_u
                                                                  br_if 0 (;@31;)
                                                                  local.get 5
                                                                  local.get 6
                                                                  i32.sub
                                                                  i32.const 3
                                                                  i32.lt_u
                                                                  br_if 0 (;@31;)
                                                                  i32.const 1
                                                                  local.get 0
                                                                  i32.load8_u offset=3
                                                                  local.get 0
                                                                  i32.load8_u offset=2
                                                                  i32.const 8
                                                                  i32.shl
                                                                  local.get 0
                                                                  i32.load8_u offset=1
                                                                  i32.const 16
                                                                  i32.shl
                                                                  i32.or
                                                                  i32.or
                                                                  local.tee 3
                                                                  i32.eqz
                                                                  br_if 1 (;@30;)
                                                                  drop
                                                                  local.get 7
                                                                  local.tee 2
                                                                  local.get 0
                                                                  local.get 3
                                                                  i32.add
                                                                  local.tee 0
                                                                  local.get 8
                                                                  local.tee 5
                                                                  i32.sub
                                                                  i32.lt_u
                                                                  br_if 0 (;@31;)
                                                                  local.get 9
                                                                  local.tee 3
                                                                  local.get 0
                                                                  i32.sub
                                                                  i32.const 3
                                                                  i32.lt_u
                                                                  br_if 0 (;@31;)
                                                                  local.get 2
                                                                  local.get 0
                                                                  i32.const 1
                                                                  i32.add
                                                                  local.tee 6
                                                                  local.get 5
                                                                  i32.sub
                                                                  i32.lt_u
                                                                  br_if 0 (;@31;)
                                                                  local.get 3
                                                                  local.get 6
                                                                  i32.sub
                                                                  i32.const 2
                                                                  i32.lt_u
                                                                  br_if 0 (;@31;)
                                                                  local.get 2
                                                                  local.get 0
                                                                  i32.const 3
                                                                  i32.add
                                                                  local.tee 2
                                                                  local.get 5
                                                                  i32.sub
                                                                  i32.lt_u
                                                                  br_if 0 (;@31;)
                                                                  local.get 0
                                                                  i32.load16_u offset=1 align=1
                                                                  local.tee 0
                                                                  i32.const 8
                                                                  i32.shl
                                                                  local.get 0
                                                                  i32.const 8
                                                                  i32.shr_u
                                                                  i32.or
                                                                  i32.const 65535
                                                                  i32.and
                                                                  i32.const 6
                                                                  i32.mul
                                                                  local.tee 0
                                                                  local.get 3
                                                                  local.get 2
                                                                  i32.sub
                                                                  i32.gt_u
                                                                  br_if 0 (;@31;)
                                                                  local.get 1
                                                                  local.get 1
                                                                  i32.load offset=16
                                                                  local.get 0
                                                                  i32.sub
                                                                  local.tee 0
                                                                  i32.store offset=16
                                                                  local.get 0
                                                                  i32.const 0
                                                                  i32.gt_s
                                                                  local.set 4
                                                                end
                                                                local.get 4
                                                              end
                                                              return
                                                            end
                                                            local.get 1
                                                            i32.load offset=12
                                                            local.tee 7
                                                            local.get 0
                                                            local.get 1
                                                            i32.load offset=4
                                                            local.tee 8
                                                            i32.sub
                                                            i32.lt_u
                                                            br_if 23 (;@5;)
                                                            i32.const 0
                                                            local.set 4
                                                            local.get 1
                                                            i32.load offset=8
                                                            local.tee 9
                                                            local.get 0
                                                            i32.sub
                                                            i32.const 16
                                                            i32.lt_u
                                                            br_if 22 (;@6;)
                                                            block (result i32)  ;; label = @29
                                                              block  ;; label = @30
                                                                local.get 7
                                                                local.tee 3
                                                                local.get 0
                                                                local.get 8
                                                                local.tee 2
                                                                i32.sub
                                                                i32.lt_u
                                                                br_if 0 (;@30;)
                                                                local.get 9
                                                                local.tee 5
                                                                local.get 0
                                                                i32.sub
                                                                i32.const 12
                                                                i32.lt_u
                                                                br_if 0 (;@30;)
                                                                local.get 3
                                                                local.get 0
                                                                i32.const 1
                                                                i32.add
                                                                local.tee 6
                                                                local.get 2
                                                                i32.sub
                                                                i32.lt_u
                                                                br_if 0 (;@30;)
                                                                local.get 5
                                                                local.get 6
                                                                i32.sub
                                                                i32.const 3
                                                                i32.lt_u
                                                                br_if 0 (;@30;)
                                                                i32.const 1
                                                                local.get 0
                                                                i32.load8_u offset=3
                                                                local.get 0
                                                                i32.load8_u offset=2
                                                                i32.const 8
                                                                i32.shl
                                                                local.get 0
                                                                i32.load8_u offset=1
                                                                i32.const 16
                                                                i32.shl
                                                                i32.or
                                                                i32.or
                                                                local.tee 3
                                                                i32.eqz
                                                                br_if 1 (;@29;)
                                                                drop
                                                                local.get 7
                                                                local.tee 2
                                                                local.get 0
                                                                local.get 3
                                                                i32.add
                                                                local.tee 0
                                                                local.get 8
                                                                local.tee 5
                                                                i32.sub
                                                                i32.lt_u
                                                                br_if 0 (;@30;)
                                                                local.get 9
                                                                local.tee 3
                                                                local.get 0
                                                                i32.sub
                                                                i32.const 3
                                                                i32.lt_u
                                                                br_if 0 (;@30;)
                                                                local.get 2
                                                                local.get 0
                                                                i32.const 1
                                                                i32.add
                                                                local.tee 6
                                                                local.get 5
                                                                i32.sub
                                                                i32.lt_u
                                                                br_if 0 (;@30;)
                                                                local.get 3
                                                                local.get 6
                                                                i32.sub
                                                                i32.const 2
                                                                i32.lt_u
                                                                br_if 0 (;@30;)
                                                                local.get 2
                                                                local.get 0
                                                                i32.const 3
                                                                i32.add
                                                                local.tee 2
                                                                local.get 5
                                                                i32.sub
                                                                i32.lt_u
                                                                br_if 0 (;@30;)
                                                                local.get 0
                                                                i32.load16_u offset=1 align=1
                                                                local.tee 0
                                                                i32.const 8
                                                                i32.shl
                                                                local.get 0
                                                                i32.const 8
                                                                i32.shr_u
                                                                i32.or
                                                                i32.const 65535
                                                                i32.and
                                                                i32.const 10
                                                                i32.mul
                                                                local.tee 0
                                                                local.get 3
                                                                local.get 2
                                                                i32.sub
                                                                i32.gt_u
                                                                br_if 0 (;@30;)
                                                                local.get 1
                                                                local.get 1
                                                                i32.load offset=16
                                                                local.get 0
                                                                i32.sub
                                                                local.tee 0
                                                                i32.store offset=16
                                                                local.get 0
                                                                i32.const 0
                                                                i32.gt_s
                                                                local.set 4
                                                              end
                                                              local.get 4
                                                            end
                                                            return
                                                          end
                                                          local.get 1
                                                          i32.load offset=8
                                                          local.get 0
                                                          i32.sub
                                                          i32.const 2
                                                          i32.gt_u
                                                          local.get 1
                                                          i32.load offset=12
                                                          local.get 0
                                                          local.get 1
                                                          i32.load offset=4
                                                          i32.sub
                                                          i32.ge_u
                                                          i32.and
                                                          return
                                                        end
                                                        block (result i32)  ;; label = @27
                                                          i32.const 0
                                                          local.set 4
                                                          block  ;; label = @28
                                                            local.get 1
                                                            i32.load offset=12
                                                            local.tee 3
                                                            local.get 0
                                                            local.get 1
                                                            i32.load offset=4
                                                            local.tee 2
                                                            i32.sub
                                                            i32.lt_u
                                                            br_if 0 (;@28;)
                                                            local.get 1
                                                            i32.load offset=8
                                                            local.tee 5
                                                            local.get 0
                                                            i32.sub
                                                            i32.const 7
                                                            i32.lt_u
                                                            br_if 0 (;@28;)
                                                            local.get 3
                                                            local.get 0
                                                            i32.const 1
                                                            i32.add
                                                            local.tee 6
                                                            local.get 2
                                                            i32.sub
                                                            i32.lt_u
                                                            br_if 0 (;@28;)
                                                            local.get 5
                                                            local.get 6
                                                            i32.sub
                                                            i32.const 3
                                                            i32.lt_u
                                                            br_if 0 (;@28;)
                                                            local.get 0
                                                            i32.load8_u offset=3
                                                            local.get 0
                                                            i32.load8_u offset=2
                                                            i32.const 8
                                                            i32.shl
                                                            local.get 0
                                                            i32.load8_u offset=1
                                                            i32.const 16
                                                            i32.shl
                                                            i32.or
                                                            i32.or
                                                            local.tee 3
                                                            if  ;; label = @29
                                                              local.get 1
                                                              i32.load offset=24
                                                              local.tee 2
                                                              i32.const 63
                                                              i32.gt_s
                                                              br_if 1 (;@28;)
                                                              local.get 1
                                                              local.get 2
                                                              i32.const 1
                                                              i32.add
                                                              local.tee 2
                                                              i32.store offset=24
                                                              local.get 2
                                                              i32.eqz
                                                              br_if 1 (;@28;)
                                                              local.get 0
                                                              local.get 3
                                                              i32.add
                                                              local.get 1
                                                              call $fn_1098
                                                              local.get 1
                                                              local.get 1
                                                              i32.load offset=24
                                                              i32.const 1
                                                              i32.sub
                                                              i32.store offset=24
                                                              i32.eqz
                                                              br_if 1 (;@28;)
                                                            end
                                                            local.get 1
                                                            i32.load offset=12
                                                            local.tee 2
                                                            local.get 0
                                                            i32.const 4
                                                            i32.add
                                                            local.tee 3
                                                            local.get 1
                                                            i32.load offset=4
                                                            local.tee 5
                                                            i32.sub
                                                            i32.lt_u
                                                            br_if 0 (;@28;)
                                                            local.get 1
                                                            i32.load offset=8
                                                            local.tee 1
                                                            local.get 3
                                                            i32.sub
                                                            i32.const 3
                                                            i32.lt_u
                                                            br_if 0 (;@28;)
                                                            i32.const 1
                                                            local.get 0
                                                            i32.load8_u offset=6
                                                            local.get 0
                                                            i32.load8_u offset=5
                                                            i32.const 8
                                                            i32.shl
                                                            local.get 0
                                                            i32.load8_u offset=4
                                                            i32.const 16
                                                            i32.shl
                                                            i32.or
                                                            i32.or
                                                            local.tee 4
                                                            i32.eqz
                                                            br_if 1 (;@27;)
                                                            drop
                                                            local.get 0
                                                            local.get 4
                                                            i32.add
                                                            local.tee 0
                                                            local.get 5
                                                            i32.sub
                                                            local.get 2
                                                            i32.le_u
                                                            local.get 1
                                                            local.get 0
                                                            i32.sub
                                                            i32.const 23
                                                            i32.gt_u
                                                            i32.and
                                                            local.set 4
                                                          end
                                                          local.get 4
                                                        end
                                                        return
                                                      end
                                                      block (result i32)  ;; label = @26
                                                        i32.const 0
                                                        local.set 4
                                                        block  ;; label = @27
                                                          local.get 1
                                                          i32.load offset=12
                                                          local.tee 3
                                                          local.get 0
                                                          local.get 1
                                                          i32.load offset=4
                                                          local.tee 2
                                                          i32.sub
                                                          i32.lt_u
                                                          br_if 0 (;@27;)
                                                          local.get 1
                                                          i32.load offset=8
                                                          local.tee 5
                                                          local.get 0
                                                          i32.sub
                                                          i32.const 7
                                                          i32.lt_u
                                                          br_if 0 (;@27;)
                                                          local.get 3
                                                          local.get 0
                                                          i32.const 1
                                                          i32.add
                                                          local.tee 6
                                                          local.get 2
                                                          i32.sub
                                                          i32.lt_u
                                                          br_if 0 (;@27;)
                                                          local.get 5
                                                          local.get 6
                                                          i32.sub
                                                          i32.const 3
                                                          i32.lt_u
                                                          br_if 0 (;@27;)
                                                          local.get 0
                                                          i32.load8_u offset=3
                                                          local.get 0
                                                          i32.load8_u offset=2
                                                          i32.const 8
                                                          i32.shl
                                                          local.get 0
                                                          i32.load8_u offset=1
                                                          i32.const 16
                                                          i32.shl
                                                          i32.or
                                                          i32.or
                                                          local.tee 3
                                                          if  ;; label = @28
                                                            local.get 1
                                                            i32.load offset=24
                                                            local.tee 2
                                                            i32.const 63
                                                            i32.gt_s
                                                            br_if 1 (;@27;)
                                                            local.get 1
                                                            local.get 2
                                                            i32.const 1
                                                            i32.add
                                                            local.tee 2
                                                            i32.store offset=24
                                                            local.get 2
                                                            i32.eqz
                                                            br_if 1 (;@27;)
                                                            local.get 0
                                                            local.get 3
                                                            i32.add
                                                            local.get 1
                                                            call $fn_1098
                                                            local.get 1
                                                            local.get 1
                                                            i32.load offset=24
                                                            i32.const 1
                                                            i32.sub
                                                            i32.store offset=24
                                                            i32.eqz
                                                            br_if 1 (;@27;)
                                                          end
                                                          local.get 1
                                                          i32.load offset=12
                                                          local.tee 2
                                                          local.get 0
                                                          i32.const 4
                                                          i32.add
                                                          local.tee 3
                                                          local.get 1
                                                          i32.load offset=4
                                                          local.tee 5
                                                          i32.sub
                                                          i32.lt_u
                                                          br_if 0 (;@27;)
                                                          local.get 1
                                                          i32.load offset=8
                                                          local.tee 1
                                                          local.get 3
                                                          i32.sub
                                                          i32.const 3
                                                          i32.lt_u
                                                          br_if 0 (;@27;)
                                                          i32.const 1
                                                          local.get 0
                                                          i32.load8_u offset=6
                                                          local.get 0
                                                          i32.load8_u offset=5
                                                          i32.const 8
                                                          i32.shl
                                                          local.get 0
                                                          i32.load8_u offset=4
                                                          i32.const 16
                                                          i32.shl
                                                          i32.or
                                                          i32.or
                                                          local.tee 4
                                                          i32.eqz
                                                          br_if 1 (;@26;)
                                                          drop
                                                          local.get 0
                                                          local.get 4
                                                          i32.add
                                                          local.tee 0
                                                          local.get 5
                                                          i32.sub
                                                          local.get 2
                                                          i32.le_u
                                                          local.get 1
                                                          local.get 0
                                                          i32.sub
                                                          i32.const 27
                                                          i32.gt_u
                                                          i32.and
                                                          local.set 4
                                                        end
                                                        local.get 4
                                                      end
                                                      return
                                                    end
                                                    local.get 1
                                                    i32.load offset=12
                                                    local.get 0
                                                    local.get 1
                                                    i32.load offset=4
                                                    i32.sub
                                                    i32.lt_u
                                                    br_if 19 (;@5;)
                                                    i32.const 0
                                                    local.set 4
                                                    local.get 1
                                                    i32.load offset=8
                                                    local.get 0
                                                    i32.sub
                                                    i32.const 8
                                                    i32.lt_u
                                                    br_if 18 (;@6;)
                                                    br 21 (;@3;)
                                                  end
                                                  local.get 1
                                                  i32.load offset=12
                                                  local.get 0
                                                  local.get 1
                                                  i32.load offset=4
                                                  i32.sub
                                                  i32.lt_u
                                                  br_if 18 (;@5;)
                                                  i32.const 0
                                                  local.set 4
                                                  local.get 1
                                                  i32.load offset=8
                                                  local.get 0
                                                  i32.sub
                                                  i32.const 12
                                                  i32.lt_u
                                                  br_if 17 (;@6;)
                                                  br 20 (;@3;)
                                                end
                                                local.get 1
                                                i32.load offset=12
                                                local.get 0
                                                local.get 1
                                                i32.load offset=4
                                                i32.sub
                                                i32.lt_u
                                                br_if 17 (;@5;)
                                                i32.const 0
                                                local.set 4
                                                local.get 1
                                                i32.load offset=8
                                                local.get 0
                                                i32.sub
                                                i32.const 8
                                                i32.lt_u
                                                br_if 16 (;@6;)
                                                br 19 (;@3;)
                                              end
                                              local.get 1
                                              i32.load offset=12
                                              local.get 0
                                              local.get 1
                                              i32.load offset=4
                                              i32.sub
                                              i32.lt_u
                                              br_if 16 (;@5;)
                                              i32.const 0
                                              local.set 4
                                              local.get 1
                                              i32.load offset=8
                                              local.get 0
                                              i32.sub
                                              i32.const 12
                                              i32.lt_u
                                              br_if 15 (;@6;)
                                              br 18 (;@3;)
                                            end
                                            local.get 1
                                            i32.load offset=12
                                            local.get 0
                                            local.get 1
                                            i32.load offset=4
                                            i32.sub
                                            i32.lt_u
                                            br_if 15 (;@5;)
                                            i32.const 0
                                            local.set 4
                                            local.get 1
                                            i32.load offset=8
                                            local.get 0
                                            i32.sub
                                            i32.const 12
                                            i32.lt_u
                                            br_if 14 (;@6;)
                                            br 18 (;@2;)
                                          end
                                          local.get 1
                                          i32.load offset=12
                                          local.get 0
                                          local.get 1
                                          i32.load offset=4
                                          i32.sub
                                          i32.lt_u
                                          br_if 14 (;@5;)
                                          i32.const 0
                                          local.set 4
                                          local.get 1
                                          i32.load offset=8
                                          local.get 0
                                          i32.sub
                                          i32.const 16
                                          i32.lt_u
                                          br_if 13 (;@6;)
                                          br 17 (;@2;)
                                        end
                                        local.get 1
                                        i32.load offset=12
                                        local.get 0
                                        local.get 1
                                        i32.load offset=4
                                        i32.sub
                                        i32.lt_u
                                        br_if 13 (;@5;)
                                        i32.const 0
                                        local.set 4
                                        local.get 1
                                        i32.load offset=8
                                        local.get 0
                                        i32.sub
                                        i32.const 6
                                        i32.lt_u
                                        br_if 12 (;@6;)
                                        br 14 (;@4;)
                                      end
                                      local.get 1
                                      i32.load offset=12
                                      local.get 0
                                      local.get 1
                                      i32.load offset=4
                                      i32.sub
                                      i32.lt_u
                                      br_if 12 (;@5;)
                                      i32.const 0
                                      local.set 4
                                      local.get 1
                                      i32.load offset=8
                                      local.get 0
                                      i32.sub
                                      i32.const 10
                                      i32.lt_u
                                      br_if 11 (;@6;)
                                      br 13 (;@4;)
                                    end
                                    local.get 1
                                    i32.load offset=12
                                    local.get 0
                                    local.get 1
                                    i32.load offset=4
                                    i32.sub
                                    i32.lt_u
                                    br_if 11 (;@5;)
                                    i32.const 0
                                    local.set 4
                                    local.get 1
                                    i32.load offset=8
                                    local.get 0
                                    i32.sub
                                    i32.const 10
                                    i32.lt_u
                                    br_if 10 (;@6;)
                                    br 15 (;@1;)
                                  end
                                  local.get 1
                                  i32.load offset=12
                                  local.get 0
                                  local.get 1
                                  i32.load offset=4
                                  i32.sub
                                  i32.lt_u
                                  br_if 10 (;@5;)
                                  i32.const 0
                                  local.set 4
                                  local.get 1
                                  i32.load offset=8
                                  local.get 0
                                  i32.sub
                                  i32.const 14
                                  i32.lt_u
                                  br_if 9 (;@6;)
                                  br 14 (;@1;)
                                end
                                local.get 1
                                i32.load offset=12
                                local.get 0
                                local.get 1
                                i32.load offset=4
                                i32.sub
                                i32.lt_u
                                br_if 9 (;@5;)
                                i32.const 0
                                local.set 4
                                local.get 1
                                i32.load offset=8
                                local.get 0
                                i32.sub
                                i32.const 6
                                i32.lt_u
                                br_if 8 (;@6;)
                                br 10 (;@4;)
                              end
                              local.get 1
                              i32.load offset=12
                              local.get 0
                              local.get 1
                              i32.load offset=4
                              i32.sub
                              i32.lt_u
                              br_if 8 (;@5;)
                              i32.const 0
                              local.set 4
                              local.get 1
                              i32.load offset=8
                              local.get 0
                              i32.sub
                              i32.const 10
                              i32.lt_u
                              br_if 7 (;@6;)
                              br 9 (;@4;)
                            end
                            local.get 1
                            i32.load offset=12
                            local.get 0
                            local.get 1
                            i32.load offset=4
                            i32.sub
                            i32.lt_u
                            br_if 7 (;@5;)
                            i32.const 0
                            local.set 4
                            local.get 1
                            i32.load offset=8
                            local.get 0
                            i32.sub
                            i32.const 10
                            i32.lt_u
                            br_if 6 (;@6;)
                            br 11 (;@1;)
                          end
                          local.get 1
                          i32.load offset=12
                          local.get 0
                          local.get 1
                          i32.load offset=4
                          i32.sub
                          i32.lt_u
                          br_if 6 (;@5;)
                          i32.const 0
                          local.set 4
                          local.get 1
                          i32.load offset=8
                          local.get 0
                          i32.sub
                          i32.const 14
                          i32.lt_u
                          br_if 5 (;@6;)
                          br 10 (;@1;)
                        end
                        local.get 1
                        i32.load offset=12
                        local.get 0
                        local.get 1
                        i32.load offset=4
                        i32.sub
                        i32.lt_u
                        br_if 5 (;@5;)
                        i32.const 0
                        local.set 4
                        local.get 1
                        i32.load offset=8
                        local.get 0
                        i32.sub
                        i32.const 8
                        i32.lt_u
                        br_if 4 (;@6;)
                        br 7 (;@3;)
                      end
                      local.get 1
                      i32.load offset=12
                      local.get 0
                      local.get 1
                      i32.load offset=4
                      i32.sub
                      i32.lt_u
                      br_if 4 (;@5;)
                      i32.const 0
                      local.set 4
                      local.get 1
                      i32.load offset=8
                      local.get 0
                      i32.sub
                      i32.const 12
                      i32.lt_u
                      br_if 3 (;@6;)
                      br 6 (;@3;)
                    end
                    local.get 1
                    i32.load offset=12
                    local.get 0
                    local.get 1
                    i32.load offset=4
                    i32.sub
                    i32.lt_u
                    br_if 3 (;@5;)
                    i32.const 0
                    local.set 4
                    local.get 1
                    i32.load offset=8
                    local.get 0
                    i32.sub
                    i32.const 12
                    i32.lt_u
                    br_if 2 (;@6;)
                    br 6 (;@2;)
                  end
                  local.get 1
                  i32.load offset=12
                  local.get 0
                  local.get 1
                  i32.load offset=4
                  i32.sub
                  i32.lt_u
                  br_if 2 (;@5;)
                  i32.const 0
                  local.set 4
                  local.get 1
                  i32.load offset=8
                  local.get 0
                  i32.sub
                  i32.const 16
                  i32.lt_u
                  br_if 1 (;@6;)
                  br 5 (;@2;)
                end
                block (result i32)  ;; label = @7
                  i32.const 0
                  local.set 4
                  block  ;; label = @8
                    local.get 1
                    i32.load offset=12
                    local.tee 2
                    local.get 0
                    local.get 1
                    i32.load offset=4
                    local.tee 5
                    i32.sub
                    i32.lt_u
                    br_if 0 (;@8;)
                    local.get 1
                    i32.load offset=8
                    local.tee 6
                    local.get 0
                    i32.sub
                    i32.const 8
                    i32.lt_u
                    br_if 0 (;@8;)
                    local.get 1
                    i32.const -1
                    local.get 1
                    i32.load offset=16
                    local.tee 3
                    i32.const 8
                    i32.sub
                    local.get 3
                    i32.const 8
                    i32.le_s
                    select
                    i32.store offset=16
                    local.get 3
                    i32.const 9
                    i32.lt_s
                    br_if 0 (;@8;)
                    local.get 0
                    i32.const 1
                    i32.add
                    local.tee 3
                    local.get 5
                    i32.sub
                    local.get 2
                    i32.gt_u
                    br_if 0 (;@8;)
                    local.get 6
                    local.get 3
                    i32.sub
                    i32.const 3
                    i32.lt_u
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load8_u offset=3
                    local.get 0
                    i32.load8_u offset=2
                    i32.const 8
                    i32.shl
                    local.get 0
                    i32.load8_u offset=1
                    i32.const 16
                    i32.shl
                    i32.or
                    i32.or
                    local.tee 3
                    if  ;; label = @9
                      local.get 1
                      i32.load offset=24
                      local.tee 2
                      i32.const 63
                      i32.gt_s
                      br_if 1 (;@8;)
                      local.get 1
                      local.get 2
                      i32.const 1
                      i32.add
                      local.tee 2
                      i32.store offset=24
                      local.get 2
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 0
                      local.get 3
                      i32.add
                      local.get 1
                      call $fn_1098
                      local.get 1
                      local.get 1
                      i32.load offset=24
                      i32.const 1
                      i32.sub
                      i32.store offset=24
                      i32.eqz
                      br_if 1 (;@8;)
                    end
                    local.get 1
                    i32.load offset=12
                    local.get 0
                    i32.const 5
                    i32.add
                    local.tee 3
                    local.get 1
                    i32.load offset=4
                    i32.sub
                    i32.lt_u
                    br_if 0 (;@8;)
                    local.get 1
                    i32.load offset=8
                    local.get 3
                    i32.sub
                    i32.const 3
                    i32.lt_u
                    br_if 0 (;@8;)
                    i32.const 1
                    local.get 0
                    i32.load8_u offset=7
                    local.get 0
                    i32.load8_u offset=6
                    i32.const 8
                    i32.shl
                    local.get 0
                    i32.load8_u offset=5
                    i32.const 16
                    i32.shl
                    i32.or
                    i32.or
                    local.tee 3
                    i32.eqz
                    br_if 1 (;@7;)
                    drop
                    local.get 1
                    i32.load offset=24
                    local.tee 2
                    i32.const 63
                    i32.gt_s
                    br_if 0 (;@8;)
                    local.get 1
                    local.get 2
                    i32.const 1
                    i32.add
                    local.tee 2
                    i32.store offset=24
                    local.get 2
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 3
                    i32.add
                    local.get 1
                    call $fn_1098
                    local.set 4
                    local.get 1
                    local.get 1
                    i32.load offset=24
                    i32.const 1
                    i32.sub
                    i32.store offset=24
                  end
                  local.get 4
                end
                local.set 4
              end
              local.get 4
              return
            end
            i32.const 0
            return
          end
          block (result i32)  ;; label = @4
            i32.const 0
            local.set 4
            block  ;; label = @5
              local.get 1
              i32.load offset=12
              local.tee 3
              local.get 0
              local.get 1
              i32.load offset=4
              local.tee 2
              i32.sub
              i32.lt_u
              br_if 0 (;@5;)
              local.get 1
              i32.load offset=8
              local.tee 5
              local.get 0
              i32.sub
              i32.const 6
              i32.lt_u
              br_if 0 (;@5;)
              local.get 3
              local.get 0
              i32.const 1
              i32.add
              local.tee 6
              local.get 2
              i32.sub
              i32.lt_u
              br_if 0 (;@5;)
              local.get 5
              local.get 6
              i32.sub
              i32.const 3
              i32.lt_u
              br_if 0 (;@5;)
              i32.const 1
              local.get 0
              i32.load8_u offset=3
              local.get 0
              i32.load8_u offset=2
              i32.const 8
              i32.shl
              local.get 0
              i32.load8_u offset=1
              i32.const 16
              i32.shl
              i32.or
              i32.or
              local.tee 3
              i32.eqz
              br_if 1 (;@4;)
              drop
              local.get 1
              i32.load offset=24
              local.tee 2
              i32.const 63
              i32.gt_s
              br_if 0 (;@5;)
              local.get 1
              local.get 2
              i32.const 1
              i32.add
              local.tee 2
              i32.store offset=24
              local.get 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              local.get 3
              i32.add
              local.get 1
              call $fn_1098
              local.set 4
              local.get 1
              local.get 1
              i32.load offset=24
              i32.const 1
              i32.sub
              i32.store offset=24
            end
            local.get 4
          end
          return
        end
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=12
            local.tee 3
            local.get 0
            local.get 1
            i32.load offset=4
            local.tee 2
            i32.sub
            i32.lt_u
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=8
            local.tee 5
            local.get 0
            i32.sub
            i32.const 8
            i32.lt_u
            br_if 0 (;@4;)
            local.get 3
            local.get 0
            i32.const 1
            i32.add
            local.tee 6
            local.get 2
            i32.sub
            i32.lt_u
            br_if 0 (;@4;)
            local.get 5
            local.get 6
            i32.sub
            i32.const 3
            i32.lt_u
            br_if 0 (;@4;)
            i32.const 1
            local.get 0
            i32.load8_u offset=3
            local.get 0
            i32.load8_u offset=2
            i32.const 8
            i32.shl
            local.get 0
            i32.load8_u offset=1
            i32.const 16
            i32.shl
            i32.or
            i32.or
            local.tee 3
            i32.eqz
            br_if 1 (;@3;)
            drop
            local.get 1
            i32.load offset=24
            local.tee 2
            i32.const 63
            i32.gt_s
            br_if 0 (;@4;)
            local.get 1
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            i32.store offset=24
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            local.get 3
            i32.add
            local.get 1
            call $fn_1098
            local.set 4
            local.get 1
            local.get 1
            i32.load offset=24
            i32.const 1
            i32.sub
            i32.store offset=24
          end
          local.get 4
        end
        return
      end
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=12
          local.tee 3
          local.get 0
          local.get 1
          i32.load offset=4
          local.tee 2
          i32.sub
          i32.lt_u
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=8
          local.tee 5
          local.get 0
          i32.sub
          i32.const 12
          i32.lt_u
          br_if 0 (;@3;)
          local.get 3
          local.get 0
          i32.const 1
          i32.add
          local.tee 6
          local.get 2
          i32.sub
          i32.lt_u
          br_if 0 (;@3;)
          local.get 5
          local.get 6
          i32.sub
          i32.const 3
          i32.lt_u
          br_if 0 (;@3;)
          i32.const 1
          local.get 0
          i32.load8_u offset=3
          local.get 0
          i32.load8_u offset=2
          i32.const 8
          i32.shl
          local.get 0
          i32.load8_u offset=1
          i32.const 16
          i32.shl
          i32.or
          i32.or
          local.tee 3
          i32.eqz
          br_if 1 (;@2;)
          drop
          local.get 1
          i32.load offset=24
          local.tee 2
          i32.const 63
          i32.gt_s
          br_if 0 (;@3;)
          local.get 1
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          i32.store offset=24
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          local.get 3
          i32.add
          local.get 1
          call $fn_1098
          local.set 4
          local.get 1
          local.get 1
          i32.load offset=24
          i32.const 1
          i32.sub
          i32.store offset=24
        end
        local.get 4
      end
      return
    end
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=12
        local.tee 3
        local.get 0
        local.get 1
        i32.load offset=4
        local.tee 2
        i32.sub
        i32.lt_u
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=8
        local.tee 5
        local.get 0
        i32.sub
        i32.const 10
        i32.lt_u
        br_if 0 (;@2;)
        local.get 3
        local.get 0
        i32.const 1
        i32.add
        local.tee 6
        local.get 2
        i32.sub
        i32.lt_u
        br_if 0 (;@2;)
        local.get 5
        local.get 6
        i32.sub
        i32.const 3
        i32.lt_u
        br_if 0 (;@2;)
        i32.const 1
        local.get 0
        i32.load8_u offset=3
        local.get 0
        i32.load8_u offset=2
        i32.const 8
        i32.shl
        local.get 0
        i32.load8_u offset=1
        i32.const 16
        i32.shl
        i32.or
        i32.or
        local.tee 3
        i32.eqz
        br_if 1 (;@1;)
        drop
        local.get 1
        i32.load offset=24
        local.tee 2
        i32.const 63
        i32.gt_s
        br_if 0 (;@2;)
        local.get 1
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        i32.store offset=24
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 3
        i32.add
        local.get 1
        call $fn_1098
        local.set 4
        local.get 1
        local.get 1
        i32.load offset=24
        i32.const 1
        i32.sub
        i32.store offset=24
      end
      local.get 4
    end)
  ;; Function 1099
  ;; Public source: hb_lazy_loader_t<OT::hmtx_accelerator_t, hb_face_lazy_loader_t<OT::hmtx_accelerator_t, 5u>, hb_face_t, 5u, OT::hmtx_accelerator_t>::do_destroy(OT::hmtx_accelerator_t*) | third_party/externals/harfbuzz/src/OT/Var/VARC/VARC.cc (shared by several files) | match: exact
  (func $fn_1099 (type 0) (param i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 810032
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=20
      call $via_font_collection_clear_caches_210
      local.get 0
      i32.const 0
      i32.store offset=20
      local.get 0
      i32.load offset=24
      call $via_font_collection_clear_caches_210
      local.get 0
      i32.const 0
      i32.store offset=24
      local.get 0
      call $free
    end)

  ;; Function 4887
  (func $fn_4887 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 2
    i32.load
    i32.const 0
    i32.le_s
    if (result i32)  ;; label = @1
      local.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.const 76
        i32.add
        call $fn_778
        return
      end
      block (result i32)  ;; label = @2
        local.get 0
        i32.const 40
        i32.add
        local.set 3
        local.get 0
        i32.const 4
        i32.add
        local.set 0
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.load
            i32.const 0
            i32.le_s
            if  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  br_table 0 (;@7;) 3 (;@4;) 1 (;@6;)
                end
                local.get 0
                local.set 3
                br 2 (;@4;)
              end
              local.get 2
              i32.const 1
              i32.store
            end
            call $fn_1327
            local.set 3
            local.get 2
            i32.load
            i32.const 0
            i32.gt_s
            br_if 1 (;@3;)
          end
          i32.const 29396
          local.get 3
          call $fn_1327
          call $fn_3217
          br_if 1 (;@2;)
          drop
          local.get 3
          call $fn_778
          local.set 4
        end
        local.get 4
      end
    else
      i32.const 0
    end)
  ;; Function 4888
  (func $fn_4888 (type 6) (param i32 i32 i32 i32)
    local.get 3
    i32.load
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      call $fn_1327
      call $fn_901
      return
    end
    local.get 2
    i32.const 2
    i32.eq
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.const 76
      i32.add
      call $fn_901
      return
    end
    local.get 0
    block (result i32)  ;; label = @1
      local.get 1
      i32.const 40
      i32.add
      local.set 0
      local.get 1
      i32.const 4
      i32.add
      local.set 1
      block  ;; label = @2
        local.get 3
        i32.load
        i32.const 0
        i32.le_s
        if  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              br_table 0 (;@5;) 3 (;@2;) 1 (;@4;)
            end
            local.get 1
            br 3 (;@1;)
          end
          local.get 3
          i32.const 1
          i32.store
        end
        call $fn_1327
        local.set 0
      end
      local.get 0
    end
    call $fn_901)
  ;; Function 4889
  ;; Public source: SkBezierQuad::IntersectWithHorizontalLine(SkSpan<SkPoint const, 4294967295ul>, float, float*) | src/core/SkBezierCurves.cpp | match: exact
  (func $fn_4889 (type 77) (param i32 i32 f32 i32)
    (local f64 f64 f64 f64 f64 f64 f64 f64 f64 i32)
    block  ;; label = @1
      local.get 1
      i32.load offset=4
      local.tee 13
      i32.eqz
      br_if 0 (;@1;)
      local.get 13
      i32.const 1
      i32.eq
      br_if 0 (;@1;)
      local.get 13
      i32.const 2
      i32.le_u
      br_if 0 (;@1;)
      local.get 1
      i32.load
      local.tee 1
      f32.load
      f64.promote_f32
      local.tee 9
      local.get 1
      f32.load offset=8
      f64.promote_f32
      local.tee 5
      local.get 5
      f64.add
      f64.sub
      local.get 1
      f32.load offset=16
      f64.promote_f32
      f64.add
      local.set 10
      local.get 9
      local.get 5
      f64.sub
      local.set 11
      local.get 1
      f32.load offset=4
      f64.promote_f32
      local.tee 6
      local.get 1
      f32.load offset=12
      f64.promote_f32
      local.tee 4
      local.get 4
      f64.add
      f64.sub
      local.get 1
      f32.load offset=20
      f64.promote_f32
      f64.add
      local.set 5
      i32.const 0
      local.set 1
      global.get 0
      i32.const 32
      i32.sub
      local.tee 13
      global.set 0
      local.get 6
      local.get 4
      f64.sub
      local.tee 4
      local.get 4
      f64.mul
      local.tee 12
      local.get 5
      local.get 6
      local.get 2
      f64.promote_f32
      f64.sub
      local.tee 7
      f64.mul
      local.tee 8
      f64.sub
      local.tee 6
      f64.abs
      f64.const 0x1.8p+1 (;=3;)
      f64.mul
      local.get 12
      local.get 8
      f64.add
      f64.ge
      i32.eqz
      if  ;; label = @2
        local.get 5
        local.get 7
        local.get 8
        f64.neg
        call $fn_594
        local.set 8
        local.get 6
        local.get 4
        local.get 4
        local.get 12
        f64.neg
        call $fn_594
        local.get 8
        f64.sub
        f64.add
        local.set 6
      end
      block  ;; label = @2
        local.get 5
        f64.const 0x0p+0 (;=0;)
        f64.eq
        if  ;; label = @3
          local.get 13
          block (result f64)  ;; label = @4
            local.get 4
            f64.const 0x0p+0 (;=0;)
            f64.eq
            if  ;; label = @5
              f64.const inf (;=inf;)
              local.get 7
              f64.const 0x0p+0 (;=0;)
              f64.eq
              br_if 1 (;@4;)
              drop
              f64.const nan (;=nan;)
              br 1 (;@4;)
            end
            local.get 7
            local.get 4
            local.get 4
            f64.add
            f64.div
          end
          local.tee 5
          f64.store offset=24
          local.get 13
          local.get 5
          f64.store offset=16
          local.get 13
          local.get 6
          f64.store offset=8
          br 1 (;@2;)
        end
        local.get 6
        f64.const 0x0p+0 (;=0;)
        f64.eq
        if  ;; label = @3
          local.get 13
          local.get 6
          f64.store offset=8
          local.get 13
          local.get 4
          local.get 5
          f64.div
          local.tee 5
          f64.store offset=24
          local.get 13
          local.get 5
          f64.store offset=16
          br 1 (;@2;)
        end
        local.get 6
        f64.const 0x0p+0 (;=0;)
        f64.gt
        if  ;; label = @3
          local.get 13
          local.get 6
          f64.store offset=8
          local.get 13
          local.get 7
          local.get 4
          local.get 6
          f64.sqrt
          local.tee 6
          local.get 6
          f64.neg
          local.get 4
          f64.const 0x0p+0 (;=0;)
          f64.gt
          select
          f64.add
          local.tee 4
          f64.div
          f64.store offset=24
          local.get 13
          local.get 4
          local.get 5
          f64.div
          f64.store offset=16
          br 1 (;@2;)
        end
        local.get 13
        v128.const i32x4 0x00000000 0x7ff80000 0x00000000 0x7ff80000
        v128.store offset=16 align=8
        local.get 13
        local.get 6
        f64.store offset=8
      end
      block  ;; label = @2
        f64.const 0x0p+0 (;=0;)
        f64.const 0x1p+0 (;=1;)
        local.get 13
        f64.load offset=16
        local.tee 5
        local.get 5
        f32.demote_f64
        f32.const 0x1p+0 (;=1;)
        f32.eq
        select
        local.get 5
        f64.const 0x1p+0 (;=1;)
        f64.add
        f32.demote_f64
        f32.const 0x1p+0 (;=1;)
        f32.eq
        select
        local.tee 5
        f64.const 0x0p+0 (;=0;)
        f64.ge
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        f64.const 0x1p+0 (;=1;)
        f64.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 10
        local.get 11
        f64.const -0x1p+1 (;=-2;)
        f64.mul
        local.get 9
        local.get 5
        call $fn_4982
        f32.demote_f64
        f32.store
        i32.const 1
        local.set 1
      end
      block  ;; label = @2
        local.get 5
        f64.const 0x0p+0 (;=0;)
        f64.const 0x1p+0 (;=1;)
        local.get 13
        f64.load offset=24
        local.tee 4
        local.get 4
        f32.demote_f64
        f32.const 0x1p+0 (;=1;)
        f32.eq
        select
        local.get 4
        f64.const 0x1p+0 (;=1;)
        f64.add
        f32.demote_f64
        f32.const 0x1p+0 (;=1;)
        f32.eq
        select
        local.tee 4
        f64.eq
        br_if 0 (;@2;)
        local.get 4
        f64.const 0x0p+0 (;=0;)
        f64.ge
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        f64.const 0x1p+0 (;=1;)
        f64.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.get 10
        local.get 11
        f64.const -0x1p+1 (;=-2;)
        f64.mul
        local.get 9
        local.get 4
        call $fn_4982
        f32.demote_f64
        f32.store
        local.get 1
        i32.const 1
        i32.add
        local.set 1
      end
      local.get 0
      local.get 1
      i32.store offset=4
      local.get 0
      local.get 3
      i32.store
      local.get 13
      i32.const 32
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 4890
  (func $fn_4890 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      i32.const 0
      local.get 0
      i32.load offset=92
      local.tee 3
      i32.const 0
      i32.gt_s
      select
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 3
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load offset=80
          local.tee 3
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.const 8
            i32.store
            br 3 (;@1;)
          end
          local.get 0
          i32.load8_u offset=12
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 1
            i32.const 7
            i32.store
            br 3 (;@1;)
          end
          local.get 0
          i32.load offset=72
          local.get 3
          i32.const 8
          i32.const 4298
          local.get 0
          i32.const 8
          i32.add
          local.tee 3
          local.get 1
          call $fn_3251
          local.get 1
          i32.load
          i32.const 0
          i32.gt_s
          br_if 2 (;@1;)
          local.get 2
          i32.const -64
          i32.sub
          i32.const 65535
          local.set 5
          local.get 0
          i32.load offset=72
          i32.load
          local.tee 4
          local.get 3
          i32.load offset=8
          local.get 3
          i32.load16_s offset=4
          local.tee 6
          i32.const 5
          i32.shr_s
          local.get 6
          i32.const 0
          i32.lt_s
          select
          i32.lt_u
          if  ;; label = @4
            local.get 4
            i32.const 1
            i32.shl
            local.get 3
            i32.const 6
            i32.add
            local.get 3
            i32.load offset=16
            local.get 6
            i32.const 2
            i32.and
            select
            i32.add
            i32.load16_u
            local.set 5
          end
          local.get 3
          local.get 4
          i32.const 1
          i32.add
          local.get 5
          call $fn_1199
          local.get 0
          i32.load offset=80
          i32.const 2
          i32.ge_s
          if  ;; label = @4
            local.get 0
            i32.const 14
            i32.add
            local.set 9
            local.get 2
            i32.const 6
            i32.add
            local.set 10
            i32.const 1
            local.set 5
            loop  ;; label = @5
              i32.const 65535
              local.set 4
              local.get 0
              i32.load offset=72
              local.get 5
              i32.const 3
              i32.shl
              i32.add
              i32.load
              local.tee 6
              local.get 0
              i32.load offset=16
              local.get 0
              i32.load16_s offset=12
              local.tee 7
              i32.const 5
              i32.shr_s
              local.get 7
              i32.const 0
              i32.lt_s
              select
              i32.lt_u
              if  ;; label = @6
                local.get 6
                i32.const 1
                i32.shl
                local.get 9
                local.get 0
                i32.load offset=24
                local.get 7
                i32.const 2
                i32.and
                select
                i32.add
                i32.load16_u
                local.set 4
              end
              local.get 2
              local.get 3
              local.get 6
              i32.const 1
              i32.add
              local.get 4
              call $fn_1199
              block  ;; label = @6
                local.get 2
                i32.load16_u offset=68
                local.tee 4
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 2
                  i32.load8_u offset=4
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 1 (;@6;)
                  br 5 (;@2;)
                end
                local.get 2
                i32.load16_u offset=4
                local.tee 6
                i32.const 1
                i32.and
                br_if 0 (;@6;)
                local.get 2
                i32.load offset=72
                local.get 4
                i32.extend16_s
                local.tee 4
                i32.const 5
                i32.shr_s
                local.get 4
                i32.const 0
                i32.lt_s
                select
                local.tee 7
                local.get 2
                i32.load offset=8
                local.get 6
                i32.extend16_s
                local.tee 4
                i32.const 5
                i32.shr_s
                local.get 4
                i32.const 0
                i32.lt_s
                select
                i32.ne
                br_if 0 (;@6;)
                local.get 2
                i32.const -64
                i32.sub
                local.get 10
                local.get 2
                i32.load offset=16
                local.get 4
                i32.const 2
                i32.and
                select
                local.get 7
                call $fn_1486
                br_if 4 (;@2;)
              end
              local.get 2
              i32.const -64
              i32.sub
              local.get 2
              i32.const 1
              call $fn_2454
              drop
              local.get 2
              call $fn_268
              drop
              local.get 5
              i32.const 1
              i32.add
              local.tee 5
              local.get 0
              i32.load offset=80
              i32.lt_s
              br_if 0 (;@5;)
            end
          end
          local.get 2
          i32.const -64
          i32.sub
          call $fn_268
          drop
        end
        local.get 0
        i32.const 0
        i32.store offset=92
        i32.const 1024
        i32.const 1024
        local.get 0
        i32.load offset=16
        local.tee 3
        local.get 3
        i32.const 1024
        i32.le_s
        select
        local.get 0
        i32.load16_s offset=12
        i32.const 0
        i32.ge_s
        select
        local.tee 3
        local.get 0
        i32.load offset=88
        i32.gt_s
        if  ;; label = @3
          local.get 0
          i32.load offset=84
          call $fn_214
          local.get 0
          local.get 3
          i32.const 1
          i32.shl
          call $fn_228
          local.tee 5
          i32.store offset=84
          local.get 5
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.const 7
            i32.store
            local.get 0
            i32.const 0
            i32.store offset=88
            br 3 (;@1;)
          end
          local.get 0
          local.get 3
          i32.store offset=88
        end
        local.get 0
        i32.const 0
        local.get 0
        i32.load offset=80
        i32.const 0
        call $fn_2410
        drop
        local.get 0
        i32.load offset=84
        br_if 1 (;@1;)
        local.get 1
        i32.const 7
        i32.store
        br 1 (;@1;)
      end
      local.get 1
      i32.const 1
      i32.store
      local.get 2
      call $fn_268
      drop
      local.get 2
      i32.const -64
      i32.sub
      call $fn_268
      drop
    end
    local.get 2
    i32.const 128
    i32.add
    global.set 0
    local.get 1
    i32.load
    i32.const 0
    i32.le_s
    if  ;; label = @1
      i32.const 16
      call $fn_228
      local.tee 8
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 7
        i32.store
        i32.const 0
        return
      end
      local.get 0
      i32.load offset=92
      local.set 3
      local.get 0
      i32.load offset=88
      local.set 2
      local.get 0
      i32.load offset=84
      local.set 1
      local.get 8
      i32.const -1
      i32.store offset=12
      local.get 8
      local.get 1
      i32.store
      local.get 8
      local.get 1
      local.get 2
      local.get 3
      i32.sub
      i32.const 1
      i32.shl
      i32.add
      local.tee 1
      i32.store offset=8
      local.get 8
      local.get 1
      i32.store offset=4
      local.get 0
      i64.const 0
      i64.store offset=84 align=4
    end
    local.get 8)
  ;; Function 4891
  (func $fn_4891 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 0
    i32.const 1823260
    i32.store
    local.get 0
    i64.const 0
    i64.store offset=72 align=4
    local.get 0
    i32.const 2
    i32.store16 offset=12
    local.get 0
    i32.const 943520
    i32.store offset=8
    local.get 0
    i32.const 1823628
    i32.store
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=80 align=4
    local.get 0)
  ;; Function 4892
  ;; Public source: icu::StringTrieBuilder::LinearMatchNode::markRightEdgesFirst(int) | third_party/externals/icu/source/common/stringtriebuilder.cpp | match: exact
  ;; Initial table slot: 4296, 4320
  (func $fn_4892 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load offset=8
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load offset=24
      local.tee 0
      local.get 1
      local.get 0
      i32.load
      i32.load offset=16
      call_indirect (type 3)
      local.tee 1
      i32.store offset=8
    end
    local.get 1)
  ;; Function 4893
  ;; Public source: icu::StringTrieBuilder::LinearMatchNode::operator==(icu::StringTrieBuilder::Node const&) const | third_party/externals/icu/source/common/stringtriebuilder.cpp | match: exact
  ;; Initial table slot: 4295
  (func $fn_4893 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    local.get 1
    i32.eq
    if  ;; label = @1
      i32.const 1
      return
    end
    block  ;; label = @1
      local.get 0
      i32.load
      i32.const 4
      i32.sub
      i32.load
      i32.load offset=4
      local.get 1
      i32.load
      i32.const 4
      i32.sub
      i32.load
      i32.load offset=4
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.get 1
      i32.load offset=4
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=12
      local.tee 3
      local.get 1
      i32.load8_u offset=12
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        local.get 1
        i32.load offset=16
        i32.ne
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=20
      local.get 1
      i32.load offset=20
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=24
      local.get 1
      i32.load offset=24
      i32.eq
      local.set 2
    end
    local.get 2)
  ;; Function 4894
  ;; Public source: icu::StringTrieBuilder::writeBranchSubNode(int, int, int, int) | third_party/externals/icu/source/common/stringtriebuilder.cpp | match: exact
  (func $fn_4894 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 160
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=44
      call_indirect (type 1)
      local.get 4
      i32.ge_s
      if  ;; label = @2
        local.get 1
        local.set 5
        br 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 6
        i32.const 128
        i32.add
        local.get 7
        i32.const 1
        i32.shl
        i32.add
        local.get 0
        local.get 0
        local.get 1
        local.get 3
        local.get 4
        i32.const 2
        i32.div_s
        local.tee 8
        local.get 0
        i32.load
        i32.load offset=32
        call_indirect (type 8)
        local.tee 5
        local.get 3
        local.get 0
        i32.load
        i32.load offset=16
        call_indirect (type 5)
        i32.store16
        local.get 6
        i32.const -64
        i32.sub
        local.get 7
        i32.const 2
        i32.shl
        i32.add
        local.get 0
        local.get 1
        local.get 5
        local.get 3
        local.get 8
        call $fn_4894
        i32.store
        local.get 7
        i32.const 1
        i32.add
        local.set 7
        local.get 5
        local.set 1
        local.get 0
        local.get 0
        i32.load
        i32.load offset=44
        call_indirect (type 1)
        local.get 4
        local.get 8
        i32.sub
        local.tee 4
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    i32.const 1
    local.get 4
    i32.const 1
    i32.sub
    local.tee 1
    local.get 1
    i32.const 1
    i32.le_s
    select
    local.set 1
    local.get 3
    i32.const 1
    i32.add
    local.set 10
    loop  ;; label = @1
      local.get 6
      i32.const 32
      i32.add
      local.get 9
      i32.const 2
      i32.shl
      i32.add
      local.get 5
      i32.store
      local.get 6
      i32.const 28
      i32.add
      local.get 9
      i32.add
      local.get 0
      local.get 5
      i32.const 1
      i32.add
      local.get 3
      local.get 0
      local.get 5
      local.get 3
      local.get 0
      i32.load
      i32.load offset=16
      call_indirect (type 5)
      local.get 0
      i32.load
      i32.load offset=36
      call_indirect (type 8)
      local.tee 8
      i32.const 1
      i32.sub
      local.get 5
      i32.eq
      if (result i32)  ;; label = @2
        local.get 0
        local.get 5
        local.get 0
        i32.load
        i32.load offset=12
        call_indirect (type 3)
        local.get 10
        i32.eq
      else
        i32.const 0
      end
      i32.store8
      local.get 8
      local.set 5
      local.get 9
      i32.const 1
      i32.add
      local.tee 9
      local.get 1
      i32.ne
      br_if 0 (;@1;)
    end
    local.get 6
    i32.const 32
    i32.add
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    local.get 5
    i32.store
    loop  ;; label = @1
      local.get 1
      i32.const 1
      i32.sub
      local.tee 8
      local.get 6
      i32.const 28
      i32.add
      i32.add
      i32.load8_u
      i32.eqz
      if  ;; label = @2
        local.get 6
        local.get 8
        i32.const 2
        i32.shl
        local.tee 9
        i32.add
        local.get 0
        local.get 6
        i32.const 32
        i32.add
        local.tee 11
        local.get 9
        i32.add
        i32.load
        local.get 1
        i32.const 2
        i32.shl
        local.get 11
        i32.add
        i32.load
        local.get 10
        call $fn_2410
        i32.store
      end
      local.get 1
      i32.const 1
      i32.gt_s
      local.get 8
      local.set 1
      br_if 0 (;@1;)
    end
    local.get 0
    local.get 5
    local.get 2
    local.get 10
    call $fn_2410
    drop
    local.get 0
    local.get 0
    local.get 5
    local.get 3
    local.get 0
    i32.load
    i32.load offset=16
    call_indirect (type 5)
    local.get 0
    i32.load
    i32.load offset=60
    call_indirect (type 3)
    local.set 1
    local.get 4
    i32.const 2
    i32.ge_s
    if  ;; label = @1
      local.get 4
      i32.const 2
      i32.sub
      local.set 5
      loop  ;; label = @2
        local.get 5
        i32.const 2
        i32.shl
        local.tee 4
        local.get 6
        i32.const 32
        i32.add
        i32.add
        i32.load
        local.set 2
        local.get 0
        block (result i32)  ;; label = @3
          local.get 6
          i32.const 28
          i32.add
          local.get 5
          i32.add
          i32.load8_s
          local.tee 8
          if  ;; label = @4
            local.get 0
            local.get 2
            local.get 0
            i32.load
            i32.load offset=20
            call_indirect (type 3)
            br 1 (;@3;)
          end
          local.get 1
          local.get 4
          local.get 6
          i32.add
          i32.load
          i32.sub
        end
        local.get 8
        local.get 0
        i32.load
        i32.load offset=68
        call_indirect (type 5)
        drop
        local.get 5
        i32.const 0
        i32.gt_s
        local.get 0
        local.get 0
        local.get 2
        local.get 3
        local.get 0
        i32.load
        i32.load offset=16
        call_indirect (type 5)
        local.get 0
        i32.load
        i32.load offset=60
        call_indirect (type 3)
        local.set 1
        local.get 5
        i32.const 1
        i32.sub
        local.set 5
        br_if 0 (;@2;)
      end
    end
    local.get 7
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        local.get 0
        local.get 6
        i32.const -64
        i32.sub
        local.get 7
        i32.const 1
        i32.sub
        local.tee 2
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.get 0
        i32.load
        i32.load offset=76
        call_indirect (type 3)
        drop
        local.get 7
        i32.const 1
        i32.gt_u
        local.get 0
        local.get 6
        i32.const 128
        i32.add
        local.get 2
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
        local.get 0
        i32.load
        i32.load offset=60
        call_indirect (type 3)
        local.set 1
        local.get 2
        local.set 7
        br_if 0 (;@2;)
      end
    end
    local.get 6
    i32.const 160
    i32.add
    global.set 0
    local.get 1)
  ;; Function 4895
  (func $fn_4895 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32)
    local.get 0
    i32.const 1821948
    i32.store
    local.get 0
    i32.const 4
    i32.add
    local.get 1
    call $fn_622
    drop
    local.get 0
    local.get 4
    i32.store offset=68
    local.get 0
    i32.const 1822284
    i32.store
    local.get 0
    i32.const 72
    i32.add
    local.get 2
    call $fn_622
    local.set 1
    local.get 0
    i32.const 2
    i32.store16 offset=204
    local.get 0
    i32.const 943520
    i32.store offset=200
    local.get 0
    i32.const 2
    i32.store16 offset=140
    local.get 0
    i32.const 943520
    i32.store offset=136
    local.get 0
    i32.const 136
    i32.add
    local.tee 5
    call $fn_856
    local.get 0
    i32.const 200
    i32.add
    block  ;; label = @1
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=80
      local.get 0
      i32.load16_s offset=76
      local.tee 2
      i32.const 5
      i32.shr_s
      local.get 2
      i32.const 0
      i32.lt_s
      select
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load16_s offset=4
      local.set 0
      block  ;; label = @2
        local.get 2
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 0
          i32.const 1
          i32.and
          i32.eqz
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 0
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        local.get 4
        local.get 3
        i32.load offset=8
        local.get 0
        i32.const 5
        i32.shr_s
        local.get 0
        i32.const 0
        i32.lt_s
        select
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        local.get 3
        i32.const 6
        i32.add
        local.get 3
        i32.load offset=16
        local.get 0
        i32.const 2
        i32.and
        select
        local.get 4
        call $fn_1486
        br_if 1 (;@1;)
      end
      local.get 5
      local.get 3
      call $fn_904
    end
    local.get 1
    call $fn_904)
  ;; Function 4896
  (func $fn_4896 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 11
    global.set 0
    local.get 11
    i32.const 0
    i32.store offset=24
    local.get 11
    i32.const 0
    i32.store offset=20
    block  ;; label = @1
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 3
        i32.const 0
        i32.ge_s
        if  ;; label = @3
          local.get 2
          br_if 1 (;@2;)
          local.get 3
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 4
        i32.const 1
        i32.store
        br 1 (;@1;)
      end
      local.get 11
      i32.const 0
      i32.store offset=36
      i32.const 57482
      local.get 1
      i32.const 0
      local.get 11
      i32.const 36
      i32.add
      local.tee 9
      call $fn_779
      local.tee 8
      i32.const 701920
      i32.const 0
      local.get 9
      call $fn_955
      local.tee 5
      i32.const 701941
      local.get 11
      i32.const 24
      i32.add
      local.get 9
      call $fn_1710
      local.get 5
      i32.const 701951
      local.get 11
      i32.const 20
      i32.add
      local.get 9
      call $fn_1710
      local.set 15
      local.get 5
      if  ;; label = @2
        local.get 5
        call $fn_305
      end
      local.get 8
      if  ;; label = @2
        local.get 8
        call $fn_305
      end
      i32.const 701840
      local.get 11
      i32.load offset=24
      select
      local.tee 7
      i32.const 701858
      call $fn_2456
      local.set 30
      local.get 7
      i32.const 701866
      call $fn_2456
      local.set 7
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 30
            i32.eqz
            br_if 0 (;@4;)
            local.get 7
            i32.eqz
            br_if 0 (;@4;)
            local.get 7
            local.get 30
            i32.lt_u
            br_if 0 (;@4;)
            local.get 11
            local.get 7
            local.get 30
            i32.const 6
            i32.add
            local.tee 21
            i32.sub
            i32.const 1
            i32.shr_s
            i32.store offset=24
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 11
                  i32.load offset=20
                  br_table 1 (;@6;) 2 (;@5;) 2 (;@5;) 2 (;@5;) 2 (;@5;) 2 (;@5;) 2 (;@5;) 2 (;@5;) 2 (;@5;) 0 (;@7;) 2 (;@5;)
                end
                block (result i32)  ;; label = @7
                  i32.const 9
                  local.set 9
                  i32.const 701888
                  local.set 7
                  local.get 15
                  local.tee 5
                  i32.load16_u
                  local.tee 8
                  i32.const 701888
                  i32.load16_u
                  i32.sub
                  local.set 10
                  block  ;; label = @8
                    local.get 8
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 10
                    br_if 0 (;@8;)
                    loop  ;; label = @9
                      i32.const 0
                      local.get 9
                      i32.const 1
                      i32.sub
                      local.tee 9
                      i32.eqz
                      br_if 2 (;@7;)
                      drop
                      local.get 5
                      i32.load16_u offset=2
                      local.tee 8
                      local.get 7
                      i32.load16_u offset=2
                      i32.sub
                      local.set 10
                      local.get 8
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 7
                      i32.const 2
                      i32.add
                      local.set 7
                      local.get 5
                      i32.const 2
                      i32.add
                      local.set 5
                      local.get 10
                      i32.eqz
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 10
                end
                br_if 1 (;@5;)
              end
              local.get 11
              i32.const 9
              i32.store offset=20
              i32.const 701888
              local.set 15
              i32.const 5
              local.set 37
              i32.const 40
              local.set 31
              i32.const 91
              local.set 32
              i32.const 41
              local.set 33
              i32.const 93
              br 3 (;@2;)
            end
            local.get 15
            i32.const 701858
            call $fn_2456
            local.set 8
            local.get 15
            i32.const 701866
            call $fn_2456
            local.set 7
            block  ;; label = @5
              local.get 8
              i32.eqz
              br_if 0 (;@5;)
              local.get 7
              i32.eqz
              br_if 0 (;@5;)
              local.get 7
              local.get 15
              i32.sub
              i32.const 1
              i32.shr_s
              local.tee 5
              local.get 8
              local.get 15
              i32.sub
              i32.const 1
              i32.shr_s
              local.tee 7
              local.get 5
              local.get 7
              i32.lt_s
              local.tee 44
              select
              local.set 22
              local.get 5
              local.get 7
              local.get 5
              local.get 7
              i32.gt_s
              select
              local.set 37
              i32.const 65288
              local.set 31
              local.get 15
              i32.const 65288
              call $fn_1108
              br_if 2 (;@3;)
              i32.const 40
              local.set 31
              i32.const 91
              local.set 32
              i32.const 41
              local.set 33
              i32.const 93
              br 3 (;@2;)
            end
          end
          local.get 4
          i32.const 1
          i32.store
          i32.const 0
          local.set 8
          br 2 (;@1;)
        end
        i32.const 65339
        local.set 32
        i32.const 65289
        local.set 33
        i32.const 65341
      end
      local.set 38
      local.get 21
      i32.const 6
      i32.add
      local.set 45
      local.get 21
      i32.const 4
      i32.add
      local.set 46
      local.get 21
      i32.const 2
      i32.add
      local.set 47
      local.get 15
      i32.const 6
      i32.add
      local.set 48
      local.get 15
      i32.const 4
      i32.add
      local.set 49
      local.get 15
      i32.const 2
      i32.add
      local.set 50
      local.get 2
      i32.const 6
      i32.sub
      local.set 51
      local.get 38
      i16x8.splat
      local.set 57
      local.get 32
      i16x8.splat
      local.set 58
      local.get 33
      i16x8.splat
      local.set 59
      local.get 31
      i16x8.splat
      local.set 55
      local.get 2
      local.get 15
      i32.sub
      i32.const 16
      i32.lt_u
      local.set 52
      i32.const 1
      local.set 23
      i32.const 1
      local.set 13
      loop  ;; label = @2
        local.get 2
        local.set 8
        block (result i32)  ;; label = @3
          i32.const 0
          local.get 22
          local.tee 10
          i32.eqz
          br_if 0 (;@3;)
          drop
          local.get 10
          local.get 3
          local.get 10
          i32.lt_s
          br_if 0 (;@3;)
          drop
          i32.const 0
          local.get 10
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          drop
          i32.const 0
          local.set 7
          i32.const 0
          local.set 6
          block  ;; label = @4
            local.get 10
            i32.const 8
            i32.lt_u
            br_if 0 (;@4;)
            local.get 52
            br_if 0 (;@4;)
            local.get 8
            local.get 10
            i32.const 2147483640
            i32.and
            local.tee 6
            i32.const 1
            i32.shl
            i32.add
            local.set 8
            i32.const 0
            local.set 5
            loop  ;; label = @5
              local.get 2
              local.get 5
              i32.const 1
              i32.shl
              local.tee 9
              i32.add
              local.get 9
              local.get 15
              i32.add
              v128.load align=2
              v128.store align=2
              local.get 5
              i32.const 8
              i32.add
              local.tee 5
              local.get 6
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 10
            local.get 6
            local.get 10
            i32.eq
            br_if 1 (;@3;)
            drop
          end
          local.get 6
          local.set 5
          local.get 10
          i32.const 3
          i32.and
          local.tee 9
          if  ;; label = @4
            loop  ;; label = @5
              local.get 8
              local.get 15
              local.get 5
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u
              i32.store16
              local.get 8
              i32.const 2
              i32.add
              local.set 8
              local.get 5
              i32.const 1
              i32.add
              local.set 5
              local.get 7
              i32.const 1
              i32.add
              local.tee 7
              local.get 9
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 10
          local.get 6
          local.get 10
          i32.sub
          i32.const -4
          i32.gt_u
          br_if 0 (;@3;)
          drop
          loop  ;; label = @4
            local.get 8
            local.get 15
            local.get 5
            i32.const 1
            i32.shl
            local.tee 7
            i32.add
            i32.load16_u
            i32.store16
            local.get 8
            local.get 7
            local.get 50
            i32.add
            i32.load16_u
            i32.store16 offset=2
            local.get 8
            local.get 7
            local.get 49
            i32.add
            i32.load16_u
            i32.store16 offset=4
            local.get 8
            local.get 7
            local.get 48
            i32.add
            i32.load16_u
            i32.store16 offset=6
            local.get 8
            i32.const 8
            i32.add
            local.set 8
            local.get 5
            i32.const 4
            i32.add
            local.tee 5
            local.get 10
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 10
        end
        local.set 24
        i32.const 0
        local.set 36
        i32.const 0
        local.set 25
        i32.const 0
        local.set 34
        i32.const 0
        local.set 39
        i32.const 0
        local.set 40
        i32.const 0
        local.set 41
        local.get 10
        local.set 22
        i32.const 0
        local.set 26
        loop  ;; label = @3
          local.get 3
          local.get 10
          i32.sub
          local.tee 9
          i32.const 0
          local.get 9
          i32.const 0
          i32.gt_s
          local.tee 35
          select
          local.set 7
          local.get 2
          local.get 10
          i32.const 1
          i32.shl
          i32.add
          local.tee 28
          local.get 8
          local.get 35
          select
          local.set 8
          block  ;; label = @4
            local.get 25
            local.get 44
            i32.eq
            if  ;; label = @5
              local.get 23
              i32.eqz
              if  ;; label = @6
                i32.const 0
                local.set 23
                i32.const 0
                local.set 29
                br 2 (;@4;)
              end
              i32.const 0
              local.set 29
              local.get 0
              local.set 5
              i32.const 0
              local.set 9
              global.get 0
              i32.const 96
              i32.sub
              local.tee 6
              global.set 0
              block  ;; label = @6
                local.get 4
                i32.load
                i32.const 0
                i32.gt_s
                br_if 0 (;@6;)
                block  ;; label = @7
                  local.get 7
                  i32.const 0
                  i32.ge_s
                  if  ;; label = @8
                    local.get 8
                    br_if 1 (;@7;)
                    local.get 7
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                  local.get 4
                  i32.const 1
                  i32.store
                  br 1 (;@6;)
                end
                local.get 5
                i32.eqz
                if  ;; label = @7
                  call $fn_777
                  local.set 5
                end
                local.get 6
                i32.const 0
                i32.store offset=92
                local.get 6
                local.get 5
                i32.store offset=28
                local.get 6
                local.get 5
                call $fn_218
                i32.store offset=32
                local.get 6
                local.get 6
                i64.load offset=28 align=4
                i64.store offset=8
                local.get 6
                i32.const 36
                i32.add
                local.get 6
                i32.const 8
                i32.add
                local.get 6
                i32.const 92
                i32.add
                call $fn_4992
                block  ;; label = @7
                  local.get 6
                  i32.load offset=92
                  i32.const 0
                  i32.gt_s
                  if  ;; label = @8
                    local.get 4
                    i32.const 1
                    i32.store
                    br 1 (;@7;)
                  end
                  local.get 6
                  i32.load offset=88
                  i32.eqz
                  if  ;; label = @8
                    local.get 6
                    i32.const 36
                    i32.add
                    local.get 6
                    i32.const 20
                    i32.add
                    i32.const 64149
                    call $fn_283
                    local.tee 5
                    i32.load
                    local.get 5
                    i32.load offset=4
                    local.get 4
                    call $fn_278
                    drop
                  end
                  i32.const 57482
                  local.get 1
                  i32.const 701789
                  i32.const 0
                  local.get 6
                  i32.load offset=36
                  local.tee 5
                  local.get 5
                  local.get 8
                  local.get 7
                  local.get 4
                  call $fn_1701
                  local.set 9
                end
                local.get 6
                i32.load8_u offset=44
                i32.eqz
                br_if 0 (;@6;)
                local.get 6
                i32.load offset=36
                call $fn_214
              end
              local.get 6
              i32.const 96
              i32.add
              global.set 0
              local.get 9
              local.tee 41
              i32.const 0
              i32.gt_s
              local.set 23
              local.get 9
              local.get 10
              local.tee 40
              i32.add
              local.set 10
              br 1 (;@4;)
            end
            local.get 13
            i32.const 255
            i32.and
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 13
              i32.const 0
              local.set 29
              br 1 (;@4;)
            end
            block (result i32)  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 36
                        br_table 0 (;@10;) 1 (;@9;) 2 (;@8;) 3 (;@7;) 4 (;@6;)
                      end
                      i32.const 0
                      local.set 6
                      block  ;; label = @10
                        local.get 4
                        i32.load
                        i32.const 0
                        i32.gt_s
                        br_if 0 (;@10;)
                        block  ;; label = @11
                          local.get 9
                          i32.const 0
                          i32.le_s
                          br_if 0 (;@11;)
                          local.get 8
                          br_if 0 (;@11;)
                          local.get 4
                          i32.const 1
                          i32.store
                          br 1 (;@10;)
                        end
                        local.get 0
                        local.tee 5
                        i32.eqz
                        if  ;; label = @11
                          call $fn_777
                          local.set 5
                        end
                        local.get 11
                        i32.const 0
                        i32.store offset=92
                        local.get 11
                        local.get 5
                        i32.store offset=28
                        local.get 11
                        local.get 5
                        call $fn_218
                        i32.store offset=32
                        local.get 11
                        local.get 11
                        i64.load offset=28 align=4
                        i64.store offset=8
                        local.get 11
                        i32.const 36
                        i32.add
                        local.get 11
                        i32.const 8
                        i32.add
                        local.get 11
                        i32.const 92
                        i32.add
                        call $fn_4991
                        block (result i32)  ;; label = @11
                          local.get 11
                          i32.load offset=92
                          i32.const 0
                          i32.gt_s
                          if  ;; label = @12
                            local.get 4
                            i32.const 1
                            i32.store
                            i32.const 0
                            br 1 (;@11;)
                          end
                          local.get 11
                          i32.load offset=88
                          i32.eqz
                          if  ;; label = @12
                            local.get 8
                            local.get 7
                            i32.const 0
                            local.get 4
                            call $fn_781
                            br 1 (;@11;)
                          end
                          i32.const 57482
                          local.get 1
                          i32.const 701799
                          i32.const 0
                          local.get 11
                          i32.load offset=36
                          local.tee 5
                          local.get 5
                          local.get 8
                          local.get 7
                          local.get 4
                          call $fn_1701
                        end
                        local.set 6
                        local.get 11
                        i32.load8_u offset=44
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 11
                        i32.load offset=36
                        call $fn_214
                      end
                      local.get 10
                      local.set 34
                      i32.const 1
                      br 4 (;@5;)
                    end
                    local.get 0
                    local.set 5
                    i32.const 0
                    local.set 9
                    global.get 0
                    i32.const 80
                    i32.sub
                    local.tee 6
                    global.set 0
                    block  ;; label = @9
                      local.get 4
                      i32.load
                      i32.const 0
                      i32.gt_s
                      br_if 0 (;@9;)
                      block  ;; label = @10
                        local.get 7
                        i32.const 0
                        i32.ge_s
                        if  ;; label = @11
                          local.get 8
                          br_if 1 (;@10;)
                          local.get 7
                          i32.eqz
                          br_if 1 (;@10;)
                        end
                        local.get 4
                        i32.const 1
                        i32.store
                        br 1 (;@9;)
                      end
                      local.get 5
                      i32.eqz
                      if  ;; label = @10
                        call $fn_777
                        local.set 5
                      end
                      local.get 6
                      i32.const 0
                      i32.store offset=76
                      local.get 6
                      local.get 5
                      i32.store offset=12
                      local.get 6
                      local.get 5
                      call $fn_218
                      i32.store offset=16
                      local.get 6
                      local.get 6
                      i64.load offset=12 align=4
                      i64.store
                      local.get 6
                      i32.const 20
                      i32.add
                      local.get 6
                      local.get 6
                      i32.const 76
                      i32.add
                      call $fn_4990
                      block  ;; label = @10
                        local.get 6
                        i32.load offset=76
                        i32.const 0
                        i32.gt_s
                        if  ;; label = @11
                          local.get 4
                          i32.const 1
                          i32.store
                          br 1 (;@10;)
                        end
                        local.get 6
                        i32.load offset=72
                        i32.eqz
                        if  ;; label = @11
                          local.get 8
                          local.get 7
                          i32.const 0
                          local.get 4
                          call $fn_781
                          local.set 9
                          br 1 (;@10;)
                        end
                        i32.const 49094
                        local.get 1
                        i32.const 701807
                        i32.const 0
                        local.get 6
                        i32.load offset=20
                        local.tee 5
                        local.get 5
                        local.get 8
                        local.get 7
                        local.get 4
                        call $fn_1701
                        local.set 9
                      end
                      local.get 6
                      i32.load8_u offset=28
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 6
                      i32.load offset=20
                      call $fn_214
                    end
                    local.get 6
                    i32.const 80
                    i32.add
                    global.set 0
                    local.get 9
                    local.set 6
                    i32.const 1
                    br 3 (;@5;)
                  end
                  local.get 0
                  local.set 5
                  i32.const 0
                  local.set 9
                  global.get 0
                  i32.const 80
                  i32.sub
                  local.tee 6
                  global.set 0
                  block  ;; label = @8
                    local.get 4
                    i32.load
                    i32.const 0
                    i32.gt_s
                    br_if 0 (;@8;)
                    block  ;; label = @9
                      local.get 7
                      i32.const 0
                      i32.ge_s
                      if  ;; label = @10
                        local.get 8
                        br_if 1 (;@9;)
                        local.get 7
                        i32.eqz
                        br_if 1 (;@9;)
                      end
                      local.get 4
                      i32.const 1
                      i32.store
                      br 1 (;@8;)
                    end
                    local.get 5
                    i32.eqz
                    if  ;; label = @9
                      call $fn_777
                      local.set 5
                    end
                    local.get 6
                    i32.const 0
                    i32.store offset=76
                    local.get 6
                    local.get 5
                    i32.store offset=12
                    local.get 6
                    local.get 5
                    call $fn_218
                    i32.store offset=16
                    local.get 6
                    local.get 6
                    i64.load offset=12 align=4
                    i64.store
                    local.get 6
                    i32.const 20
                    i32.add
                    local.get 6
                    local.get 6
                    i32.const 76
                    i32.add
                    call $fn_3209
                    block  ;; label = @9
                      local.get 6
                      i32.load offset=76
                      i32.const 0
                      i32.gt_s
                      if  ;; label = @10
                        local.get 4
                        i32.const 1
                        i32.store
                        br 1 (;@9;)
                      end
                      local.get 6
                      i32.load offset=72
                      i32.eqz
                      if  ;; label = @10
                        local.get 8
                        local.get 7
                        i32.const 0
                        local.get 4
                        call $fn_781
                        local.set 9
                        br 1 (;@9;)
                      end
                      i32.const 57482
                      local.get 1
                      i32.const 701817
                      i32.const 0
                      local.get 6
                      i32.load offset=20
                      local.tee 5
                      local.get 5
                      local.get 8
                      local.get 7
                      local.get 4
                      call $fn_1701
                      local.set 9
                    end
                    local.get 6
                    i32.load8_u offset=28
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 6
                    i32.load offset=20
                    call $fn_214
                  end
                  local.get 6
                  i32.const 80
                  i32.add
                  global.set 0
                  local.get 9
                  local.set 6
                  i32.const 1
                  br 2 (;@5;)
                end
                local.get 0
                local.get 4
                call $fn_3208
                local.get 26
                if  ;; label = @7
                  local.get 26
                  call $fn_1716
                end
                local.set 26
              end
              local.get 26
              local.get 11
              i32.const 36
              i32.add
              local.get 4
              call $fn_2447
              local.tee 14
              i32.eqz
              if  ;; label = @6
                i32.const 0
                local.set 6
                i32.const 0
                br 1 (;@5;)
              end
              block  ;; label = @6
                block  ;; label = @7
                  local.get 4
                  i32.load
                  i32.const 0
                  i32.le_s
                  if  ;; label = @8
                    local.get 9
                    i32.const 0
                    i32.le_s
                    br_if 1 (;@7;)
                    local.get 8
                    br_if 1 (;@7;)
                    local.get 4
                    i32.const 1
                    i32.store
                  end
                  local.get 11
                  i32.const 0
                  i32.store offset=36
                  local.get 7
                  local.set 9
                  br 1 (;@6;)
                end
                local.get 11
                i32.const 57482
                local.get 1
                i32.const 701959
                i32.const 0
                local.get 14
                local.get 14
                local.get 8
                local.get 7
                local.get 4
                call $fn_1701
                local.tee 5
                i32.store offset=36
                local.get 5
                i32.eqz
                if  ;; label = @7
                  local.get 7
                  local.set 9
                  br 1 (;@6;)
                end
                local.get 5
                local.get 7
                i32.lt_s
                if  ;; label = @7
                  local.get 8
                  local.get 5
                  i32.const 1
                  i32.shl
                  i32.add
                  i32.const 61
                  i32.store16
                end
                local.get 11
                local.get 5
                i32.const 1
                i32.add
                local.tee 6
                i32.store offset=36
                i32.const 0
                local.get 7
                local.get 6
                i32.sub
                local.tee 5
                local.get 5
                i32.const 0
                i32.le_s
                local.tee 5
                select
                local.set 9
                local.get 8
                i32.const 0
                local.get 6
                local.get 5
                select
                i32.const 1
                i32.shl
                i32.add
                local.set 8
              end
              local.get 4
              i32.load
              i32.const 15
              i32.eq
              if  ;; label = @6
                local.get 4
                i32.const 0
                i32.store
              end
              i32.const 0
              local.set 6
              global.get 0
              i32.const 128
              i32.sub
              local.tee 12
              global.set 0
              block  ;; label = @6
                local.get 4
                i32.eqz
                br_if 0 (;@6;)
                local.get 4
                i32.load
                i32.const 0
                i32.gt_s
                br_if 0 (;@6;)
                block  ;; label = @7
                  local.get 9
                  i32.const 0
                  i32.ge_s
                  if  ;; label = @8
                    local.get 8
                    br_if 1 (;@7;)
                    local.get 9
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                  local.get 4
                  i32.const 1
                  i32.store
                  br 1 (;@6;)
                end
                local.get 12
                i32.const 0
                i32.store offset=124
                local.get 12
                i32.const 40
                i32.store offset=76
                local.get 12
                i32.const 0
                i32.store16 offset=80
                local.get 12
                local.get 12
                i32.const 81
                i32.add
                i32.store offset=72
                block  ;; label = @7
                  local.get 14
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 14
                  i32.load8_u
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 12
                  local.get 14
                  i32.store offset=8
                  local.get 12
                  local.get 14
                  call $fn_218
                  i32.store offset=12
                  local.get 12
                  local.get 12
                  i64.load offset=8 align=4
                  i64.store
                  local.get 12
                  i32.const 16
                  i32.add
                  local.tee 5
                  local.get 0
                  local.get 12
                  local.get 4
                  call $fn_3210
                  local.get 12
                  i32.const 72
                  i32.add
                  local.get 5
                  call $fn_1487
                  local.get 12
                  i32.load8_u offset=24
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 12
                  i32.load offset=16
                  call $fn_214
                end
                block  ;; label = @7
                  block (result i32)  ;; label = @8
                    i32.const 701964
                    local.set 13
                    i32.const -1
                    local.get 14
                    local.tee 5
                    i32.eqz
                    br_if 0 (;@8;)
                    drop
                    i32.const 701964
                    i32.load8_u
                    local.set 17
                    block  ;; label = @9
                      local.get 5
                      i32.load8_u
                      local.tee 16
                      if  ;; label = @10
                        loop  ;; label = @11
                          i32.const 1
                          local.get 17
                          i32.const 255
                          i32.and
                          i32.eqz
                          br_if 3 (;@8;)
                          drop
                          local.get 16
                          i32.const 32
                          i32.or
                          local.get 16
                          local.get 16
                          i32.const 65
                          i32.sub
                          i32.const 255
                          i32.and
                          i32.const 26
                          i32.lt_u
                          select
                          i32.const 255
                          i32.and
                          local.get 17
                          i32.const 32
                          i32.or
                          local.get 17
                          local.get 17
                          i32.const 65
                          i32.sub
                          i32.const 255
                          i32.and
                          i32.const 26
                          i32.lt_u
                          select
                          i32.const 255
                          i32.and
                          i32.sub
                          local.tee 17
                          br_if 2 (;@9;)
                          local.get 13
                          i32.load8_u offset=1
                          local.set 17
                          local.get 5
                          i32.load8_u offset=1
                          local.set 16
                          local.get 5
                          i32.const 1
                          i32.add
                          local.set 5
                          local.get 13
                          i32.const 1
                          i32.add
                          local.set 13
                          local.get 16
                          br_if 0 (;@11;)
                        end
                      end
                      i32.const -1
                      i32.const 0
                      local.get 17
                      i32.const 255
                      i32.and
                      select
                      local.set 17
                    end
                    local.get 17
                  end
                  i32.eqz
                  if  ;; label = @8
                    local.get 12
                    i32.const 0
                    i32.store offset=16
                    i32.const 38424
                    local.get 1
                    i32.const 0
                    local.get 4
                    call $fn_779
                    local.tee 17
                    i32.const 701973
                    i32.const 0
                    local.get 4
                    call $fn_641
                    local.tee 16
                    local.get 12
                    i32.load offset=72
                    i32.const 0
                    local.get 4
                    call $fn_955
                    local.set 13
                    local.get 12
                    i32.const 16
                    i32.add
                    local.set 27
                    i32.const 0
                    local.set 18
                    global.get 0
                    i32.const 16
                    i32.sub
                    local.tee 5
                    global.set 0
                    local.get 5
                    i32.const 0
                    i32.store offset=12
                    block  ;; label = @9
                      local.get 4
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 4
                      i32.load
                      i32.const 0
                      i32.gt_s
                      br_if 0 (;@9;)
                      local.get 13
                      i32.eqz
                      if  ;; label = @10
                        local.get 4
                        i32.const 1
                        i32.store
                        br 1 (;@9;)
                      end
                      local.get 13
                      i32.load offset=108
                      i32.const 1
                      i32.gt_s
                      if  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    local.get 13
                                    i32.load offset=88
                                    local.tee 14
                                    i32.const 28
                                    i32.shr_u
                                    br_table 0 (;@16;) 4 (;@12;) 1 (;@15;) 3 (;@13;) 1 (;@15;) 1 (;@15;) 0 (;@16;) 4 (;@12;) 2 (;@14;) 2 (;@14;) 5 (;@11;) 5 (;@11;) 5 (;@11;) 5 (;@11;) 4 (;@12;) 5 (;@11;)
                                  end
                                  local.get 13
                                  i32.load offset=4
                                  i32.const 20
                                  i32.add
                                  local.get 14
                                  local.get 27
                                  call $fn_1104
                                  local.set 18
                                  br 6 (;@9;)
                                end
                                local.get 13
                                local.get 13
                                i32.load offset=4
                                i32.const 20
                                i32.add
                                local.get 14
                                i32.const 1
                                local.get 5
                                i32.const 12
                                i32.add
                                call $fn_1999
                                i32.const 1
                                local.get 27
                                local.get 4
                                call $fn_1711
                                local.set 18
                                br 5 (;@9;)
                              end
                              local.get 13
                              local.get 13
                              i32.load offset=4
                              i32.const 20
                              i32.add
                              local.get 14
                              i32.const 1
                              call $fn_1998
                              i32.const 1
                              local.get 27
                              local.get 4
                              call $fn_1711
                              local.set 18
                              br 4 (;@9;)
                            end
                            local.get 13
                            local.get 14
                            i32.const 1
                            local.get 27
                            local.get 4
                            call $fn_1711
                            local.set 18
                            br 3 (;@9;)
                          end
                          local.get 4
                          i32.const 17
                          i32.store
                          br 2 (;@9;)
                        end
                        local.get 4
                        i32.const 5
                        i32.store
                        br 1 (;@9;)
                      end
                      local.get 4
                      i32.const 2
                      i32.store
                    end
                    local.get 5
                    i32.const 16
                    i32.add
                    global.set 0
                    local.get 18
                    local.set 14
                    block  ;; label = @9
                      local.get 4
                      i32.load
                      local.tee 5
                      i32.const 0
                      i32.gt_s
                      if  ;; label = @10
                        local.get 5
                        i32.const 2
                        i32.ne
                        br_if 1 (;@9;)
                        local.get 4
                        i32.const -127
                        i32.store
                      end
                      local.get 14
                      if  ;; label = @10
                        local.get 9
                        local.get 12
                        i32.load offset=16
                        local.tee 6
                        i32.ge_s
                        if  ;; label = @11
                          block  ;; label = @12
                            local.get 6
                            i32.const 0
                            i32.le_s
                            br_if 0 (;@12;)
                            local.get 6
                            i32.const 1
                            i32.shl
                            local.tee 5
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 8
                            local.get 14
                            local.get 5
                            memory.copy
                          end
                          local.get 8
                          local.get 9
                          local.get 12
                          i32.load offset=16
                          local.get 4
                          call $fn_781
                          local.set 6
                          br 2 (;@9;)
                        end
                        local.get 4
                        i32.const 15
                        i32.store
                        br 1 (;@9;)
                      end
                      local.get 9
                      local.get 12
                      i32.load offset=124
                      local.tee 6
                      i32.ge_s
                      if  ;; label = @10
                        local.get 12
                        i32.load offset=72
                        local.get 8
                        local.get 6
                        call $fn_1721
                        local.get 8
                        local.get 9
                        local.get 12
                        i32.load offset=124
                        local.get 4
                        call $fn_781
                        local.set 6
                        br 1 (;@9;)
                      end
                      local.get 4
                      i32.const 15
                      i32.store
                    end
                    local.get 13
                    if  ;; label = @9
                      local.get 13
                      call $fn_305
                    end
                    local.get 16
                    if  ;; label = @9
                      local.get 16
                      call $fn_305
                    end
                    local.get 17
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 17
                    call $fn_305
                    br 1 (;@7;)
                  end
                  i32.const 57482
                  local.get 1
                  i32.const 701984
                  local.get 14
                  local.get 12
                  i32.load offset=72
                  local.tee 5
                  local.get 5
                  local.get 8
                  local.get 9
                  local.get 4
                  call $fn_1701
                  local.set 6
                end
                local.get 12
                i32.load8_u offset=80
                i32.eqz
                br_if 0 (;@6;)
                local.get 12
                i32.load offset=72
                call $fn_214
              end
              local.get 12
              i32.const 128
              i32.add
              global.set 0
              block  ;; label = @6
                local.get 11
                i32.load offset=36
                local.tee 5
                i32.eqz
                if  ;; label = @7
                  i32.const 0
                  local.set 5
                  local.get 9
                  local.set 7
                  br 1 (;@6;)
                end
                local.get 6
                i32.eqz
                if  ;; label = @7
                  local.get 11
                  local.get 5
                  i32.const 1
                  i32.sub
                  local.tee 5
                  i32.store offset=36
                end
                local.get 28
                local.get 8
                local.get 35
                select
                local.set 8
              end
              local.get 5
              local.get 6
              i32.add
              local.set 6
              i32.const 1
            end
            local.set 29
            block (result i32)  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 6
                  i32.const 0
                  i32.gt_s
                  if  ;; label = @8
                    local.get 11
                    i32.load offset=24
                    local.tee 19
                    local.get 6
                    i32.add
                    local.tee 18
                    local.get 7
                    i32.gt_s
                    br_if 2 (;@6;)
                    i32.const 0
                    local.set 9
                    block  ;; label = @9
                      local.get 8
                      local.tee 5
                      i32.const -1
                      i32.xor
                      local.get 5
                      local.get 6
                      i32.const 1
                      i32.shl
                      i32.add
                      local.tee 42
                      local.get 5
                      i32.const 2
                      i32.add
                      local.tee 12
                      local.get 12
                      local.get 42
                      i32.lt_u
                      select
                      i32.add
                      local.tee 7
                      i32.const 14
                      i32.lt_u
                      br_if 0 (;@9;)
                      local.get 5
                      i32.const 14
                      i32.add
                      local.set 27
                      local.get 5
                      i32.const 12
                      i32.add
                      local.set 35
                      local.get 5
                      i32.const 10
                      i32.add
                      local.set 17
                      local.get 5
                      i32.const 8
                      i32.add
                      local.set 16
                      local.get 5
                      i32.const 6
                      i32.add
                      local.set 28
                      local.get 5
                      i32.const 4
                      i32.add
                      local.set 13
                      local.get 5
                      local.get 7
                      i32.const 1
                      i32.shr_u
                      i32.const 1
                      i32.add
                      local.tee 14
                      i32.const -8
                      i32.and
                      local.tee 9
                      i32.const 1
                      i32.shl
                      i32.add
                      local.set 5
                      i32.const 0
                      local.set 6
                      loop  ;; label = @10
                        local.get 57
                        local.get 58
                        local.get 8
                        local.get 6
                        i32.const 1
                        i32.shl
                        local.tee 20
                        i32.add
                        local.tee 7
                        v128.load align=2
                        local.tee 56
                        local.get 55
                        i16x8.ne
                        local.get 56
                        local.get 59
                        i16x8.eq
                        local.tee 53
                        v128.and
                        i32.const 15
                        i16x8.shl
                        i32.const 15
                        i16x8.shr_s
                        v128.bitselect
                        local.set 54
                        local.get 56
                        local.get 55
                        i16x8.eq
                        local.get 53
                        v128.or
                        local.tee 53
                        i16x8.extract_lane_u 0
                        i32.const 1
                        i32.and
                        if  ;; label = @11
                          local.get 7
                          local.get 54
                          v128.store16_lane 0
                        end
                        local.get 53
                        i16x8.extract_lane_u 1
                        i32.const 1
                        i32.and
                        if  ;; label = @11
                          local.get 12
                          local.get 20
                          i32.add
                          local.get 54
                          v128.store16_lane 1
                        end
                        local.get 53
                        i16x8.extract_lane_u 2
                        i32.const 1
                        i32.and
                        if  ;; label = @11
                          local.get 13
                          local.get 20
                          i32.add
                          local.get 54
                          v128.store16_lane 2
                        end
                        local.get 53
                        i16x8.extract_lane_u 3
                        i32.const 1
                        i32.and
                        if  ;; label = @11
                          local.get 20
                          local.get 28
                          i32.add
                          local.get 54
                          v128.store16_lane 3
                        end
                        local.get 53
                        i16x8.extract_lane_u 4
                        i32.const 1
                        i32.and
                        if  ;; label = @11
                          local.get 16
                          local.get 20
                          i32.add
                          local.get 54
                          v128.store16_lane 4
                        end
                        local.get 53
                        i16x8.extract_lane_u 5
                        i32.const 1
                        i32.and
                        if  ;; label = @11
                          local.get 17
                          local.get 20
                          i32.add
                          local.get 54
                          v128.store16_lane 5
                        end
                        local.get 53
                        i16x8.extract_lane_u 6
                        i32.const 1
                        i32.and
                        if  ;; label = @11
                          local.get 20
                          local.get 35
                          i32.add
                          local.get 54
                          v128.store16_lane 6
                        end
                        local.get 53
                        i16x8.extract_lane_u 7
                        i32.const 1
                        i32.and
                        if  ;; label = @11
                          local.get 20
                          local.get 27
                          i32.add
                          local.get 54
                          v128.store16_lane 7
                        end
                        local.get 6
                        i32.const 8
                        i32.add
                        local.tee 6
                        local.get 9
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.get 9
                      local.get 14
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 9
                      i32.const 1
                      i32.sub
                      local.set 7
                      br 2 (;@7;)
                    end
                    loop  ;; label = @9
                      local.get 32
                      local.set 7
                      block  ;; label = @10
                        local.get 31
                        local.get 5
                        i32.load16_u
                        local.tee 6
                        i32.ne
                        if  ;; label = @11
                          local.get 38
                          local.set 7
                          local.get 6
                          local.get 33
                          i32.ne
                          br_if 1 (;@10;)
                        end
                        local.get 5
                        local.get 7
                        i32.store16
                      end
                      local.get 9
                      local.tee 7
                      i32.const 1
                      i32.add
                      local.set 9
                      local.get 42
                      local.get 5
                      i32.const 2
                      i32.add
                      local.tee 5
                      i32.gt_u
                      br_if 0 (;@9;)
                    end
                    br 1 (;@7;)
                  end
                  i32.const 1
                  local.get 29
                  br_if 2 (;@5;)
                  drop
                  local.get 10
                  local.get 11
                  i32.load offset=24
                  i32.const 0
                  local.get 10
                  local.get 34
                  i32.ne
                  select
                  i32.sub
                  local.tee 10
                  local.get 34
                  i32.sub
                  local.tee 39
                  i32.const 0
                  i32.gt_s
                  br 2 (;@5;)
                end
                local.get 19
                i32.const 0
                i32.le_s
                if  ;; label = @7
                  local.get 5
                  local.set 8
                  br 1 (;@6;)
                end
                i32.const 0
                local.set 9
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 19
                    i32.const 8
                    i32.lt_u
                    br_if 0 (;@8;)
                    local.get 8
                    local.get 30
                    i32.sub
                    local.get 7
                    i32.const 1
                    i32.shl
                    i32.add
                    i32.const 4
                    i32.sub
                    i32.const 16
                    i32.lt_u
                    br_if 0 (;@8;)
                    local.get 5
                    local.get 19
                    i32.const 2147483640
                    i32.and
                    local.tee 13
                    i32.const 1
                    i32.shl
                    i32.add
                    local.set 8
                    i32.const 0
                    local.set 7
                    loop  ;; label = @9
                      local.get 5
                      local.get 7
                      i32.const 1
                      i32.shl
                      local.tee 6
                      i32.add
                      local.get 6
                      local.get 21
                      i32.add
                      v128.load align=2
                      v128.store align=2
                      local.get 7
                      i32.const 8
                      i32.add
                      local.tee 7
                      local.get 13
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 13
                    local.get 19
                    i32.eq
                    br_if 2 (;@6;)
                    br 1 (;@7;)
                  end
                  i32.const 0
                  local.set 13
                  local.get 5
                  local.set 8
                end
                local.get 13
                local.set 5
                local.get 19
                i32.const 3
                i32.and
                local.tee 7
                if  ;; label = @7
                  loop  ;; label = @8
                    local.get 8
                    local.get 21
                    local.get 5
                    i32.const 1
                    i32.shl
                    i32.add
                    i32.load16_u
                    i32.store16
                    local.get 5
                    i32.const 1
                    i32.add
                    local.set 5
                    local.get 8
                    i32.const 2
                    i32.add
                    local.set 8
                    local.get 9
                    i32.const 1
                    i32.add
                    local.tee 9
                    local.get 7
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 13
                local.get 19
                i32.sub
                i32.const -4
                i32.gt_u
                br_if 0 (;@6;)
                loop  ;; label = @7
                  local.get 8
                  local.get 21
                  local.get 5
                  i32.const 1
                  i32.shl
                  local.tee 7
                  i32.add
                  i32.load16_u
                  i32.store16
                  local.get 8
                  local.get 7
                  local.get 47
                  i32.add
                  i32.load16_u
                  i32.store16 offset=2
                  local.get 8
                  local.get 7
                  local.get 46
                  i32.add
                  i32.load16_u
                  i32.store16 offset=4
                  local.get 8
                  local.get 7
                  local.get 45
                  i32.add
                  i32.load16_u
                  i32.store16 offset=6
                  local.get 8
                  i32.const 8
                  i32.add
                  local.set 8
                  local.get 5
                  i32.const 4
                  i32.add
                  local.tee 5
                  local.get 19
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 10
              local.get 18
              i32.add
              local.set 10
              i32.const 1
            end
            local.set 13
            local.get 36
            i32.const 1
            i32.add
            local.set 36
          end
          local.get 4
          i32.load
          i32.const 15
          i32.eq
          if  ;; label = @4
            local.get 4
            i32.const 0
            i32.store
          end
          local.get 29
          i32.eqz
          if  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 23
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 13
                      i32.const 255
                      i32.and
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 11
                      i32.load offset=20
                      local.get 37
                      local.get 25
                      select
                      local.tee 14
                      local.get 24
                      i32.const 3
                      i32.add
                      local.tee 5
                      i32.sub
                      local.tee 16
                      local.get 10
                      i32.add
                      local.tee 6
                      local.get 3
                      i32.gt_s
                      br_if 3 (;@6;)
                      local.get 2
                      local.get 10
                      i32.const 1
                      i32.shl
                      local.tee 9
                      i32.add
                      local.set 8
                      local.get 16
                      i32.const 0
                      i32.le_s
                      if  ;; label = @10
                        local.get 5
                        local.set 24
                        local.get 6
                        local.set 10
                        br 5 (;@5;)
                      end
                      i32.const 0
                      local.set 7
                      block  ;; label = @10
                        local.get 16
                        i32.const 8
                        i32.ge_u
                        if  ;; label = @11
                          local.get 9
                          local.get 51
                          i32.add
                          local.get 24
                          i32.const 1
                          i32.shl
                          local.get 15
                          i32.add
                          i32.sub
                          i32.const 16
                          i32.ge_u
                          br_if 1 (;@10;)
                        end
                        local.get 8
                        local.set 9
                        br 2 (;@8;)
                      end
                      local.get 15
                      local.get 5
                      i32.const 1
                      i32.shl
                      i32.add
                      local.set 28
                      local.get 5
                      local.get 16
                      i32.const 2147483640
                      i32.and
                      local.tee 7
                      i32.add
                      local.set 5
                      local.get 8
                      local.get 7
                      i32.const 1
                      i32.shl
                      i32.add
                      local.set 9
                      i32.const 0
                      local.set 10
                      loop  ;; label = @10
                        local.get 8
                        local.get 10
                        i32.const 1
                        i32.shl
                        local.tee 24
                        i32.add
                        local.get 24
                        local.get 28
                        i32.add
                        v128.load align=2
                        v128.store align=2
                        local.get 10
                        i32.const 8
                        i32.add
                        local.tee 10
                        local.get 7
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.get 7
                      local.get 16
                      i32.ne
                      br_if 1 (;@8;)
                      br 2 (;@7;)
                    end
                    local.get 25
                    i32.eqz
                    if  ;; label = @9
                      i32.const 0
                      local.set 22
                      i32.const 0
                      local.set 10
                      br 4 (;@5;)
                    end
                    local.get 10
                    i32.const 0
                    i32.le_s
                    br_if 3 (;@5;)
                    local.get 41
                    local.get 39
                    local.get 23
                    select
                    local.set 10
                    local.get 2
                    i32.eqz
                    br_if 3 (;@5;)
                    local.get 22
                    i32.eqz
                    br_if 3 (;@5;)
                    local.get 3
                    local.get 10
                    local.get 22
                    i32.add
                    i32.lt_s
                    if  ;; label = @9
                      i32.const 1
                      local.set 43
                      i32.const 0
                      local.set 22
                      br 4 (;@5;)
                    end
                    local.get 2
                    local.get 40
                    local.get 34
                    local.get 23
                    select
                    i32.const 1
                    i32.shl
                    i32.add
                    local.set 5
                    block  ;; label = @9
                      local.get 10
                      i32.const 0
                      i32.le_s
                      br_if 0 (;@9;)
                      local.get 10
                      i32.const 1
                      i32.shl
                      local.tee 7
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 2
                      local.get 5
                      local.get 7
                      memory.copy
                    end
                    br 3 (;@5;)
                  end
                  loop  ;; label = @8
                    local.get 9
                    local.get 15
                    local.get 5
                    i32.const 1
                    i32.shl
                    i32.add
                    i32.load16_u
                    i32.store16
                    local.get 9
                    i32.const 2
                    i32.add
                    local.set 9
                    local.get 5
                    i32.const 1
                    i32.add
                    local.set 5
                    local.get 7
                    i32.const 1
                    i32.add
                    local.tee 7
                    local.get 16
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 9
                local.set 8
              end
              local.get 14
              local.set 24
              local.get 6
              local.set 10
            end
            local.get 25
            i32.const 1
            i32.add
            local.set 25
          end
          local.get 25
          i32.const 2
          i32.lt_s
          br_if 0 (;@3;)
        end
        local.get 26
        if  ;; label = @3
          local.get 26
          call $fn_1716
        end
        local.get 43
        i32.const 1
        local.set 43
        br_if 0 (;@2;)
      end
      local.get 2
      local.get 3
      local.get 10
      local.get 4
      call $fn_781
      local.set 8
    end
    local.get 11
    i32.const 96
    i32.add
    global.set 0
    local.get 8)
  ;; Function 4897
  ;; Public source: uloc_getTableStringWithFallback | third_party/externals/icu/source/common/locresdata.cpp | match: likely
  (func $fn_4897 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 304
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      local.get 6
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 8
      i32.const 0
      i32.store offset=300
      local.get 0
      local.get 1
      i32.const 0
      local.get 8
      i32.const 300
      i32.add
      call $fn_779
      local.set 10
      block  ;; label = @2
        local.get 8
        i32.load offset=300
        local.tee 7
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 6
          local.get 7
          i32.store
          br 1 (;@2;)
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 7
              i32.const 128
              i32.add
              br_table 0 (;@5;) 1 (;@4;) 2 (;@3;)
            end
            local.get 6
            i32.load
            i32.const -127
            i32.eq
            br_if 1 (;@3;)
          end
          local.get 6
          local.get 7
          i32.store
        end
        local.get 8
        i32.const 25
        i32.add
        local.set 14
        loop  ;; label = @3
          local.get 8
          i32.const 188
          i32.add
          local.tee 7
          i32.const 0
          i32.const 112
          memory.fill
          local.get 7
          local.set 11
          local.get 8
          i32.const 76
          i32.add
          local.tee 7
          i32.const 0
          i32.const 112
          memory.fill
          local.get 7
          local.get 10
          local.get 2
          local.get 11
          local.get 8
          i32.const 300
          i32.add
          local.tee 7
          call $fn_955
          drop
          local.get 3
          if  ;; label = @4
            local.get 11
            local.get 3
            local.get 11
            local.get 7
            call $fn_955
            drop
          end
          block  ;; label = @4
            block  ;; label = @5
              local.get 8
              i32.load offset=300
              local.tee 7
              i32.const 0
              i32.gt_s
              br_if 0 (;@5;)
              local.get 11
              local.get 4
              local.get 5
              local.get 8
              i32.const 300
              i32.add
              call $fn_1710
              local.set 12
              i32.const 0
              local.set 9
              local.get 8
              i32.load offset=300
              local.tee 7
              i32.const 0
              i32.le_s
              br_if 1 (;@4;)
              local.get 6
              local.get 7
              i32.store
              local.get 8
              i32.const 0
              i32.store offset=300
              block  ;; label = @6
                block (result i32)  ;; label = @7
                  local.get 2
                  i32.const 36383
                  call $fn_235
                  i32.eqz
                  if  ;; label = @8
                    block  ;; label = @9
                      block (result i32)  ;; label = @10
                        i32.const 1810624
                        local.get 4
                        local.tee 7
                        i32.const 75943
                        call $fn_235
                        i32.eqz
                        br_if 0 (;@10;)
                        drop
                        i32.const 1810628
                        local.get 7
                        i32.const 71220
                        call $fn_235
                        i32.eqz
                        br_if 0 (;@10;)
                        drop
                        i32.const 1810632
                        local.get 7
                        i32.const 72608
                        call $fn_235
                        i32.eqz
                        br_if 0 (;@10;)
                        drop
                        i32.const 1810636
                        local.get 7
                        i32.const 79234
                        call $fn_235
                        i32.eqz
                        br_if 0 (;@10;)
                        drop
                        i32.const 1810640
                        local.get 7
                        i32.const 70623
                        call $fn_235
                        i32.eqz
                        br_if 0 (;@10;)
                        drop
                        i32.const 1810644
                        local.get 7
                        i32.const 70761
                        call $fn_235
                        i32.eqz
                        br_if 0 (;@10;)
                        drop
                        i32.const 1810648
                        local.get 7
                        i32.const 71083
                        call $fn_235
                        i32.eqz
                        br_if 0 (;@10;)
                        drop
                        i32.const 1810652
                        local.get 7
                        i32.const 76813
                        call $fn_235
                        i32.eqz
                        br_if 0 (;@10;)
                        drop
                        i32.const 1810656
                        local.get 7
                        i32.const 76786
                        call $fn_235
                        i32.eqz
                        br_if 0 (;@10;)
                        drop
                        i32.const 1810660
                        local.get 7
                        i32.const 71122
                        call $fn_235
                        i32.eqz
                        br_if 0 (;@10;)
                        drop
                        i32.const 1810664
                        local.get 7
                        i32.const 74862
                        call $fn_235
                        i32.eqz
                        br_if 0 (;@10;)
                        drop
                        i32.const 1810668
                        local.get 7
                        i32.const 76451
                        call $fn_235
                        i32.eqz
                        br_if 0 (;@10;)
                        drop
                        i32.const 1810672
                        local.get 7
                        i32.const 78857
                        call $fn_235
                        i32.eqz
                        br_if 0 (;@10;)
                        drop
                        i32.const 1810676
                        local.get 7
                        i32.const 78854
                        call $fn_235
                        i32.eqz
                        br_if 0 (;@10;)
                        drop
                        i32.const 1810680
                        local.get 7
                        i32.const 71105
                        call $fn_235
                        i32.eqz
                        br_if 0 (;@10;)
                        drop
                        local.get 7
                        i32.const 72631
                        call $fn_235
                        br_if 1 (;@9;)
                        i32.const 1810684
                      end
                      i32.const 1810624
                      i32.sub
                      i32.const 14
                      i32.shl
                      i32.const 16
                      i32.shr_s
                      i32.const 2
                      i32.shl
                      i32.const 1810704
                      i32.add
                      i32.load
                      local.set 7
                    end
                    local.get 7
                    br 1 (;@7;)
                  end
                  local.get 2
                  i32.const 36645
                  call $fn_235
                  br_if 3 (;@4;)
                  block  ;; label = @8
                    block (result i32)  ;; label = @9
                      i32.const 1810784
                      local.get 4
                      local.tee 7
                      i32.const 49342
                      call $fn_235
                      i32.eqz
                      br_if 0 (;@9;)
                      drop
                      i32.const 1810788
                      local.get 7
                      i32.const 26842
                      call $fn_235
                      i32.eqz
                      br_if 0 (;@9;)
                      drop
                      i32.const 1810792
                      local.get 7
                      i32.const 54035
                      call $fn_235
                      i32.eqz
                      br_if 0 (;@9;)
                      drop
                      i32.const 1810796
                      local.get 7
                      i32.const 26839
                      call $fn_235
                      i32.eqz
                      br_if 0 (;@9;)
                      drop
                      local.get 7
                      i32.const 46573
                      call $fn_235
                      br_if 1 (;@8;)
                      i32.const 1810800
                    end
                    i32.const 1810784
                    i32.sub
                    i32.const 14
                    i32.shl
                    i32.const 16
                    i32.shr_s
                    i32.const 2
                    i32.shl
                    i32.const 1810816
                    i32.add
                    i32.load
                    local.set 7
                  end
                  local.get 7
                end
                local.tee 7
                i32.eqz
                br_if 0 (;@6;)
                local.get 4
                local.get 7
                i32.eq
                br_if 0 (;@6;)
                local.get 11
                local.get 7
                local.get 5
                local.get 8
                i32.const 300
                i32.add
                call $fn_1710
                local.set 12
                local.get 8
                i32.load offset=300
                local.tee 7
                i32.const 0
                i32.gt_s
                br_if 1 (;@5;)
                local.get 6
                local.get 7
                i32.store
                br 2 (;@4;)
              end
              local.get 8
              i32.load offset=300
              local.tee 7
              i32.const 0
              i32.le_s
              br_if 1 (;@4;)
            end
            local.get 8
            i32.const 0
            i32.store offset=72
            local.get 6
            local.get 7
            i32.store
            local.get 8
            i32.const 0
            i32.store offset=300
            local.get 11
            i32.const 53789
            local.get 8
            i32.const 72
            i32.add
            local.get 8
            i32.const 300
            i32.add
            call $fn_1710
            local.set 7
            local.get 8
            i32.load offset=300
            local.tee 9
            i32.const 0
            i32.gt_s
            if  ;; label = @5
              local.get 6
              local.get 9
              i32.store
              i32.const 0
              local.set 9
              br 1 (;@4;)
            end
            local.get 8
            i32.const 0
            i32.store offset=68
            local.get 8
            i32.const 40
            i32.store offset=20
            local.get 8
            local.get 14
            i32.store offset=16
            local.get 8
            i32.const 0
            i32.store16 offset=24
            local.get 8
            i32.const 16
            i32.add
            local.get 7
            local.get 8
            i32.load offset=72
            local.get 8
            i32.const 300
            i32.add
            call $fn_1200
            local.get 8
            i32.const 8
            i32.add
            local.get 1
            call $fn_283
            local.set 16
            block (result i32)  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 8
                  i32.load offset=12
                  local.tee 9
                  local.get 8
                  i32.load offset=68
                  i32.ne
                  if  ;; label = @8
                    local.get 8
                    i32.load offset=16
                    local.set 7
                    br 1 (;@7;)
                  end
                  i32.const 5
                  local.set 13
                  local.get 9
                  if  ;; label = @8
                    local.get 8
                    i32.load offset=16
                    local.tee 7
                    local.get 16
                    i32.load
                    local.get 9
                    call $fn_219
                    br_if 1 (;@7;)
                  end
                  local.get 10
                  local.set 7
                  br 1 (;@6;)
                end
                local.get 0
                local.get 7
                i32.const 0
                local.get 8
                i32.const 300
                i32.add
                call $fn_779
                local.set 7
                local.get 10
                if  ;; label = @7
                  local.get 10
                  call $fn_305
                end
                i32.const 1
                local.get 8
                i32.load offset=300
                local.tee 13
                i32.const 0
                i32.le_s
                br_if 1 (;@5;)
                drop
              end
              local.get 6
              local.get 13
              i32.store
              i32.const 0
            end
            local.set 9
            local.get 8
            i32.load8_u offset=24
            if  ;; label = @5
              local.get 8
              i32.load offset=16
              call $fn_214
            end
            local.get 7
            local.set 10
          end
          call $fn_305
          local.get 11
          call $fn_305
          local.get 9
          br_if 0 (;@3;)
        end
      end
      local.get 10
      i32.eqz
      br_if 0 (;@1;)
      local.get 10
      call $fn_305
    end
    local.get 8
    i32.const 304
    i32.add
    global.set 0
    local.get 12)
  ;; Function 4898
  (func $fn_4898 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.eqz
    if  ;; label = @1
      local.get 1
      call $fn_856
      return
    end
    local.get 1
    local.get 0
    call $fn_904
    local.get 1
    i32.const 64
    i32.const 0
    local.get 1
    i32.load offset=8
    local.get 1
    i32.load16_s offset=4
    local.tee 0
    i32.const 5
    i32.shr_s
    local.get 0
    i32.const 0
    i32.lt_s
    select
    call $fn_1107
    local.set 0
    local.get 1
    i32.const 46
    i32.const 0
    local.get 1
    i32.load offset=8
    local.get 1
    i32.load16_s offset=4
    local.tee 2
    i32.const 5
    i32.shr_s
    local.get 2
    i32.const 0
    i32.lt_s
    select
    call $fn_1107
    local.set 4
    local.get 1
    i32.load offset=8
    local.set 3
    local.get 1
    i32.load16_s offset=4
    local.set 2
    block  ;; label = @1
      local.get 0
      local.get 4
      local.get 0
      local.get 0
      local.get 4
      i32.gt_s
      select
      local.get 4
      i32.const 0
      i32.lt_s
      select
      local.tee 4
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 2
        i32.const 5
        i32.shr_s
        local.set 5
        br 1 (;@1;)
      end
      local.get 3
      local.get 2
      i32.const 5
      i32.shr_s
      local.tee 5
      local.get 2
      i32.const 0
      i32.lt_s
      select
      local.set 4
    end
    i32.const 0
    local.set 0
    local.get 4
    local.get 1
    i32.const 95
    i32.const 0
    local.get 3
    local.get 5
    local.get 2
    i32.const 0
    i32.lt_s
    select
    call $fn_1107
    local.tee 2
    local.get 2
    i32.const 0
    i32.lt_s
    select
    local.tee 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      i32.const 6
      i32.add
      local.set 5
      loop  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.get 1
          i32.load offset=8
          local.get 1
          i32.load16_s offset=4
          local.tee 3
          i32.const 5
          i32.shr_s
          local.get 3
          i32.const 0
          i32.lt_s
          select
          i32.ge_u
          br_if 0 (;@3;)
          local.get 0
          i32.const 1
          i32.shl
          local.get 5
          local.get 1
          i32.load offset=16
          local.get 3
          i32.const 2
          i32.and
          select
          i32.add
          i32.load16_u
          local.tee 3
          i32.const 65
          i32.sub
          i32.const 65535
          i32.and
          i32.const 25
          i32.gt_u
          br_if 0 (;@3;)
          local.get 1
          local.get 0
          local.get 3
          i32.const 32
          i32.or
          call $fn_5061
        end
        local.get 0
        i32.const 1
        i32.add
        local.tee 0
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 2
      local.set 0
    end
    local.get 0
    local.get 4
    i32.lt_s
    if  ;; label = @1
      local.get 1
      i32.const 6
      i32.add
      local.set 3
      loop  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.get 1
          i32.load offset=8
          local.get 1
          i32.load16_s offset=4
          local.tee 2
          i32.const 5
          i32.shr_s
          local.get 2
          i32.const 0
          i32.lt_s
          select
          i32.ge_u
          br_if 0 (;@3;)
          local.get 0
          i32.const 1
          i32.shl
          local.get 3
          local.get 1
          i32.load offset=16
          local.get 2
          i32.const 2
          i32.and
          select
          i32.add
          i32.load16_u
          local.tee 2
          i32.const 97
          i32.sub
          i32.const 65535
          i32.and
          i32.const 25
          i32.gt_u
          br_if 0 (;@3;)
          local.get 1
          local.get 0
          local.get 2
          i32.const 32
          i32.sub
          i32.const 65535
          i32.and
          call $fn_5061
        end
        local.get 0
        i32.const 1
        i32.add
        local.tee 0
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 4899
  ;; Public source: SkBezierCubic::IntersectWithHorizontalLine(SkSpan<SkPoint const, 4294967295ul>, float, float*) | src/core/SkBezierCurves.cpp | match: exact
  (func $fn_4899 (type 77) (param i32 i32 f32 i32)
    (local i32 i32 i32 f64 f64 f64 f64 f64 f32 f32 f32 f32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=4
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const 1
      i32.eq
      br_if 0 (;@1;)
      local.get 4
      i32.const 2
      i32.le_u
      br_if 0 (;@1;)
      local.get 4
      i32.const 3
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      i32.load
      local.tee 4
      f32.load
      local.set 12
      local.get 4
      f32.load offset=8
      local.set 13
      local.get 4
      f32.load offset=24
      local.set 14
      local.get 4
      f32.load offset=16
      local.set 15
      i32.const 0
      local.set 1
      local.get 4
      f32.load offset=12
      f64.promote_f32
      local.tee 10
      f64.const 0x1.8p+1 (;=3;)
      f64.mul
      local.tee 8
      local.get 4
      f32.load offset=4
      f64.promote_f32
      local.tee 7
      f64.sub
      local.get 4
      f32.load offset=20
      f64.promote_f32
      f64.const 0x1.8p+1 (;=3;)
      f64.mul
      local.tee 9
      f64.sub
      local.get 4
      f32.load offset=28
      f64.promote_f32
      f64.add
      local.get 7
      f64.const 0x1.8p+1 (;=3;)
      f64.mul
      local.tee 11
      local.get 10
      f64.const 0x1.8p+2 (;=6;)
      f64.mul
      f64.sub
      local.get 9
      f64.add
      local.get 8
      local.get 11
      f64.sub
      local.get 7
      local.get 2
      f64.promote_f32
      f64.sub
      local.get 5
      call $fn_4953
      local.tee 4
      if  ;; label = @2
        local.get 5
        local.get 4
        i32.const 3
        i32.shl
        i32.add
        local.set 6
        local.get 13
        f64.promote_f32
        local.tee 7
        f64.const 0x1.8p+1 (;=3;)
        f64.mul
        local.tee 8
        local.get 12
        f64.promote_f32
        local.tee 10
        f64.const 0x1.8p+1 (;=3;)
        f64.mul
        local.tee 9
        f64.sub
        local.set 11
        local.get 9
        local.get 7
        f64.const 0x1.8p+2 (;=6;)
        f64.mul
        f64.sub
        local.get 15
        f64.promote_f32
        f64.const 0x1.8p+1 (;=3;)
        f64.mul
        local.tee 7
        f64.add
        local.set 9
        local.get 8
        local.get 10
        f64.sub
        local.get 7
        f64.sub
        local.get 14
        f64.promote_f32
        f64.add
        local.set 8
        local.get 5
        local.set 4
        loop  ;; label = @3
          block  ;; label = @4
            f64.const 0x0p+0 (;=0;)
            f64.const 0x1p+0 (;=1;)
            local.get 4
            f64.load
            local.tee 7
            local.get 7
            f32.demote_f64
            f32.const 0x1p+0 (;=1;)
            f32.eq
            select
            local.get 7
            f64.const 0x1p+0 (;=1;)
            f64.add
            f32.demote_f64
            f32.const 0x1p+0 (;=1;)
            f32.eq
            select
            local.tee 7
            f64.const 0x0p+0 (;=0;)
            f64.ge
            i32.eqz
            br_if 0 (;@4;)
            local.get 7
            f64.const 0x1p+0 (;=1;)
            f64.le
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            local.get 1
            i32.const 2
            i32.shl
            i32.add
            local.get 7
            local.get 7
            local.get 7
            local.get 8
            local.get 9
            call $fn_594
            local.get 11
            call $fn_594
            local.get 10
            call $fn_594
            f32.demote_f64
            f32.store
            local.get 1
            i32.const 1
            i32.add
            local.set 1
          end
          local.get 4
          i32.const 8
          i32.add
          local.tee 4
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 1
      i32.store offset=4
      local.get 0
      local.get 3
      i32.store
      local.get 5
      i32.const 32
      i32.add
      global.set 0
      return
    end
    unreachable)

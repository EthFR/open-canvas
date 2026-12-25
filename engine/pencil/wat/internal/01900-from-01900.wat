  ;; Function 1900
  ;; Public source: SkOpAngle::insert(SkOpAngle*) | src/pathops/SkOpAngle.cpp | match: exact
  (func $fn_1900 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=200
        local.tee 6
        i32.eqz
        if  ;; label = @3
          local.get 1
          local.set 4
          br 1 (;@2;)
        end
        local.get 0
        local.set 2
        loop  ;; label = @3
          block  ;; label = @4
            local.get 5
            local.set 3
            local.get 2
            i32.load offset=200
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.const 1
            i32.add
            local.set 5
            local.get 0
            local.get 2
            i32.ne
            br_if 1 (;@3;)
          end
        end
        local.get 1
        local.set 2
        loop  ;; label = @3
          block  ;; label = @4
            local.get 4
            local.set 5
            local.get 2
            i32.load offset=200
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            i32.const 1
            i32.add
            local.set 4
            local.get 1
            local.get 2
            i32.ne
            br_if 1 (;@3;)
          end
        end
        block  ;; label = @3
          local.get 3
          local.get 5
          i32.ge_u
          if  ;; label = @4
            local.get 1
            local.set 2
            loop  ;; label = @5
              local.get 0
              local.get 2
              i32.eq
              br_if 2 (;@3;)
              local.get 2
              i32.load offset=200
              local.tee 2
              local.get 1
              i32.ne
              br_if 0 (;@5;)
            end
            loop  ;; label = @5
              local.get 2
              i32.load offset=200
              i32.const 0
              local.set 5
              local.get 2
              i32.const 0
              i32.store offset=200
              local.get 0
              local.get 2
              call $fn_1900
              drop
              local.tee 2
              local.get 1
              i32.ne
              br_if 0 (;@5;)
            end
            br 3 (;@1;)
          end
          local.get 0
          i32.load offset=200
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.set 4
            local.get 1
            local.set 0
            br 2 (;@2;)
          end
          local.get 0
          local.set 2
          loop  ;; label = @4
            local.get 1
            local.get 2
            i32.eq
            br_if 1 (;@3;)
            local.get 2
            i32.load offset=200
            local.tee 2
            local.get 0
            i32.ne
            br_if 0 (;@4;)
          end
          loop  ;; label = @4
            local.get 2
            i32.load offset=200
            i32.const 0
            local.set 5
            local.get 2
            i32.const 0
            i32.store offset=200
            local.get 1
            local.get 2
            call $fn_1900
            drop
            local.tee 2
            local.get 0
            i32.ne
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        i32.const 1
        return
      end
      local.get 6
      i32.const 0
      i32.ne
      local.set 5
      local.get 0
      local.set 3
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=200
            local.tee 2
            if  ;; label = @5
              local.get 2
              i32.load offset=200
              local.set 3
              local.get 4
              local.get 0
              call $fn_4272
              local.set 1
              local.get 0
              local.get 3
              i32.ne
              if  ;; label = @6
                local.get 1
                i32.eqz
                br_if 2 (;@4;)
                local.get 2
                local.set 3
                local.get 0
                local.get 4
                i32.store offset=200
                br 4 (;@2;)
              end
              local.get 1
              i32.eqz
              br_if 2 (;@3;)
              local.get 2
              local.set 3
            end
            local.get 0
            local.get 4
            i32.store offset=200
            br 2 (;@2;)
          end
          i32.const 0
          local.set 1
          loop  ;; label = @4
            block  ;; label = @5
              local.get 0
              local.get 2
              i32.ne
              br_if 0 (;@5;)
              local.get 1
              i32.const 1
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 5
              return
            end
            local.get 0
            local.get 2
            i32.eq
            local.set 7
            local.get 2
            i32.load offset=200
            local.set 3
            local.get 4
            local.get 2
            call $fn_4272
            local.get 2
            local.set 6
            local.get 3
            local.set 2
            local.get 1
            local.get 7
            i32.or
            local.tee 1
            local.get 4
            i32.load8_u offset=230
            i32.and
            i32.const 1
            i32.and
            i32.eq
            br_if 0 (;@4;)
          end
          local.get 6
          local.get 4
          i32.store offset=200
          br 1 (;@2;)
        end
        local.get 2
        local.get 4
        i32.store offset=200
        local.get 0
        local.set 3
      end
      local.get 4
      local.get 3
      i32.store offset=200
    end
    local.get 5
    i32.const 1
    i32.or)
  ;; Function 1901
  ;; Public source: SkOpSpan::setWindSum(int) | src/pathops/SkOpSpan.cpp | match: exact
  (func $fn_1901 (type 2) (param i32 i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=68
      local.tee 2
      i32.const -2147483647
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=32
      i32.load offset=152
      i32.load
      i32.const 1
      i32.store8 offset=17
      return
    end
    local.get 0
    local.get 1
    i32.store offset=68)
  ;; Function 1902
  ;; Public source: skia::textlayout::TextLine::~TextLine() | modules/skparagraph/src/ParagraphImpl.cpp | match: likely
  (func $fn_1902 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.load offset=168
    local.tee 2
    if  ;; label = @1
      local.get 2
      local.set 1
      local.get 0
      i32.load offset=172
      local.tee 3
      local.get 2
      i32.ne
      if  ;; label = @2
        i32.const 1832296
        i64.load
        local.set 6
        loop  ;; label = @3
          local.get 3
          i32.const 48
          i32.sub
          local.tee 1
          i32.load8_u
          local.tee 5
          i32.const 255
          i32.ne
          if  ;; label = @4
            local.get 4
            local.get 6
            i64.store offset=8
            local.get 4
            i32.const 7
            i32.add
            local.get 3
            i32.const 100
            i32.sub
            local.get 4
            i32.const 8
            i32.add
            local.get 5
            i32.const 2
            i32.shl
            i32.add
            i32.load
            call_indirect (type 2)
          end
          local.get 1
          i32.const 255
          i32.store8
          block  ;; label = @4
            local.get 3
            i32.const 112
            i32.sub
            local.tee 3
            i32.load
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            call $fn_756
            call $free_if_nonzero_208
          end
          local.get 2
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 0
        i32.load offset=168
        local.set 1
      end
      local.get 0
      local.get 2
      i32.store offset=172
      local.get 0
      i32.load offset=176
      drop
      local.get 1
      call $free
    end
    local.get 0
    i32.load offset=100
    local.set 2
    local.get 0
    i32.const 0
    i32.store offset=100
    local.get 2
    if  ;; label = @1
      local.get 2
      i32.const 188
      i32.add
      call $fn_209
      drop
      local.get 2
      i32.load8_u offset=88
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 2
        i32.load offset=80
        call $free_if_nonzero_208
      end
      block  ;; label = @2
        local.get 2
        i32.load offset=76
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
        call $free_if_nonzero_208
      end
      block  ;; label = @2
        local.get 2
        i32.load offset=20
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
      local.get 2
      call $free
    end
    local.get 0
    i32.load offset=96
    local.set 2
    local.get 0
    i32.const 0
    i32.store offset=96
    local.get 2
    if  ;; label = @1
      local.get 2
      i32.const 188
      i32.add
      call $fn_209
      drop
      local.get 2
      i32.load8_u offset=88
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 2
        i32.load offset=80
        call $free_if_nonzero_208
      end
      block  ;; label = @2
        local.get 2
        i32.load offset=76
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
        call $free_if_nonzero_208
      end
      block  ;; label = @2
        local.get 2
        i32.load offset=20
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
      local.get 2
      call $free
    end
    local.get 0
    i32.load8_u offset=68
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=60
      call $free_if_nonzero_208
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 1903
  ;; Public source: skia::textlayout::TextWrapper::TextStretch::extend(skia::textlayout::ParagraphImpl*, skia::textlayout::Cluster*) | modules/skparagraph/src/TextWrapper.cpp | match: exact
  (func $fn_1903 (type 4) (param i32 i32 i32)
    (local f32 f32 f32 i32 v128 v128)
    local.get 0
    i32.load
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 2
      i32.load offset=12
      i32.store offset=4
      local.get 0
      local.get 2
      i32.store
    end
    local.get 0
    local.get 2
    i32.load offset=16
    i32.store offset=12
    local.get 0
    local.get 2
    i32.store offset=8
    block  ;; label = @1
      local.get 2
      i32.load
      local.tee 6
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 6
        local.get 1
        i32.load offset=504
        i32.lt_s
        br_if 1 (;@1;)
      end
      unreachable
    end
    local.get 1
    i32.load offset=500
    local.get 6
    i32.const 192
    i32.mul
    i32.add
    local.set 1
    block  ;; label = @1
      local.get 2
      i32.load8_u offset=30
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=40
      i32.const -1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=48
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      v128.load offset=24 align=4
      local.tee 7
      local.get 1
      f32.load offset=168
      local.get 1
      f32.load offset=164
      local.tee 3
      f32.add
      f32x4.replace_lane 0
      local.get 3
      local.get 1
      f32.load offset=100
      f32.add
      f32x4.replace_lane 3
      local.tee 8
      local.get 3
      local.get 1
      f32.load offset=172
      f32.add
      local.tee 4
      f32x4.replace_lane 1
      local.get 1
      f32.load offset=176
      local.tee 5
      f32x4.replace_lane 2
      local.get 7
      local.get 8
      local.get 7
      local.get 4
      f32x4.replace_lane 1
      local.get 5
      f32x4.replace_lane 2
      f32x4.lt
      v128.bitselect
      v128.store offset=24 align=4
      local.get 0
      local.get 3
      local.get 1
      f32.load offset=104
      f32.add
      local.tee 3
      local.get 0
      f32.load offset=40
      local.tee 4
      local.get 3
      local.get 4
      f32.gt
      select
      f32.store offset=40
      local.get 0
      local.get 1
      f32.load offset=112
      local.tee 3
      local.get 0
      f32.load offset=44
      local.tee 4
      local.get 3
      local.get 4
      f32.gt
      select
      f32.store offset=44
    end
    local.get 0
    local.get 2
    f32.load offset=20
    local.get 0
    f32.load offset=52
    f32.add
    f32.store offset=52)
  ;; Function 1904
  ;; Public source: std::__2::__split_buffer<skia::textlayout::OneLineShaper::RunBlock*, std::__2::allocator<skia::textlayout::OneLineShaper::RunBlock*>>::push_front(skia::textlayout::OneLineShaper::RunBlock*&&) | modules/skparagraph/src/OneLineShaper.cpp | match: likely
  (func $fn_1904 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        local.tee 3
        local.get 0
        i32.load
        local.tee 12
        i32.ne
        if  ;; label = @3
          local.get 3
          local.set 2
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=8
        local.tee 4
        local.get 0
        i32.load offset=12
        local.tee 2
        i32.lt_u
        if  ;; label = @3
          local.get 4
          local.get 2
          local.get 4
          i32.sub
          i32.const 2
          i32.shr_s
          i32.const 1
          i32.add
          i32.const 2
          i32.div_s
          i32.const 2
          i32.shl
          local.tee 5
          i32.add
          local.get 4
          local.get 3
          i32.sub
          local.tee 6
          i32.sub
          local.set 2
          local.get 0
          local.get 3
          local.get 4
          i32.ne
          if (result i32)  ;; label = @4
            local.get 6
            if  ;; label = @5
              local.get 2
              local.get 3
              local.get 6
              memory.copy
            end
            local.get 0
            i32.load offset=8
          else
            local.get 4
          end
          local.get 5
          i32.add
          i32.store offset=8
          br 1 (;@2;)
        end
        i32.const 1
        local.get 2
        local.get 3
        i32.sub
        i32.const 1
        i32.shr_s
        local.get 2
        local.get 3
        i32.eq
        select
        local.tee 5
        i32.const 1073741824
        i32.ge_u
        br_if 1 (;@1;)
        local.get 5
        i32.const 2
        i32.shl
        local.tee 2
        call $allocate_or_abort_207
        local.tee 7
        local.get 2
        i32.add
        local.set 13
        local.get 7
        local.get 5
        i32.const 3
        i32.add
        local.tee 8
        i32.const -4
        i32.and
        i32.add
        local.tee 2
        local.set 9
        block  ;; label = @3
          local.get 3
          local.get 4
          i32.eq
          br_if 0 (;@3;)
          local.get 2
          local.get 4
          local.get 3
          i32.sub
          local.tee 4
          i32.add
          local.set 9
          local.get 2
          local.set 6
          local.get 3
          local.set 5
          block  ;; label = @4
            local.get 4
            i32.const 4
            i32.sub
            local.tee 4
            i32.const 28
            i32.lt_u
            br_if 0 (;@4;)
            local.get 8
            i32.const 2147483644
            i32.and
            local.get 7
            i32.add
            local.get 3
            i32.sub
            i32.const 16
            i32.lt_u
            br_if 0 (;@4;)
            local.get 3
            local.get 4
            i32.const 2
            i32.shr_u
            i32.const 1
            i32.add
            local.tee 8
            i32.const 2147483644
            i32.and
            local.tee 10
            i32.const 2
            i32.shl
            local.tee 6
            i32.add
            local.set 5
            local.get 2
            local.get 6
            i32.add
            local.set 6
            loop  ;; label = @5
              local.get 2
              local.get 11
              i32.const 2
              i32.shl
              local.tee 4
              i32.add
              local.get 3
              local.get 4
              i32.add
              v128.load align=4
              v128.store align=4
              local.get 11
              i32.const 4
              i32.add
              local.tee 11
              local.get 10
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 8
            local.get 10
            i32.eq
            br_if 1 (;@3;)
          end
          loop  ;; label = @4
            local.get 6
            local.get 5
            i32.load
            i32.store
            local.get 5
            i32.const 4
            i32.add
            local.set 5
            local.get 6
            i32.const 4
            i32.add
            local.tee 6
            local.get 9
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 0
        local.get 13
        i32.store offset=12
        local.get 0
        local.get 9
        i32.store offset=8
        local.get 0
        local.get 2
        i32.store offset=4
        local.get 0
        local.get 7
        i32.store
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 12
        call $free
        local.get 0
        i32.load offset=4
        local.set 2
      end
      local.get 2
      i32.const 4
      i32.sub
      local.tee 2
      local.get 1
      i32.load
      i32.store
      local.get 0
      local.get 2
      i32.store offset=4
      return
    end
    call $fn_237
    unreachable)
  ;; Function 1905
  ;; Public source: skia::textlayout::Cluster::isSoftBreak(skia::textlayout::ParagraphImpl const*) const | modules/skparagraph/src/Run.cpp | match: exact
  (func $fn_1905 (type 3) (param i32 i32) (result i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 0
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.load offset=528
        i32.lt_s
        br_if 1 (;@1;)
      end
      unreachable
    end
    local.get 1
    i32.load offset=524
    local.get 0
    i32.const 2
    i32.shl
    i32.add
    i32.load8_u
    i32.const 4
    i32.and
    i32.const 2
    i32.shr_u)
  ;; Function 1906
  ;; Public source: skia::textlayout::Cluster::trimmedWidth(skia::textlayout::ParagraphImpl*, unsigned long) const | modules/skparagraph/src/Run.cpp | match: exact
  (func $fn_1906 (type 49) (param i32 i32 i32) (result f32)
    (local i32 i32 i32 f32 f32 f32 f32)
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 1
      i32.load offset=504
      i32.ge_s
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=500
      local.get 3
      i32.const 192
      i32.mul
      i32.add
      local.tee 3
      i32.load offset=76
      i32.const 12
      i32.add
      local.tee 5
      local.get 2
      i32.const 3
      i32.shl
      i32.add
      f32.load
      local.set 8
      block (result f32)  ;; label = @2
        local.get 3
        i32.load offset=84
        local.tee 4
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load offset=12
          local.set 1
          f32.const 0x0p+0 (;=0;)
          br 1 (;@2;)
        end
        local.get 2
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 2
        local.get 4
        i32.ge_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=12
        local.tee 1
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 1
        local.get 4
        i32.ge_s
        br_if 1 (;@1;)
        local.get 3
        i32.load offset=80
        local.tee 3
        local.get 1
        i32.const 3
        i32.shl
        i32.add
        f32.load offset=4
        local.set 7
        local.get 3
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        f32.load offset=4
      end
      local.set 6
      local.get 0
      f32.load offset=20
      local.tee 9
      local.get 8
      local.get 6
      f32.add
      local.get 7
      local.get 5
      local.get 1
      i32.const 3
      i32.shl
      i32.add
      f32.load
      f32.add
      f32.sub
      local.tee 6
      local.get 6
      local.get 9
      f32.gt
      select
      return
    end
    unreachable)
  ;; Function 1907
  ;; Public source: SkEvalQuadAt(SkPoint const*, float) | src/core/SkGeometry.cpp | match: exact
  (func $fn_1907 (type 34) (param i32 i32 f32)
    (local f32 f32 f32 f32 f32 f32 i64)
    local.get 1
    f32.load offset=4 align=1
    local.set 4
    local.get 1
    f32.load offset=20 align=1
    local.set 6
    local.get 1
    f32.load offset=12 align=1
    local.set 5
    local.get 0
    local.get 1
    f32.load align=1
    local.get 2
    local.get 1
    f32.load offset=8 align=1
    local.tee 3
    local.get 1
    i64.load align=1
    local.tee 9
    i32.wrap_i64
    f32.reinterpret_i32
    local.tee 7
    f32.sub
    local.tee 8
    local.get 8
    f32.add
    local.get 2
    local.get 1
    f32.load offset=16 align=1
    local.get 3
    local.get 3
    f32.add
    f32.sub
    local.get 7
    f32.add
    f32.mul
    f32.add
    f32.mul
    f32.add
    f32.store
    local.get 0
    local.get 4
    local.get 2
    local.get 5
    local.get 9
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    f32.reinterpret_i32
    local.tee 3
    f32.sub
    local.tee 4
    local.get 4
    f32.add
    local.get 2
    local.get 6
    local.get 5
    local.get 5
    f32.add
    f32.sub
    local.get 3
    f32.add
    f32.mul
    f32.add
    f32.mul
    f32.add
    f32.store offset=4)
  ;; Function 1908
  ;; Public source: SkBmpBaseCodec::~SkBmpBaseCodec() | src/codec/SkBmpBaseCodec.cpp | match: exact
  ;; Initial table slot: 5897
  (func $fn_1908 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=1196
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=1196
    local.get 0
    i32.const 1829620
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 1830244
    i32.store
    local.get 0
    i32.load offset=1192
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=1192
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free
    end
    local.get 0
    call $fn_774)
  ;; Function 1909
  ;; Public source: WebPDemuxDelete | third_party/externals/libwebp/src/demux/demux.c | match: exact
  (func $fn_1909 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    if  ;; label = @1
      local.get 0
      i32.load offset=52
      local.tee 1
      if  ;; label = @2
        loop  ;; label = @3
          local.get 1
          i32.load offset=56
          local.get 1
          call $free
          local.tee 1
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=60
      local.tee 1
      if  ;; label = @2
        loop  ;; label = @3
          local.get 1
          i32.load offset=8
          local.get 1
          call $free
          local.tee 1
          br_if 0 (;@3;)
        end
      end
      local.get 0
      call $free
    end)
  ;; Function 1910
  ;; Public source: read_and_discard_scanlines | third_party/externals/libjpeg-turbo/src/jdapistd.c | match: close
  (func $fn_1910 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load offset=420
    local.set 5
    local.get 3
    i32.const 0
    i32.store8 offset=11
    local.get 3
    local.get 3
    i32.const 11
    i32.add
    i32.store offset=4
    block (result i32)  ;; label = @1
      i32.const 0
      local.get 0
      i32.load offset=456
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      drop
      i32.const 0
      local.get 4
      i32.load offset=4
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      drop
      local.get 4
      i32.const 5783
      i32.store offset=4
      local.get 3
      i32.const 4
      i32.add
      local.set 6
      local.get 2
    end
    local.set 8
    block  ;; label = @1
      local.get 0
      i32.load offset=460
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.load offset=4
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const 5784
      i32.store offset=4
      local.get 2
      local.set 7
    end
    block  ;; label = @1
      local.get 5
      i32.load offset=120
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=312
      i32.const 2
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=452
      i32.const 40
      i32.add
      local.set 6
    end
    local.get 1
    if  ;; label = @1
      i32.const 0
      local.set 4
      loop  ;; label = @2
        local.get 0
        i32.load offset=212
        local.set 2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=420
            i32.load offset=12
            if  ;; label = @5
              local.get 2
              i32.const 9
              i32.sub
              i32.const -7
              i32.lt_u
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
            local.get 2
            i32.const 8
            i32.eq
            br_if 1 (;@3;)
          end
          local.get 0
          i32.load
          local.tee 5
          local.get 2
          i32.store offset=24
          local.get 5
          i32.const 15
          i32.store offset=20
          local.get 0
          local.get 0
          i32.load
          i32.load
          call_indirect (type 0)
        end
        local.get 0
        i32.load offset=20
        local.tee 2
        i32.const 205
        i32.ne
        if  ;; label = @3
          local.get 0
          i32.load
          local.tee 5
          local.get 2
          i32.store offset=24
          local.get 5
          i32.const 20
          i32.store offset=20
          local.get 0
          local.get 0
          i32.load
          i32.load
          call_indirect (type 0)
        end
        block  ;; label = @3
          local.get 0
          i32.load offset=140
          local.tee 5
          local.get 0
          i32.load offset=116
          local.tee 9
          i32.ge_u
          if  ;; label = @4
            local.get 0
            i32.load
            local.tee 2
            i32.const 123
            i32.store offset=20
            local.get 0
            i32.const -1
            local.get 2
            i32.load offset=4
            call_indirect (type 2)
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=8
          local.tee 2
          if  ;; label = @4
            local.get 2
            local.get 9
            i32.store offset=8
            local.get 2
            local.get 5
            i32.store offset=4
            local.get 0
            local.get 2
            i32.load
            call_indirect (type 0)
          end
          local.get 3
          i32.const 0
          i32.store offset=12
          local.get 0
          local.get 6
          local.get 3
          i32.const 12
          i32.add
          i32.const 1
          local.get 0
          i32.load offset=424
          i32.load offset=4
          call_indirect (type 6)
          local.get 0
          local.get 0
          i32.load offset=140
          local.get 3
          i32.load offset=12
          i32.add
          i32.store offset=140
        end
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 1
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 8
    if  ;; label = @1
      local.get 0
      i32.load offset=456
      local.get 8
      i32.store offset=4
    end
    local.get 7
    if  ;; label = @1
      local.get 0
      i32.load offset=460
      local.get 7
      i32.store offset=4
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1911
  (func $fn_1911 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 0
          i32.load
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          local.get 3
          i32.le_u
          br_if 0 (;@3;)
          local.get 3
          i32.load8_s
          local.tee 4
          i32.const 255
          i32.and
          local.set 2
          local.get 4
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            local.get 0
            local.get 3
            i32.const 1
            i32.add
            i32.store
            local.get 2
            return
          end
          local.get 4
          i32.const -64
          i32.lt_u
          br_if 0 (;@3;)
          local.get 4
          i32.const -12
          i32.gt_u
          br_if 0 (;@3;)
          local.get 2
          i32.const 254
          i32.and
          i32.const 192
          i32.eq
          br_if 0 (;@3;)
          local.get 2
          i32.const 25
          i32.shl
          local.set 6
          i32.const -64
          local.set 5
          loop  ;; label = @4
            local.get 3
            local.tee 4
            i32.const 1
            i32.add
            local.tee 3
            local.get 1
            i32.ge_u
            br_if 1 (;@3;)
            local.get 3
            i32.load8_s
            local.tee 7
            i32.const -65
            i32.gt_s
            br_if 1 (;@3;)
            local.get 7
            i32.const 63
            i32.and
            local.get 2
            i32.const 6
            i32.shl
            i32.or
            local.set 2
            local.get 5
            i32.const 5
            i32.shl
            local.set 5
            local.get 6
            i32.const 1
            i32.shl
            local.tee 6
            i32.const 0
            i32.lt_s
            br_if 0 (;@4;)
          end
          local.get 0
          local.get 4
          i32.const 2
          i32.add
          i32.store
          local.get 2
          local.get 5
          i32.const -1
          i32.xor
          i32.and
          local.tee 2
          i32.const 0
          i32.ge_s
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 0
        local.get 1
        i32.store
      end
      i32.const 65533
      local.set 2
    end
    local.get 2)
  ;; Function 1912
  ;; Public source: jpeg_make_d_derived_tbl | third_party/externals/libjpeg-turbo/src/jdhuff.c | match: close
  (func $fn_1912 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    global.get 0
    i32.const 1312
    i32.sub
    local.tee 8
    global.set 0
    local.get 2
    i32.const 4
    i32.ge_u
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 7
      local.get 2
      i32.store offset=24
      local.get 7
      i32.const 50
      i32.store offset=20
      local.get 0
      local.get 0
      i32.load
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    i32.const 180
    i32.const 196
    local.get 1
    select
    i32.add
    local.get 2
    i32.const 2
    i32.shl
    i32.add
    i32.load
    local.tee 5
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 7
      local.get 2
      i32.store offset=24
      local.get 7
      i32.const 50
      i32.store offset=20
      local.get 0
      local.get 0
      i32.load
      i32.load
      call_indirect (type 0)
    end
    local.get 3
    i32.load
    local.tee 4
    i32.eqz
    if  ;; label = @1
      local.get 3
      local.get 0
      i32.const 1
      i32.const 1172
      local.get 0
      i32.load offset=4
      i32.load
      call_indirect (type 5)
      local.tee 4
      i32.store
    end
    local.get 4
    local.get 5
    i32.store offset=144
    block  ;; label = @1
      local.get 5
      i32.load8_u offset=1
      local.tee 2
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 2
        br 1 (;@1;)
      end
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      i32.const 1040
      i32.add
      i32.const 1
      local.get 2
      memory.fill
    end
    local.get 2
    local.get 5
    i32.load8_u offset=2
    local.tee 7
    i32.add
    local.tee 3
    i32.const 257
    i32.ge_u
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 6
      i32.const 8
      i32.store offset=20
      local.get 0
      local.get 6
      i32.load
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 7
      i32.eqz
      if  ;; label = @2
        local.get 2
        local.set 3
        br 1 (;@1;)
      end
      local.get 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      i32.const 1040
      i32.add
      local.get 2
      i32.add
      i32.const 2
      local.get 7
      memory.fill
    end
    local.get 3
    local.get 5
    i32.load8_u offset=3
    local.tee 7
    i32.add
    local.tee 2
    i32.const 257
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 6
      i32.const 8
      i32.store offset=20
      local.get 0
      local.get 6
      i32.load
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 7
      i32.eqz
      if  ;; label = @2
        local.get 3
        local.set 2
        br 1 (;@1;)
      end
      local.get 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      i32.const 1040
      i32.add
      local.get 3
      i32.add
      i32.const 3
      local.get 7
      memory.fill
    end
    local.get 2
    local.get 5
    i32.load8_u offset=4
    local.tee 7
    i32.add
    local.tee 3
    i32.const 257
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 6
      i32.const 8
      i32.store offset=20
      local.get 0
      local.get 6
      i32.load
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 7
      i32.eqz
      if  ;; label = @2
        local.get 2
        local.set 3
        br 1 (;@1;)
      end
      local.get 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      i32.const 1040
      i32.add
      local.get 2
      i32.add
      i32.const 4
      local.get 7
      memory.fill
    end
    local.get 3
    local.get 5
    i32.load8_u offset=5
    local.tee 7
    i32.add
    local.tee 2
    i32.const 257
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 6
      i32.const 8
      i32.store offset=20
      local.get 0
      local.get 6
      i32.load
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 7
      i32.eqz
      if  ;; label = @2
        local.get 3
        local.set 2
        br 1 (;@1;)
      end
      local.get 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      i32.const 1040
      i32.add
      local.get 3
      i32.add
      i32.const 5
      local.get 7
      memory.fill
    end
    local.get 2
    local.get 5
    i32.load8_u offset=6
    local.tee 7
    i32.add
    local.tee 3
    i32.const 257
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 6
      i32.const 8
      i32.store offset=20
      local.get 0
      local.get 6
      i32.load
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 7
      i32.eqz
      if  ;; label = @2
        local.get 2
        local.set 3
        br 1 (;@1;)
      end
      local.get 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      i32.const 1040
      i32.add
      local.get 2
      i32.add
      i32.const 6
      local.get 7
      memory.fill
    end
    local.get 3
    local.get 5
    i32.load8_u offset=7
    local.tee 7
    i32.add
    local.tee 2
    i32.const 257
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 6
      i32.const 8
      i32.store offset=20
      local.get 0
      local.get 6
      i32.load
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 7
      i32.eqz
      if  ;; label = @2
        local.get 3
        local.set 2
        br 1 (;@1;)
      end
      local.get 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      i32.const 1040
      i32.add
      local.get 3
      i32.add
      i32.const 7
      local.get 7
      memory.fill
    end
    local.get 2
    local.get 5
    i32.load8_u offset=8
    local.tee 7
    i32.add
    local.tee 3
    i32.const 257
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 6
      i32.const 8
      i32.store offset=20
      local.get 0
      local.get 6
      i32.load
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 7
      i32.eqz
      if  ;; label = @2
        local.get 2
        local.set 3
        br 1 (;@1;)
      end
      local.get 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      i32.const 1040
      i32.add
      local.get 2
      i32.add
      i32.const 8
      local.get 7
      memory.fill
    end
    local.get 3
    local.get 5
    i32.load8_u offset=9
    local.tee 7
    i32.add
    local.tee 2
    i32.const 257
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 6
      i32.const 8
      i32.store offset=20
      local.get 0
      local.get 6
      i32.load
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 7
      i32.eqz
      if  ;; label = @2
        local.get 3
        local.set 2
        br 1 (;@1;)
      end
      local.get 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      i32.const 1040
      i32.add
      local.get 3
      i32.add
      i32.const 9
      local.get 7
      memory.fill
    end
    local.get 2
    local.get 5
    i32.load8_u offset=10
    local.tee 7
    i32.add
    local.tee 3
    i32.const 257
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 6
      i32.const 8
      i32.store offset=20
      local.get 0
      local.get 6
      i32.load
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 7
      i32.eqz
      if  ;; label = @2
        local.get 2
        local.set 3
        br 1 (;@1;)
      end
      local.get 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      i32.const 1040
      i32.add
      local.get 2
      i32.add
      i32.const 10
      local.get 7
      memory.fill
    end
    local.get 3
    local.get 5
    i32.load8_u offset=11
    local.tee 7
    i32.add
    local.tee 2
    i32.const 257
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 6
      i32.const 8
      i32.store offset=20
      local.get 0
      local.get 6
      i32.load
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 7
      i32.eqz
      if  ;; label = @2
        local.get 3
        local.set 2
        br 1 (;@1;)
      end
      local.get 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      i32.const 1040
      i32.add
      local.get 3
      i32.add
      i32.const 11
      local.get 7
      memory.fill
    end
    local.get 2
    local.get 5
    i32.load8_u offset=12
    local.tee 7
    i32.add
    local.tee 3
    i32.const 257
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 6
      i32.const 8
      i32.store offset=20
      local.get 0
      local.get 6
      i32.load
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 7
      i32.eqz
      if  ;; label = @2
        local.get 2
        local.set 3
        br 1 (;@1;)
      end
      local.get 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      i32.const 1040
      i32.add
      local.get 2
      i32.add
      i32.const 12
      local.get 7
      memory.fill
    end
    local.get 3
    local.get 5
    i32.load8_u offset=13
    local.tee 7
    i32.add
    local.tee 2
    i32.const 257
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 6
      i32.const 8
      i32.store offset=20
      local.get 0
      local.get 6
      i32.load
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 7
      i32.eqz
      if  ;; label = @2
        local.get 3
        local.set 2
        br 1 (;@1;)
      end
      local.get 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      i32.const 1040
      i32.add
      local.get 3
      i32.add
      i32.const 13
      local.get 7
      memory.fill
    end
    local.get 2
    local.get 5
    i32.load8_u offset=14
    local.tee 7
    i32.add
    local.tee 3
    i32.const 257
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 6
      i32.const 8
      i32.store offset=20
      local.get 0
      local.get 6
      i32.load
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 7
      i32.eqz
      if  ;; label = @2
        local.get 2
        local.set 3
        br 1 (;@1;)
      end
      local.get 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      i32.const 1040
      i32.add
      local.get 2
      i32.add
      i32.const 14
      local.get 7
      memory.fill
    end
    local.get 3
    local.get 5
    i32.load8_u offset=15
    local.tee 7
    i32.add
    local.tee 2
    i32.const 257
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 6
      i32.const 8
      i32.store offset=20
      local.get 0
      local.get 6
      i32.load
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 7
      i32.eqz
      if  ;; label = @2
        local.get 3
        local.set 2
        br 1 (;@1;)
      end
      local.get 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      i32.const 1040
      i32.add
      local.get 3
      i32.add
      i32.const 15
      local.get 7
      memory.fill
    end
    local.get 2
    local.get 5
    i32.load8_u offset=16
    local.tee 3
    i32.add
    local.tee 7
    i32.const 257
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 6
      i32.const 8
      i32.store offset=20
      local.get 0
      local.get 6
      i32.load
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 3
      i32.eqz
      if  ;; label = @2
        local.get 2
        local.set 7
        br 1 (;@1;)
      end
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      i32.const 1040
      i32.add
      local.get 2
      i32.add
      i32.const 16
      local.get 3
      memory.fill
    end
    i32.const 0
    local.set 3
    local.get 8
    i32.const 1040
    i32.add
    local.get 7
    i32.add
    i32.const 0
    i32.store8
    local.get 8
    i32.load8_u offset=1040
    local.tee 9
    if  ;; label = @1
      local.get 9
      i32.extend8_s
      local.set 6
      i32.const 0
      local.set 2
      loop  ;; label = @2
        local.get 9
        i32.extend8_s
        local.get 6
        i32.eq
        if  ;; label = @3
          loop  ;; label = @4
            local.get 8
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            local.get 2
            i32.store
            local.get 2
            i32.const 1
            i32.add
            local.set 2
            local.get 6
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 8
            i32.const 1040
            i32.add
            i32.add
            i32.load8_s
            local.tee 9
            i32.eq
            br_if 0 (;@4;)
          end
        end
        i32.const 1
        local.get 6
        i32.shl
        local.get 2
        i32.le_s
        if  ;; label = @3
          local.get 0
          i32.load
          local.tee 10
          i32.const 8
          i32.store offset=20
          local.get 0
          local.get 10
          i32.load
          call_indirect (type 0)
        end
        local.get 6
        i32.const 1
        i32.add
        local.set 6
        local.get 2
        i32.const 1
        i32.shl
        local.set 2
        local.get 9
        i32.const 255
        i32.and
        br_if 0 (;@2;)
      end
    end
    i32.const -1
    local.set 3
    local.get 4
    block (result i32)  ;; label = @1
      local.get 5
      i32.load8_u offset=1
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 2
        i32.const -1
        br 1 (;@1;)
      end
      local.get 4
      i32.const 0
      local.get 8
      i32.load
      i32.sub
      i32.store offset=76
      local.get 5
      i32.load8_u offset=1
      local.tee 2
      i32.const 2
      i32.shl
      local.get 8
      i32.add
      i32.const 4
      i32.sub
      i32.load
    end
    i32.store offset=4
    local.get 4
    local.get 5
    i32.load8_u offset=2
    if (result i32)  ;; label = @1
      local.get 4
      local.get 2
      local.get 8
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      i32.load
      i32.sub
      i32.store offset=80
      local.get 2
      local.get 5
      i32.load8_u offset=2
      i32.add
      local.tee 2
      i32.const 2
      i32.shl
      local.get 8
      i32.add
      i32.const 4
      i32.sub
      i32.load
    else
      i32.const -1
    end
    i32.store offset=8
    local.get 4
    local.get 5
    i32.load8_u offset=3
    if (result i32)  ;; label = @1
      local.get 4
      local.get 2
      local.get 8
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      i32.load
      i32.sub
      i32.store offset=84
      local.get 2
      local.get 5
      i32.load8_u offset=3
      i32.add
      local.tee 2
      i32.const 2
      i32.shl
      local.get 8
      i32.add
      i32.const 4
      i32.sub
      i32.load
    else
      i32.const -1
    end
    i32.store offset=12
    local.get 4
    local.get 5
    i32.load8_u offset=4
    if (result i32)  ;; label = @1
      local.get 4
      local.get 2
      local.get 8
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      i32.load
      i32.sub
      i32.store offset=88
      local.get 2
      local.get 5
      i32.load8_u offset=4
      i32.add
      local.tee 2
      i32.const 2
      i32.shl
      local.get 8
      i32.add
      i32.const 4
      i32.sub
      i32.load
    else
      i32.const -1
    end
    i32.store offset=16
    local.get 4
    local.get 5
    i32.load8_u offset=5
    if (result i32)  ;; label = @1
      local.get 4
      local.get 2
      local.get 8
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      i32.load
      i32.sub
      i32.store offset=92
      local.get 2
      local.get 5
      i32.load8_u offset=5
      i32.add
      local.tee 2
      i32.const 2
      i32.shl
      local.get 8
      i32.add
      i32.const 4
      i32.sub
      i32.load
    else
      i32.const -1
    end
    i32.store offset=20
    local.get 4
    local.get 5
    i32.load8_u offset=6
    if (result i32)  ;; label = @1
      local.get 4
      local.get 2
      local.get 8
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      i32.load
      i32.sub
      i32.store offset=96
      local.get 2
      local.get 5
      i32.load8_u offset=6
      i32.add
      local.tee 2
      i32.const 2
      i32.shl
      local.get 8
      i32.add
      i32.const 4
      i32.sub
      i32.load
    else
      i32.const -1
    end
    i32.store offset=24
    local.get 4
    local.get 5
    i32.load8_u offset=7
    if (result i32)  ;; label = @1
      local.get 4
      local.get 2
      local.get 8
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      i32.load
      i32.sub
      i32.store offset=100
      local.get 2
      local.get 5
      i32.load8_u offset=7
      i32.add
      local.tee 2
      i32.const 2
      i32.shl
      local.get 8
      i32.add
      i32.const 4
      i32.sub
      i32.load
    else
      i32.const -1
    end
    i32.store offset=28
    local.get 4
    local.get 5
    i32.load8_u offset=8
    if (result i32)  ;; label = @1
      local.get 4
      local.get 2
      local.get 8
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      i32.load
      i32.sub
      i32.store offset=104
      local.get 2
      local.get 5
      i32.load8_u offset=8
      i32.add
      local.tee 2
      i32.const 2
      i32.shl
      local.get 8
      i32.add
      i32.const 4
      i32.sub
      i32.load
    else
      i32.const -1
    end
    i32.store offset=32
    local.get 4
    local.get 5
    i32.load8_u offset=9
    if (result i32)  ;; label = @1
      local.get 4
      local.get 2
      local.get 8
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      i32.load
      i32.sub
      i32.store offset=108
      local.get 2
      local.get 5
      i32.load8_u offset=9
      i32.add
      local.tee 2
      i32.const 2
      i32.shl
      local.get 8
      i32.add
      i32.const 4
      i32.sub
      i32.load
    else
      i32.const -1
    end
    i32.store offset=36
    local.get 4
    local.get 5
    i32.load8_u offset=10
    if (result i32)  ;; label = @1
      local.get 4
      local.get 2
      local.get 8
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      i32.load
      i32.sub
      i32.store offset=112
      local.get 2
      local.get 5
      i32.load8_u offset=10
      i32.add
      local.tee 2
      i32.const 2
      i32.shl
      local.get 8
      i32.add
      i32.const 4
      i32.sub
      i32.load
    else
      i32.const -1
    end
    i32.store offset=40
    local.get 4
    local.get 5
    i32.load8_u offset=11
    if (result i32)  ;; label = @1
      local.get 4
      local.get 2
      local.get 8
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      i32.load
      i32.sub
      i32.store offset=116
      local.get 2
      local.get 5
      i32.load8_u offset=11
      i32.add
      local.tee 2
      i32.const 2
      i32.shl
      local.get 8
      i32.add
      i32.const 4
      i32.sub
      i32.load
    else
      i32.const -1
    end
    i32.store offset=44
    local.get 4
    local.get 5
    i32.load8_u offset=12
    if (result i32)  ;; label = @1
      local.get 4
      local.get 2
      local.get 8
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      i32.load
      i32.sub
      i32.store offset=120
      local.get 2
      local.get 5
      i32.load8_u offset=12
      i32.add
      local.tee 2
      i32.const 2
      i32.shl
      local.get 8
      i32.add
      i32.const 4
      i32.sub
      i32.load
    else
      i32.const -1
    end
    i32.store offset=48
    local.get 4
    local.get 5
    i32.load8_u offset=13
    if (result i32)  ;; label = @1
      local.get 4
      local.get 2
      local.get 8
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      i32.load
      i32.sub
      i32.store offset=124
      local.get 2
      local.get 5
      i32.load8_u offset=13
      i32.add
      local.tee 2
      i32.const 2
      i32.shl
      local.get 8
      i32.add
      i32.const 4
      i32.sub
      i32.load
    else
      i32.const -1
    end
    i32.store offset=52
    local.get 4
    local.get 5
    i32.load8_u offset=14
    if (result i32)  ;; label = @1
      local.get 4
      local.get 2
      local.get 8
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      i32.load
      i32.sub
      i32.store offset=128
      local.get 2
      local.get 5
      i32.load8_u offset=14
      i32.add
      local.tee 2
      i32.const 2
      i32.shl
      local.get 8
      i32.add
      i32.const 4
      i32.sub
      i32.load
    else
      i32.const -1
    end
    i32.store offset=56
    local.get 4
    local.get 5
    i32.load8_u offset=15
    if (result i32)  ;; label = @1
      local.get 4
      local.get 2
      local.get 8
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      i32.load
      i32.sub
      i32.store offset=132
      local.get 2
      local.get 5
      i32.load8_u offset=15
      i32.add
      local.tee 2
      i32.const 2
      i32.shl
      local.get 8
      i32.add
      i32.const 4
      i32.sub
      i32.load
    else
      i32.const -1
    end
    i32.store offset=60
    local.get 5
    i32.load8_u offset=16
    if  ;; label = @1
      local.get 4
      local.get 2
      local.get 8
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      i32.load
      i32.sub
      i32.store offset=136
      local.get 2
      local.get 5
      i32.load8_u offset=16
      i32.add
      i32.const 2
      i32.shl
      local.get 8
      i32.add
      i32.const 4
      i32.sub
      i32.load
      local.set 3
    end
    i32.const 0
    local.set 9
    local.get 4
    i32.const 0
    i32.store offset=140
    local.get 4
    local.get 3
    i32.store offset=64
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=1156 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=1140 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=1124 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=1108 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=1092 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=1076 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=1060 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=1044 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=1028 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=1012 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=996 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=980 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=964 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=948 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=932 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=916 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=900 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=884 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=868 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=852 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=836 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=820 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=804 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=788 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=772 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=756 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=740 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=724 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=708 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=692 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=676 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=660 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=644 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=628 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=612 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=596 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=580 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=564 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=548 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=532 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=516 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=500 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=484 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=468 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=452 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=436 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=420 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=404 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=388 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=372 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=356 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=340 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=324 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=308 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=292 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=276 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=260 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=244 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=228 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=212 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=196 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=180 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=164 align=4
    local.get 4
    v128.const i32x4 0x00000900 0x00000900 0x00000900 0x00000900
    v128.store offset=148 align=4
    local.get 4
    i32.const 1048575
    i32.store offset=68
    local.get 5
    i32.const 17
    i32.add
    local.set 11
    local.get 4
    i32.const 148
    i32.add
    local.set 10
    local.get 5
    i32.load8_u offset=1
    if  ;; label = @1
      local.get 5
      i32.const 18
      i32.add
      local.set 14
      local.get 4
      i32.const 660
      i32.add
      local.set 15
      i32.const 1
      local.set 12
      loop  ;; label = @2
        local.get 9
        local.get 11
        i32.add
        local.set 2
        local.get 8
        local.get 9
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 6
        i32.const 7
        i32.shl
        local.set 3
        block  ;; label = @3
          block  ;; label = @4
            local.get 10
            local.get 6
            i32.const 9
            i32.shl
            local.tee 6
            i32.add
            local.get 9
            local.get 14
            i32.add
            i32.ge_u
            br_if 0 (;@4;)
            local.get 2
            local.get 6
            local.get 15
            i32.add
            i32.ge_u
            br_if 0 (;@4;)
            i32.const 128
            local.set 13
            loop  ;; label = @5
              local.get 10
              local.get 3
              i32.const 2
              i32.shl
              i32.add
              local.tee 6
              local.get 2
              i32.load8_u
              i32.const 256
              i32.or
              i32.store
              local.get 6
              local.get 2
              i32.load8_u
              i32.const 256
              i32.or
              i32.store offset=4
              local.get 6
              local.get 2
              i32.load8_u
              i32.const 256
              i32.or
              i32.store offset=8
              local.get 6
              local.get 2
              i32.load8_u
              i32.const 256
              i32.or
              i32.store offset=12
              local.get 3
              i32.const 4
              i32.add
              local.set 3
              local.get 13
              i32.const 4
              i32.ne
              local.get 13
              i32.const 4
              i32.sub
              local.set 13
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          local.get 2
          v128.load8_splat
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00000100 0x00000100 0x00000100 0x00000100
          v128.or
          local.set 18
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 10
            local.get 2
            local.get 3
            i32.add
            i32.const 2
            i32.shl
            i32.add
            local.tee 6
            local.get 18
            v128.store align=4
            local.get 6
            local.get 18
            v128.store offset=16 align=4
            local.get 2
            i32.const 8
            i32.add
            local.tee 2
            i32.const 128
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 9
        i32.const 1
        i32.add
        local.set 9
        local.get 12
        local.get 5
        i32.load8_u offset=1
        i32.lt_u
        local.get 12
        i32.const 1
        i32.add
        local.set 12
        br_if 0 (;@2;)
      end
    end
    local.get 5
    i32.load8_u offset=2
    if  ;; label = @1
      local.get 4
      i32.const 404
      i32.add
      local.set 14
      local.get 4
      i32.const 148
      i32.add
      local.set 15
      local.get 5
      local.get 9
      i32.add
      local.tee 2
      i32.const 17
      i32.add
      local.set 16
      local.get 2
      i32.const 18
      i32.add
      local.set 17
      i32.const 0
      local.set 4
      i32.const 1
      local.set 12
      loop  ;; label = @2
        local.get 9
        local.get 11
        i32.add
        local.set 2
        local.get 8
        local.get 9
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 3
        i32.const 6
        i32.shl
        local.set 6
        block  ;; label = @3
          block  ;; label = @4
            local.get 15
            local.get 3
            i32.const 8
            i32.shl
            local.tee 3
            i32.add
            local.get 4
            local.get 17
            i32.add
            i32.ge_u
            br_if 0 (;@4;)
            local.get 4
            local.get 16
            i32.add
            local.get 3
            local.get 14
            i32.add
            i32.ge_u
            br_if 0 (;@4;)
            i32.const 64
            local.set 13
            loop  ;; label = @5
              local.get 10
              local.get 6
              i32.const 2
              i32.shl
              i32.add
              local.tee 3
              local.get 2
              i32.load8_u
              i32.const 512
              i32.or
              i32.store
              local.get 3
              local.get 2
              i32.load8_u
              i32.const 512
              i32.or
              i32.store offset=4
              local.get 3
              local.get 2
              i32.load8_u
              i32.const 512
              i32.or
              i32.store offset=8
              local.get 3
              local.get 2
              i32.load8_u
              i32.const 512
              i32.or
              i32.store offset=12
              local.get 6
              i32.const 4
              i32.add
              local.set 6
              local.get 13
              i32.const 4
              i32.ne
              local.get 13
              i32.const 4
              i32.sub
              local.set 13
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          local.get 10
          local.get 6
          i32.const 2
          i32.shl
          i32.add
          local.tee 3
          local.get 2
          v128.load8_splat
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00000200 0x00000200 0x00000200 0x00000200
          v128.or
          v128.store align=4
          local.get 3
          local.get 2
          v128.load8_splat
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00000200 0x00000200 0x00000200 0x00000200
          v128.or
          v128.store offset=16 align=4
          local.get 3
          local.get 2
          v128.load8_splat
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00000200 0x00000200 0x00000200 0x00000200
          v128.or
          v128.store offset=32 align=4
          local.get 3
          local.get 2
          v128.load8_splat
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00000200 0x00000200 0x00000200 0x00000200
          v128.or
          v128.store offset=48 align=4
          local.get 3
          i32.const -64
          i32.sub
          local.get 2
          v128.load8_splat
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00000200 0x00000200 0x00000200 0x00000200
          v128.or
          v128.store align=4
          local.get 3
          local.get 2
          v128.load8_splat
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00000200 0x00000200 0x00000200 0x00000200
          v128.or
          v128.store offset=80 align=4
          local.get 3
          local.get 2
          v128.load8_splat
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00000200 0x00000200 0x00000200 0x00000200
          v128.or
          v128.store offset=96 align=4
          local.get 3
          local.get 2
          v128.load8_splat
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00000200 0x00000200 0x00000200 0x00000200
          v128.or
          v128.store offset=112 align=4
          local.get 3
          local.get 2
          v128.load8_splat
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00000200 0x00000200 0x00000200 0x00000200
          v128.or
          v128.store offset=128 align=4
          local.get 3
          local.get 2
          v128.load8_splat
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00000200 0x00000200 0x00000200 0x00000200
          v128.or
          v128.store offset=144 align=4
          local.get 3
          local.get 2
          v128.load8_splat
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00000200 0x00000200 0x00000200 0x00000200
          v128.or
          v128.store offset=160 align=4
          local.get 3
          local.get 2
          v128.load8_splat
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00000200 0x00000200 0x00000200 0x00000200
          v128.or
          v128.store offset=176 align=4
          local.get 3
          local.get 2
          v128.load8_splat
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00000200 0x00000200 0x00000200 0x00000200
          v128.or
          v128.store offset=192 align=4
          local.get 3
          local.get 2
          v128.load8_splat
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00000200 0x00000200 0x00000200 0x00000200
          v128.or
          v128.store offset=208 align=4
          local.get 3
          local.get 2
          v128.load8_splat
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00000200 0x00000200 0x00000200 0x00000200
          v128.or
          v128.store offset=224 align=4
          local.get 3
          local.get 2
          v128.load8_splat
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00000200 0x00000200 0x00000200 0x00000200
          v128.or
          v128.store offset=240 align=4
        end
        local.get 4
        i32.const 1
        i32.add
        local.set 4
        local.get 9
        i32.const 1
        i32.add
        local.set 9
        local.get 12
        local.get 5
        i32.load8_u offset=2
        i32.lt_u
        local.get 12
        i32.const 1
        i32.add
        local.set 12
        br_if 0 (;@2;)
      end
    end
    local.get 5
    i32.load8_u offset=3
    if  ;; label = @1
      i32.const 1
      local.set 6
      loop  ;; label = @2
        local.get 10
        local.get 8
        local.get 9
        i32.const 2
        i32.shl
        i32.add
        i32.load
        i32.const 7
        i32.shl
        i32.add
        local.tee 2
        local.get 9
        local.get 11
        i32.add
        local.tee 3
        i32.load8_u
        i32.const 768
        i32.or
        i32.store
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 768
        i32.or
        i32.store offset=4
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 768
        i32.or
        i32.store offset=8
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 768
        i32.or
        i32.store offset=12
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 768
        i32.or
        i32.store offset=16
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 768
        i32.or
        i32.store offset=20
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 768
        i32.or
        i32.store offset=24
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 768
        i32.or
        i32.store offset=28
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 768
        i32.or
        i32.store offset=32
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 768
        i32.or
        i32.store offset=36
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 768
        i32.or
        i32.store offset=40
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 768
        i32.or
        i32.store offset=44
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 768
        i32.or
        i32.store offset=48
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 768
        i32.or
        i32.store offset=52
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 768
        i32.or
        i32.store offset=56
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 768
        i32.or
        i32.store offset=60
        local.get 2
        i32.const -64
        i32.sub
        local.get 3
        i32.load8_u
        i32.const 768
        i32.or
        i32.store
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 768
        i32.or
        i32.store offset=68
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 768
        i32.or
        i32.store offset=72
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 768
        i32.or
        i32.store offset=76
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 768
        i32.or
        i32.store offset=80
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 768
        i32.or
        i32.store offset=84
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 768
        i32.or
        i32.store offset=88
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 768
        i32.or
        i32.store offset=92
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 768
        i32.or
        i32.store offset=96
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 768
        i32.or
        i32.store offset=100
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 768
        i32.or
        i32.store offset=104
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 768
        i32.or
        i32.store offset=108
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 768
        i32.or
        i32.store offset=112
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 768
        i32.or
        i32.store offset=116
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 768
        i32.or
        i32.store offset=120
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 768
        i32.or
        i32.store offset=124
        local.get 9
        i32.const 1
        i32.add
        local.set 9
        local.get 6
        local.get 5
        i32.load8_u offset=3
        i32.lt_u
        local.get 6
        i32.const 1
        i32.add
        local.set 6
        br_if 0 (;@2;)
      end
    end
    local.get 5
    i32.load8_u offset=4
    if  ;; label = @1
      i32.const 1
      local.set 6
      loop  ;; label = @2
        local.get 10
        local.get 8
        local.get 9
        i32.const 2
        i32.shl
        i32.add
        i32.load
        i32.const 6
        i32.shl
        i32.add
        local.tee 2
        local.get 9
        local.get 11
        i32.add
        local.tee 3
        i32.load8_u
        i32.const 1024
        i32.or
        i32.store
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 1024
        i32.or
        i32.store offset=4
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 1024
        i32.or
        i32.store offset=8
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 1024
        i32.or
        i32.store offset=12
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 1024
        i32.or
        i32.store offset=16
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 1024
        i32.or
        i32.store offset=20
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 1024
        i32.or
        i32.store offset=24
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 1024
        i32.or
        i32.store offset=28
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 1024
        i32.or
        i32.store offset=32
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 1024
        i32.or
        i32.store offset=36
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 1024
        i32.or
        i32.store offset=40
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 1024
        i32.or
        i32.store offset=44
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 1024
        i32.or
        i32.store offset=48
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 1024
        i32.or
        i32.store offset=52
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 1024
        i32.or
        i32.store offset=56
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 1024
        i32.or
        i32.store offset=60
        local.get 9
        i32.const 1
        i32.add
        local.set 9
        local.get 6
        local.get 5
        i32.load8_u offset=4
        i32.lt_u
        local.get 6
        i32.const 1
        i32.add
        local.set 6
        br_if 0 (;@2;)
      end
    end
    local.get 5
    i32.load8_u offset=5
    if  ;; label = @1
      i32.const 1
      local.set 6
      loop  ;; label = @2
        local.get 10
        local.get 8
        local.get 9
        i32.const 2
        i32.shl
        i32.add
        i32.load
        i32.const 5
        i32.shl
        i32.add
        local.tee 2
        local.get 9
        local.get 11
        i32.add
        local.tee 3
        i32.load8_u
        i32.const 1280
        i32.or
        i32.store
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 1280
        i32.or
        i32.store offset=4
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 1280
        i32.or
        i32.store offset=8
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 1280
        i32.or
        i32.store offset=12
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 1280
        i32.or
        i32.store offset=16
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 1280
        i32.or
        i32.store offset=20
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 1280
        i32.or
        i32.store offset=24
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 1280
        i32.or
        i32.store offset=28
        local.get 9
        i32.const 1
        i32.add
        local.set 9
        local.get 6
        local.get 5
        i32.load8_u offset=5
        i32.lt_u
        local.get 6
        i32.const 1
        i32.add
        local.set 6
        br_if 0 (;@2;)
      end
    end
    local.get 5
    i32.load8_u offset=6
    if  ;; label = @1
      i32.const 1
      local.set 6
      loop  ;; label = @2
        local.get 10
        local.get 8
        local.get 9
        i32.const 2
        i32.shl
        i32.add
        i32.load
        i32.const 4
        i32.shl
        i32.add
        local.tee 2
        local.get 9
        local.get 11
        i32.add
        local.tee 3
        i32.load8_u
        i32.const 1536
        i32.or
        i32.store
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 1536
        i32.or
        i32.store offset=4
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 1536
        i32.or
        i32.store offset=8
        local.get 2
        local.get 3
        i32.load8_u
        i32.const 1536
        i32.or
        i32.store offset=12
        local.get 9
        i32.const 1
        i32.add
        local.set 9
        local.get 6
        local.get 5
        i32.load8_u offset=6
        i32.lt_u
        local.get 6
        i32.const 1
        i32.add
        local.set 6
        br_if 0 (;@2;)
      end
    end
    local.get 5
    i32.load8_u offset=7
    if  ;; label = @1
      i32.const 1
      local.set 2
      loop  ;; label = @2
        local.get 10
        local.get 8
        local.get 9
        i32.const 2
        i32.shl
        i32.add
        i32.load
        i32.const 3
        i32.shl
        i32.add
        local.tee 3
        local.get 9
        local.get 11
        i32.add
        local.tee 4
        i32.load8_u
        i32.const 1792
        i32.or
        i32.store
        local.get 3
        local.get 4
        i32.load8_u
        i32.const 1792
        i32.or
        i32.store offset=4
        local.get 9
        i32.const 1
        i32.add
        local.set 9
        local.get 2
        local.get 5
        i32.load8_u offset=7
        i32.lt_u
        local.get 2
        i32.const 1
        i32.add
        local.set 2
        br_if 0 (;@2;)
      end
    end
    local.get 5
    i32.load8_u offset=8
    if  ;; label = @1
      i32.const 1
      local.set 2
      loop  ;; label = @2
        local.get 10
        local.get 8
        local.get 9
        i32.const 2
        i32.shl
        i32.add
        i32.load
        i32.const 2
        i32.shl
        i32.add
        local.get 9
        local.get 11
        i32.add
        i32.load8_u
        i32.const 2048
        i32.or
        i32.store
        local.get 9
        i32.const 1
        i32.add
        local.set 9
        local.get 2
        local.get 5
        i32.load8_u offset=8
        i32.lt_u
        local.get 2
        i32.const 1
        i32.add
        local.set 2
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 7
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 0
      local.set 2
      loop  ;; label = @2
        local.get 2
        local.get 11
        i32.add
        i32.load8_u
        i32.const 16
        i32.const 15
        local.get 0
        i32.load offset=420
        i32.load offset=12
        select
        i32.gt_u
        if  ;; label = @3
          local.get 0
          i32.load
          local.tee 1
          i32.const 8
          i32.store offset=20
          local.get 0
          local.get 1
          i32.load
          call_indirect (type 0)
        end
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 7
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 8
    i32.const 1312
    i32.add
    global.set 0)
  ;; Function 1913
  ;; Public source: SkPointPriv::DistanceToLineBetweenSqd(SkPoint const&, SkPoint const&, SkPoint const&, SkPointPriv::Side*) | src/core/SkPoint.cpp | match: exact
  (func $fn_1913 (type 49) (param i32 i32 i32) (result f32)
    (local f32 f32 f32 f32 f32)
    local.get 2
    f32.load
    local.get 1
    f32.load
    local.tee 4
    f32.sub
    local.tee 3
    local.get 0
    f32.load offset=4
    local.get 1
    f32.load offset=4
    local.tee 5
    f32.sub
    local.tee 6
    f32.mul
    local.get 2
    f32.load offset=4
    local.get 5
    f32.sub
    local.tee 5
    local.get 0
    f32.load
    local.get 4
    f32.sub
    local.tee 4
    f32.mul
    f32.sub
    local.tee 7
    local.get 7
    local.get 3
    local.get 3
    f32.mul
    local.get 5
    local.get 5
    f32.mul
    f32.add
    f32.div
    f32.mul
    local.tee 3
    local.get 4
    local.get 4
    f32.mul
    local.get 6
    local.get 6
    f32.mul
    f32.add
    local.get 3
    local.get 3
    f32.sub
    local.tee 3
    local.get 3
    f32.eq
    select)
  ;; Function 1914
  ;; Initial table slot: 5419
  (func $fn_1914 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1828220
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=1348
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=1344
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
    local.get 0
    i32.load offset=1244
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=1244
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.load8_u offset=1240
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 0
      i32.const 1220
      i32.add
      call $fn_211
      drop
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=1208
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
    i32.load offset=1196
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=1196
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load offset=1192
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=1192
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=1184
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
    call $fn_774)
  ;; Function 1915
  ;; Public source: SkSwizzler::Make(SkEncodedInfo const&, unsigned int const*, SkImageInfo const&, SkCodec::Options const&, SkIRect const*) | src/codec/SkSwizzler.cpp | match: likely
  (func $fn_1915 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.eqz
      local.get 0
      i32.load offset=8
      local.tee 10
      i32.const 4
      i32.eq
      i32.and
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=8
      i32.const 2
      i32.eq
      local.get 0
      i32.load offset=12
      i32.const 0
      i32.ne
      i32.and
      local.set 9
      local.get 3
      i32.load
      local.set 6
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
                                      local.get 10
                                      br_table 0 (;@17;) 1 (;@16;) 1 (;@16;) 3 (;@14;) 2 (;@15;) 3 (;@14;) 4 (;@13;) 5 (;@12;) 6 (;@11;) 7 (;@10;) 16 (;@1;) 16 (;@1;) 8 (;@9;) 16 (;@1;)
                                    end
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        local.get 0
                                        i32.load8_u offset=16
                                        i32.const 1
                                        i32.sub
                                        br_table 0 (;@18;) 17 (;@1;) 17 (;@1;) 17 (;@1;) 17 (;@1;) 17 (;@1;) 17 (;@1;) 1 (;@17;) 17 (;@1;)
                                      end
                                      local.get 2
                                      i32.load offset=4
                                      i32.const 2
                                      i32.sub
                                      i32.const 31
                                      i32.rotl
                                      local.tee 5
                                      i32.const 7
                                      i32.gt_u
                                      br_if 16 (;@1;)
                                      i32.const 1
                                      local.set 0
                                      i32.const 199
                                      local.get 5
                                      i32.shr_u
                                      i32.const 1
                                      i32.and
                                      i32.eqz
                                      br_if 16 (;@1;)
                                      local.get 5
                                      i32.const 2
                                      i32.shl
                                      i32.const 1828124
                                      i32.add
                                      i32.load
                                      local.set 5
                                      br 15 (;@2;)
                                    end
                                    local.get 2
                                    i32.load offset=4
                                    i32.const 2
                                    i32.sub
                                    i32.const 31
                                    i32.rotl
                                    local.tee 0
                                    i32.const 6
                                    i32.gt_u
                                    br_if 15 (;@1;)
                                    i32.const 71
                                    local.get 0
                                    i32.shr_u
                                    i32.const 1
                                    i32.and
                                    i32.eqz
                                    br_if 15 (;@1;)
                                    local.get 0
                                    i32.const 2
                                    i32.shl
                                    local.tee 0
                                    i32.const 1828184
                                    i32.add
                                    i32.load
                                    local.set 5
                                    local.get 0
                                    i32.const 1828156
                                    i32.add
                                    i32.load
                                    local.set 7
                                    i32.const 8
                                    local.set 0
                                    br 14 (;@2;)
                                  end
                                  i32.const 5353
                                  local.set 5
                                  block  ;; label = @16
                                    local.get 2
                                    i32.load offset=4
                                    i32.const 1
                                    i32.sub
                                    br_table 9 (;@7;) 15 (;@1;) 15 (;@1;) 0 (;@16;) 15 (;@1;) 0 (;@16;) 15 (;@1;)
                                  end
                                  local.get 9
                                  i32.eqz
                                  br_if 7 (;@8;)
                                  i32.const 5354
                                  i32.const 5355
                                  local.get 6
                                  select
                                  local.set 7
                                  i32.const 5356
                                  i32.const 5357
                                  local.get 6
                                  select
                                  local.set 5
                                  br 8 (;@7;)
                                end
                                block  ;; label = @15
                                  block  ;; label = @16
                                    local.get 0
                                    i32.load8_u offset=16
                                    local.tee 0
                                    i32.const 1
                                    i32.sub
                                    br_table 0 (;@16;) 0 (;@16;) 15 (;@1;) 0 (;@16;) 15 (;@1;) 15 (;@1;) 15 (;@1;) 1 (;@15;) 15 (;@1;)
                                  end
                                  i32.const 5358
                                  local.set 5
                                  block  ;; label = @16
                                    local.get 2
                                    i32.load offset=4
                                    i32.const 2
                                    i32.sub
                                    br_table 0 (;@16;) 15 (;@1;) 14 (;@2;) 15 (;@1;) 14 (;@2;) 15 (;@1;) 15 (;@1;) 15 (;@1;) 15 (;@1;) 14 (;@2;) 15 (;@1;)
                                  end
                                  i32.const 5359
                                  local.set 5
                                  br 13 (;@2;)
                                end
                                i32.const 5360
                                local.set 5
                                i32.const 8
                                local.set 0
                                block  ;; label = @15
                                  block  ;; label = @16
                                    local.get 2
                                    i32.load offset=4
                                    i32.const 2
                                    i32.sub
                                    br_table 1 (;@15;) 15 (;@1;) 0 (;@16;) 15 (;@1;) 0 (;@16;) 15 (;@1;) 15 (;@1;) 15 (;@1;) 15 (;@1;) 14 (;@2;) 15 (;@1;)
                                  end
                                  i32.const 5360
                                  i32.const 5361
                                  local.get 6
                                  select
                                  local.set 5
                                  br 13 (;@2;)
                                end
                                i32.const 5362
                                local.set 5
                                br 12 (;@2;)
                              end
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    local.get 2
                                    i32.load offset=4
                                    i32.const 2
                                    i32.sub
                                    br_table 2 (;@14;) 15 (;@1;) 0 (;@16;) 15 (;@1;) 1 (;@15;) 15 (;@1;)
                                  end
                                  i32.const 5363
                                  i32.const 5364
                                  local.get 0
                                  i32.load8_u offset=16
                                  i32.const 16
                                  i32.eq
                                  local.tee 6
                                  select
                                  local.set 5
                                  i32.const 0
                                  i32.const 5365
                                  local.get 6
                                  select
                                  local.set 7
                                  br 8 (;@7;)
                                end
                                i32.const 5366
                                i32.const 5367
                                local.get 0
                                i32.load8_u offset=16
                                i32.const 16
                                i32.eq
                                local.tee 6
                                select
                                local.set 5
                                i32.const 0
                                i32.const 5368
                                local.get 6
                                select
                                local.set 7
                                br 7 (;@7;)
                              end
                              i32.const 5369
                              i32.const 5370
                              local.get 0
                              i32.load8_u offset=16
                              i32.const 16
                              i32.eq
                              select
                              local.set 5
                              br 6 (;@7;)
                            end
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 2
                                i32.load offset=4
                                i32.const 4
                                i32.sub
                                br_table 0 (;@14;) 13 (;@1;) 1 (;@13;) 13 (;@1;)
                              end
                              local.get 0
                              i32.load8_u offset=16
                              i32.const 16
                              i32.eq
                              if  ;; label = @14
                                i32.const 5371
                                i32.const 5372
                                local.get 9
                                select
                                local.set 5
                                br 11 (;@3;)
                              end
                              local.get 9
                              i32.eqz
                              br_if 9 (;@4;)
                              i32.const 5373
                              i32.const 5374
                              local.get 6
                              select
                              local.set 7
                              i32.const 5375
                              i32.const 5376
                              local.get 6
                              select
                              local.set 5
                              br 10 (;@3;)
                            end
                            local.get 0
                            i32.load8_u offset=16
                            i32.const 16
                            i32.eq
                            if  ;; label = @13
                              i32.const 5377
                              i32.const 5378
                              local.get 9
                              select
                              local.set 5
                              br 10 (;@3;)
                            end
                            local.get 9
                            if  ;; label = @13
                              i32.const 5379
                              i32.const 5380
                              local.get 6
                              select
                              local.set 7
                              i32.const 5381
                              i32.const 5382
                              local.get 6
                              select
                              local.set 5
                              br 10 (;@3;)
                            end
                            i32.const 5383
                            i32.const 5384
                            local.get 6
                            select
                            local.set 7
                            i32.const 5385
                            i32.const 5386
                            local.get 6
                            select
                            local.set 5
                            br 9 (;@3;)
                          end
                          i32.const 5364
                          local.set 5
                          i32.const 5365
                          local.set 7
                          block  ;; label = @12
                            local.get 2
                            i32.load offset=4
                            i32.const 2
                            i32.sub
                            br_table 0 (;@12;) 11 (;@1;) 6 (;@6;) 11 (;@1;) 7 (;@5;) 11 (;@1;)
                          end
                          i32.const 5387
                          local.set 5
                          i32.const 0
                          local.set 7
                          br 6 (;@5;)
                        end
                        i32.const 5364
                        local.set 5
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 2
                            i32.load offset=4
                            i32.const 2
                            i32.sub
                            br_table 1 (;@11;) 11 (;@1;) 0 (;@12;) 11 (;@1;) 9 (;@3;) 11 (;@1;)
                          end
                          i32.const 5367
                          local.set 5
                          br 8 (;@3;)
                        end
                        i32.const 5387
                        local.set 5
                        br 7 (;@3;)
                      end
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 2
                          i32.load offset=4
                          i32.const 4
                          i32.sub
                          br_table 1 (;@10;) 10 (;@1;) 0 (;@11;) 10 (;@1;)
                        end
                        local.get 9
                        if  ;; label = @11
                          i32.const 5373
                          i32.const 5374
                          local.get 6
                          select
                          local.set 7
                          i32.const 5375
                          i32.const 5376
                          local.get 6
                          select
                          local.set 5
                          br 8 (;@3;)
                        end
                        i32.const 5352
                        i32.const 5388
                        local.get 6
                        select
                        local.set 7
                        i32.const 5389
                        i32.const 5390
                        local.get 6
                        select
                        local.set 5
                        br 7 (;@3;)
                      end
                      local.get 9
                      if  ;; label = @10
                        i32.const 5379
                        i32.const 5380
                        local.get 6
                        select
                        local.set 7
                        i32.const 5381
                        i32.const 5382
                        local.get 6
                        select
                        local.set 5
                        br 7 (;@3;)
                      end
                      i32.const 5383
                      i32.const 5384
                      local.get 6
                      select
                      local.set 7
                      i32.const 5385
                      i32.const 5386
                      local.get 6
                      select
                      local.set 5
                      br 6 (;@3;)
                    end
                    i32.const 5391
                    local.set 5
                    i32.const 5392
                    local.set 7
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 2
                        i32.load offset=4
                        i32.const 2
                        i32.sub
                        br_table 1 (;@9;) 9 (;@1;) 7 (;@3;) 9 (;@1;) 0 (;@10;) 9 (;@1;)
                      end
                      i32.const 5393
                      local.set 5
                      i32.const 5394
                      local.set 7
                      br 6 (;@3;)
                    end
                    i32.const 5395
                    local.set 5
                    i32.const 0
                    local.set 7
                    br 5 (;@3;)
                  end
                  i32.const 5396
                  i32.const 5397
                  local.get 6
                  select
                  local.set 7
                  i32.const 5398
                  i32.const 5399
                  local.get 6
                  select
                  local.set 5
                end
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 10
                    i32.const 3
                    i32.sub
                    br_table 3 (;@5;) 0 (;@8;) 3 (;@5;) 1 (;@7;)
                  end
                  local.get 0
                  i32.load8_u offset=16
                  local.set 0
                  br 5 (;@2;)
                end
                local.get 0
                i32.load8_u offset=16
                i32.const 1
                i32.shl
                local.set 0
                br 4 (;@2;)
              end
              i32.const 5367
              local.set 5
              i32.const 5368
              local.set 7
            end
            local.get 0
            i32.load8_u offset=16
            i32.const 3
            i32.mul
            local.set 0
            br 2 (;@2;)
          end
          i32.const 5352
          i32.const 5388
          local.get 6
          select
          local.set 7
          i32.const 5389
          i32.const 5390
          local.get 6
          select
          local.set 5
        end
        local.get 0
        i32.load8_u offset=16
        i32.const 2
        i32.shl
        local.set 0
      end
      local.get 0
      local.get 0
      i32.const 248
      i32.and
      i32.const 3
      i32.shr_u
      local.get 0
      i32.const 7
      i32.and
      select
      i32.const 255
      i32.and
      local.set 6
      local.get 2
      i32.load offset=4
      local.tee 0
      i32.const 30
      i32.ge_u
      if  ;; label = @2
        unreachable
      end
      local.get 0
      i32.const 2
      i32.shl
      i32.const 129996
      i32.add
      i32.load
      local.set 9
      block  ;; label = @2
        local.get 3
        i32.load offset=4
        local.tee 0
        if  ;; label = @3
          i32.const 0
          local.set 2
          local.get 0
          i32.load offset=8
          local.get 0
          i32.load
          local.tee 3
          i32.sub
          local.tee 4
          local.set 0
          br 1 (;@2;)
        end
        local.get 2
        i32.load offset=12
        local.set 0
        i32.const 0
        local.set 3
        local.get 4
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.set 4
          i32.const 0
          local.set 2
          br 1 (;@2;)
        end
        local.get 4
        i32.load offset=8
        local.get 4
        i32.load
        local.tee 2
        i32.sub
        local.set 4
      end
      i32.const 68
      call $allocate_or_abort_207
      local.tee 8
      local.get 9
      i32.store offset=64
      local.get 8
      local.get 6
      i32.store offset=60
      local.get 8
      i32.const 1
      i32.store offset=56
      local.get 8
      local.get 0
      i32.store offset=52
      local.get 8
      local.get 4
      i32.store offset=48
      local.get 8
      local.get 0
      i32.store offset=44
      local.get 8
      local.get 4
      i32.store offset=40
      local.get 8
      local.get 2
      local.get 9
      i32.mul
      i32.store offset=36
      local.get 8
      local.get 3
      local.get 6
      i32.mul
      i32.store offset=32
      local.get 8
      local.get 2
      i32.store offset=28
      local.get 8
      local.get 3
      i32.store offset=24
      local.get 8
      local.get 1
      i32.store offset=20
      local.get 8
      local.get 7
      local.get 5
      local.get 7
      select
      i32.store offset=16
      local.get 8
      local.get 5
      i32.store offset=12
      local.get 8
      local.get 7
      i32.store offset=8
      local.get 8
      i32.const 1
      i32.store offset=4
      local.get 8
      i32.const 1828076
      i32.store
    end
    local.get 8)
  ;; Function 1916
  ;; Initial table slot: 5451
  (func $fn_1916 (type 9) (param i32 i32 i32 i32 i32)
    local.get 0
    if  ;; label = @1
      local.get 0
      local.get 4
      i32.store offset=604
      local.get 0
      local.get 3
      i32.store offset=600
      local.get 0
      local.get 2
      i32.store offset=596
      local.get 0
      local.get 1
      i32.const 5349
      call $fn_3467
    end)
  ;; Function 1917
  ;; Public source: WebPMuxDelete | third_party/externals/libwebp/src/mux/muxedit.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  ;; Direct callers in the API: pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_1917 (type 0) (param i32)
    (local i32)
    local.get 0
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 1
      if  ;; label = @2
        loop  ;; label = @3
          local.get 0
          local.get 1
          call $via_image_encode_to_bytes_2335
          local.tee 1
          i32.store
          local.get 1
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.const 20
      i32.add
      call $via_image_encode_to_bytes_1668
      local.get 0
      i32.const 4
      i32.add
      call $via_image_encode_to_bytes_1668
      local.get 0
      i32.const 16
      i32.add
      call $via_image_encode_to_bytes_1668
      local.get 0
      i32.const 8
      i32.add
      call $via_image_encode_to_bytes_1668
      local.get 0
      i32.const 12
      i32.add
      call $via_image_encode_to_bytes_1668
      local.get 0
      i32.const 24
      i32.add
      call $via_image_encode_to_bytes_1668
      local.get 0
      call $free
    end)
  ;; Function 1918
  ;; Public source: ChunkDelete | third_party/externals/libwebp/src/mux/muxinternal.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  ;; Direct callers in the API: pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_1918 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.eqz
    if  ;; label = @1
      local.get 0
      call $free
      i32.const 0
      return
    end
    local.get 0
    i32.load offset=4
    if  ;; label = @1
      local.get 0
      i32.load offset=8
      call $free
    end
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 0
    i32.load offset=16
    local.get 0
    i32.const 0
    i32.store offset=16
    local.get 0
    call $free)
  ;; Function 1919
  ;; Public source: ChunkGetIdFromTag | third_party/externals/libwebp/src/mux/muxinternal.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  ;; Direct callers in the API: pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_1919 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 9
    local.set 1
    block  ;; label = @1
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.const 1213221952
            i32.le_s
            if  ;; label = @5
              local.get 0
              i32.const 1179211844
              i32.le_s
              if  ;; label = @6
                local.get 0
                i32.const 540561494
                i32.eq
                br_if 2 (;@4;)
                local.get 0
                i32.const 542133592
                i32.ne
                br_if 5 (;@1;)
                i32.const 842224
                br 4 (;@2;)
              end
              local.get 0
              i32.const 1179211845
              i32.eq
              br_if 2 (;@3;)
              local.get 0
              i32.const 1179471425
              i32.ne
              br_if 4 (;@1;)
              i32.const 842164
              br 3 (;@2;)
            end
            block  ;; label = @5
              local.get 0
              i32.const 1296649792
              i32.le_s
              if  ;; label = @6
                local.get 0
                i32.const 1213221953
                i32.eq
                br_if 1 (;@5;)
                local.get 0
                i32.const 1278758998
                i32.ne
                br_if 5 (;@1;)
                i32.const 842200
                br 4 (;@2;)
              end
              local.get 0
              i32.const 1296649793
              i32.ne
              if  ;; label = @6
                i32.const 842128
                local.get 0
                i32.const 1480085590
                i32.eq
                br_if 4 (;@2;)
                drop
                local.get 0
                i32.const 1346585417
                i32.ne
                br_if 5 (;@1;)
                i32.const 842140
                br 4 (;@2;)
              end
              i32.const 842152
              br 3 (;@2;)
            end
            i32.const 842176
            br 2 (;@2;)
          end
          i32.const 842188
          br 1 (;@2;)
        end
        i32.const 842212
      end
      i32.load offset=4
      local.set 1
    end
    local.get 1)
  ;; Function 1920
  (func $fn_1920 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 17
    global.set 0
    local.get 3
    i32.const 120
    i32.add
    local.set 29
    local.get 3
    i32.const 24
    i32.add
    local.set 9
    block  ;; label = @1
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 9
                      i32.const 1
                      call $via_image_encode_to_bytes_456
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 3
                      i32.const 196
                      i32.add
                      local.set 12
                      loop  ;; label = @10
                        local.get 3
                        i32.load offset=192
                        local.set 6
                        local.get 9
                        i32.const 2
                        call $via_image_encode_to_bytes_456
                        local.set 5
                        local.get 3
                        i32.load offset=276
                        local.tee 10
                        i32.const 1
                        local.get 5
                        i32.shl
                        local.tee 11
                        i32.and
                        br_if 2 (;@8;)
                        local.get 3
                        local.get 10
                        local.get 11
                        i32.or
                        i32.store offset=276
                        local.get 12
                        local.get 6
                        i32.const 20
                        i32.mul
                        i32.add
                        local.tee 6
                        i32.const 0
                        i32.store offset=16
                        local.get 6
                        local.get 1
                        i32.store offset=12
                        local.get 6
                        local.get 0
                        i32.store offset=8
                        local.get 6
                        local.get 5
                        i32.store
                        local.get 3
                        local.get 3
                        i32.load offset=192
                        i32.const 1
                        i32.add
                        i32.store offset=192
                        local.get 6
                        i32.const 16
                        i32.add
                        local.set 11
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 5
                              br_table 0 (;@13;) 0 (;@13;) 1 (;@12;) 2 (;@11;) 1 (;@12;)
                            end
                            local.get 6
                            local.get 9
                            i32.const 3
                            call $via_image_encode_to_bytes_456
                            i32.const 2
                            i32.add
                            local.tee 5
                            i32.store offset=4
                            i32.const -1
                            local.get 5
                            i32.shl
                            i32.const -1
                            i32.xor
                            local.tee 10
                            local.get 6
                            i32.load offset=8
                            i32.add
                            local.get 5
                            i32.shr_u
                            local.get 6
                            i32.load offset=12
                            local.get 10
                            i32.add
                            local.get 5
                            i32.shr_u
                            i32.const 0
                            local.get 3
                            local.get 11
                            call $fn_1920
                            i32.eqz
                            br_if 4 (;@8;)
                          end
                          local.get 9
                          i32.const 1
                          call $via_image_encode_to_bytes_456
                          br_if 1 (;@10;)
                          br 2 (;@9;)
                        end
                        local.get 6
                        block (result i32)  ;; label = @11
                          i32.const 0
                          local.get 9
                          i32.const 8
                          call $via_image_encode_to_bytes_456
                          i32.const 1
                          i32.add
                          local.tee 0
                          i32.const 16
                          i32.gt_s
                          br_if 0 (;@11;)
                          drop
                          i32.const 1
                          local.get 0
                          i32.const 4
                          i32.gt_s
                          br_if 0 (;@11;)
                          drop
                          i32.const 2
                          i32.const 3
                          local.get 0
                          i32.const 2
                          i32.gt_s
                          select
                        end
                        local.tee 14
                        i32.store offset=4
                        local.get 6
                        i32.load offset=8
                        local.set 5
                        local.get 0
                        i32.const 1
                        i32.const 0
                        local.get 3
                        local.get 11
                        call $fn_1920
                        i32.eqz
                        br_if 2 (;@8;)
                        block  ;; label = @11
                          i32.const 1
                          i32.const 8
                          local.get 6
                          i32.load offset=4
                          i32.shr_u
                          local.tee 8
                          i32.shl
                          i64.extend_i32_u
                          i32.const 4
                          call $via_image_encode_to_bytes_282
                          local.tee 6
                          if  ;; label = @12
                            local.get 5
                            i32.const 1
                            local.get 14
                            i32.shl
                            i32.add
                            local.set 21
                            local.get 6
                            local.get 11
                            i32.load
                            local.tee 10
                            i32.load
                            i32.store
                            i32.const 4
                            local.set 13
                            local.get 0
                            i32.const 2
                            i32.lt_s
                            br_if 1 (;@11;)
                            i32.const 5
                            local.get 0
                            i32.const 2
                            i32.shl
                            local.tee 0
                            local.get 0
                            i32.const 5
                            i32.le_s
                            select
                            local.set 13
                            i32.const 4
                            local.set 5
                            block  ;; label = @13
                              local.get 0
                              i32.const 8
                              i32.lt_s
                              br_if 0 (;@13;)
                              local.get 10
                              i32.const 4
                              i32.add
                              local.get 6
                              local.get 13
                              i32.add
                              i32.lt_u
                              local.get 10
                              local.get 13
                              i32.add
                              local.get 6
                              i32.gt_u
                              i32.and
                              br_if 0 (;@13;)
                              local.get 13
                              i32.const 4
                              i32.sub
                              local.tee 23
                              i32.const -4
                              i32.and
                              local.tee 7
                              i32.const 4
                              i32.add
                              local.set 5
                              local.get 6
                              v128.load32_zero align=1
                              local.set 36
                              i32.const 0
                              local.set 0
                              loop  ;; label = @14
                                local.get 6
                                local.get 0
                                i32.const 4
                                i32.add
                                local.tee 0
                                i32.add
                                local.get 36
                                local.get 0
                                local.get 10
                                i32.add
                                v128.load32_zero align=1
                                i8x16.add
                                local.tee 36
                                v128.store32_lane align=1 0
                                local.get 0
                                local.get 7
                                i32.ne
                                br_if 0 (;@14;)
                              end
                              local.get 7
                              local.get 23
                              i32.eq
                              br_if 2 (;@11;)
                            end
                            local.get 5
                            i32.const 1
                            i32.add
                            local.set 0
                            local.get 13
                            local.get 5
                            i32.sub
                            i32.const 1
                            i32.and
                            if  ;; label = @13
                              local.get 5
                              local.get 6
                              i32.add
                              local.tee 7
                              local.get 7
                              i32.const 4
                              i32.sub
                              i32.load8_u
                              local.get 5
                              local.get 10
                              i32.add
                              i32.load8_u
                              i32.add
                              i32.store8
                              local.get 0
                              local.set 5
                            end
                            local.get 0
                            local.get 13
                            i32.eq
                            br_if 1 (;@11;)
                            loop  ;; label = @13
                              local.get 5
                              local.get 6
                              i32.add
                              local.tee 0
                              local.get 0
                              i32.const 4
                              i32.sub
                              i32.load8_u
                              local.get 5
                              local.get 10
                              i32.add
                              i32.load8_u
                              i32.add
                              i32.store8
                              local.get 6
                              local.get 5
                              i32.const 1
                              i32.add
                              local.tee 0
                              i32.add
                              local.tee 7
                              local.get 7
                              i32.const 4
                              i32.sub
                              i32.load8_u
                              local.get 0
                              local.get 10
                              i32.add
                              i32.load8_u
                              i32.add
                              i32.store8
                              local.get 5
                              i32.const 2
                              i32.add
                              local.tee 5
                              local.get 13
                              i32.ne
                              br_if 0 (;@13;)
                            end
                            br 1 (;@11;)
                          end
                          i32.const 1
                          local.set 10
                          local.get 3
                          i32.load
                          local.tee 11
                          br_table 6 (;@5;) 4 (;@7;) 4 (;@7;) 4 (;@7;) 4 (;@7;) 6 (;@5;) 4 (;@7;)
                        end
                        local.get 21
                        i32.const 1
                        i32.sub
                        block  ;; label = @11
                          i32.const 4
                          local.get 8
                          i32.shl
                          local.tee 5
                          local.get 13
                          i32.le_u
                          br_if 0 (;@11;)
                          local.get 5
                          local.get 13
                          i32.sub
                          local.tee 5
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 6
                          local.get 13
                          i32.add
                          i32.const 0
                          local.get 5
                          memory.fill
                        end
                        local.get 14
                        i32.shr_u
                        local.set 0
                        local.get 11
                        i32.load
                        call $free
                        local.get 11
                        local.get 6
                        i32.store
                        local.get 9
                        i32.const 1
                        call $via_image_encode_to_bytes_456
                        br_if 0 (;@10;)
                      end
                    end
                    i32.const 0
                    local.set 10
                    i32.const 1
                    local.set 5
                    i32.const 0
                    local.set 21
                    block  ;; label = @9
                      local.get 9
                      i32.const 1
                      call $via_image_encode_to_bytes_456
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 9
                      i32.const 4
                      call $via_image_encode_to_bytes_456
                      local.tee 21
                      i32.const 1
                      i32.sub
                      i32.const 11
                      i32.lt_u
                      br_if 0 (;@9;)
                      i32.const 3
                      local.set 10
                      i32.const 0
                      local.set 5
                      local.get 3
                      i32.load
                      br_table 4 (;@5;) 5 (;@4;) 5 (;@4;) 5 (;@4;) 5 (;@4;) 4 (;@5;) 5 (;@4;)
                    end
                    local.get 17
                    i32.const 0
                    i32.store offset=12
                    local.get 17
                    i32.const 0
                    i32.store offset=8
                    local.get 3
                    i32.const 172
                    i32.add
                    local.set 14
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 2
                        i32.eqz
                        if  ;; label = @11
                          i32.const 1
                          local.set 6
                          br 1 (;@10;)
                        end
                        i32.const 1
                        local.set 6
                        local.get 9
                        i32.const 1
                        call $via_image_encode_to_bytes_456
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        i32.const 1
                        local.get 9
                        i32.const 3
                        call $via_image_encode_to_bytes_456
                        i32.const 2
                        i32.add
                        local.tee 6
                        i32.shl
                        local.tee 9
                        i32.add
                        i32.const 1
                        i32.sub
                        local.get 6
                        i32.shr_u
                        local.tee 11
                        local.get 1
                        local.get 9
                        i32.add
                        i32.const 1
                        i32.sub
                        local.get 6
                        i32.shr_u
                        local.tee 9
                        i32.const 0
                        local.get 3
                        local.get 17
                        i32.const 12
                        i32.add
                        call $fn_1920
                        i32.eqz
                        br_if 1 (;@9;)
                        local.get 3
                        local.get 6
                        i32.store offset=152
                        block  ;; label = @11
                          local.get 9
                          local.get 11
                          i32.mul
                          local.tee 9
                          i32.const 0
                          i32.le_s
                          br_if 0 (;@11;)
                          local.get 17
                          i32.load offset=12
                          local.set 11
                          local.get 9
                          i32.const 1
                          i32.ne
                          if  ;; label = @12
                            local.get 11
                            i32.const 4
                            i32.add
                            local.set 12
                            local.get 9
                            i32.const 2147483646
                            i32.and
                            local.set 8
                            i32.const 0
                            local.set 6
                            loop  ;; label = @13
                              local.get 11
                              local.get 10
                              i32.const 2
                              i32.shl
                              local.tee 7
                              i32.add
                              local.tee 13
                              local.get 13
                              i32.load16_u offset=1 align=1
                              local.tee 13
                              i32.store
                              local.get 7
                              local.get 12
                              i32.add
                              local.tee 7
                              local.get 7
                              i32.load16_u offset=1 align=1
                              local.tee 7
                              i32.store
                              local.get 5
                              local.get 13
                              i32.const 1
                              i32.add
                              local.get 5
                              local.get 13
                              i32.gt_s
                              select
                              local.tee 5
                              local.get 7
                              i32.const 1
                              i32.add
                              local.get 5
                              local.get 7
                              i32.gt_s
                              select
                              local.set 5
                              local.get 10
                              i32.const 2
                              i32.add
                              local.set 10
                              local.get 6
                              i32.const 2
                              i32.add
                              local.tee 6
                              local.get 8
                              i32.ne
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 9
                          i32.const 1
                          i32.and
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 11
                          local.get 10
                          i32.const 2
                          i32.shl
                          i32.add
                          local.tee 6
                          local.get 6
                          i32.load16_u offset=1 align=1
                          local.tee 6
                          i32.store
                          local.get 5
                          local.get 6
                          i32.const 1
                          i32.add
                          local.get 5
                          local.get 6
                          i32.gt_s
                          select
                          local.set 5
                        end
                        block  ;; label = @11
                          local.get 5
                          i32.const 1000
                          i32.gt_s
                          br_if 0 (;@11;)
                          local.get 5
                          local.get 0
                          local.get 1
                          i32.mul
                          i32.gt_s
                          br_if 0 (;@11;)
                          i32.const 0
                          local.set 10
                          local.get 5
                          local.set 6
                          br 1 (;@10;)
                        end
                        local.get 5
                        i64.extend_i32_u
                        i32.const 4
                        call $via_image_encode_to_bytes_282
                        local.tee 10
                        i32.eqz
                        if  ;; label = @11
                          i32.const 0
                          local.set 10
                          block  ;; label = @12
                            local.get 3
                            i32.load
                            br_table 0 (;@12;) 3 (;@9;) 3 (;@9;) 3 (;@9;) 3 (;@9;) 0 (;@12;) 3 (;@9;)
                          end
                          local.get 3
                          i32.const 1
                          i32.store
                          br 2 (;@9;)
                        end
                        local.get 5
                        i32.const 2
                        i32.shl
                        local.tee 6
                        if  ;; label = @11
                          local.get 10
                          i32.const 255
                          local.get 6
                          memory.fill
                        end
                        local.get 9
                        i32.const 0
                        i32.le_s
                        if  ;; label = @11
                          i32.const 0
                          local.set 6
                          br 1 (;@10;)
                        end
                        local.get 9
                        i32.const 1
                        i32.and
                        local.get 17
                        i32.load offset=12
                        local.set 7
                        block  ;; label = @11
                          local.get 9
                          i32.const 1
                          i32.eq
                          if  ;; label = @12
                            i32.const 0
                            local.set 11
                            i32.const 0
                            local.set 6
                            br 1 (;@11;)
                          end
                          local.get 7
                          i32.const 4
                          i32.add
                          local.set 8
                          local.get 9
                          i32.const 2147483646
                          i32.and
                          local.set 23
                          i32.const 0
                          local.set 11
                          i32.const 0
                          local.set 6
                          i32.const 0
                          local.set 13
                          loop  ;; label = @12
                            local.get 10
                            local.get 7
                            local.get 11
                            i32.const 2
                            i32.shl
                            local.tee 24
                            i32.add
                            local.tee 25
                            i32.load
                            i32.const 2
                            i32.shl
                            i32.add
                            local.tee 26
                            i32.load
                            local.tee 9
                            i32.const -1
                            i32.eq
                            if  ;; label = @13
                              local.get 26
                              local.get 6
                              i32.store
                              local.get 6
                              local.tee 9
                              i32.const 1
                              i32.add
                              local.set 6
                            end
                            local.get 25
                            local.get 9
                            i32.store
                            local.get 10
                            local.get 8
                            local.get 24
                            i32.add
                            local.tee 24
                            i32.load
                            i32.const 2
                            i32.shl
                            i32.add
                            local.tee 25
                            i32.load
                            local.tee 9
                            i32.const -1
                            i32.eq
                            if  ;; label = @13
                              local.get 25
                              local.get 6
                              i32.store
                              local.get 6
                              local.tee 9
                              i32.const 1
                              i32.add
                              local.set 6
                            end
                            local.get 24
                            local.get 9
                            i32.store
                            local.get 11
                            i32.const 2
                            i32.add
                            local.set 11
                            local.get 13
                            i32.const 2
                            i32.add
                            local.tee 13
                            local.get 23
                            i32.ne
                            br_if 0 (;@12;)
                          end
                        end
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 10
                        local.get 7
                        local.get 11
                        i32.const 2
                        i32.shl
                        i32.add
                        local.tee 9
                        i32.load
                        i32.const 2
                        i32.shl
                        i32.add
                        local.tee 13
                        i32.load
                        local.tee 11
                        i32.const -1
                        i32.eq
                        if  ;; label = @11
                          local.get 13
                          local.get 6
                          i32.store
                          local.get 6
                          local.tee 11
                          i32.const 1
                          i32.add
                          local.set 6
                        end
                        local.get 9
                        local.get 11
                        i32.store
                      end
                      local.get 3
                      i32.load offset=48
                      br_if 0 (;@9;)
                      block (result i32)  ;; label = @10
                        i32.const 0
                        local.set 7
                        block  ;; label = @11
                          local.get 6
                          local.get 5
                          local.tee 11
                          i32.gt_s
                          br_if 0 (;@11;)
                          local.get 10
                          i32.eqz
                          local.get 5
                          local.get 6
                          i32.ne
                          i32.and
                          br_if 0 (;@11;)
                          local.get 21
                          i32.const 1
                          i32.shl
                          i32.const 841936
                          i32.add
                          i32.load16_u
                          local.set 5
                          i32.const 280
                          i32.const 1
                          local.get 21
                          i32.shl
                          local.tee 9
                          i32.const 280
                          i32.add
                          local.tee 31
                          local.get 21
                          i32.const 0
                          i32.le_s
                          select
                          i64.extend_i32_s
                          i32.const 4
                          call $via_image_encode_to_bytes_619
                          local.set 7
                          local.get 17
                          local.get 6
                          i64.extend_i32_s
                          i32.const 548
                          call $via_image_encode_to_bytes_282
                          local.tee 13
                          i32.store offset=8
                          block  ;; label = @12
                            local.get 13
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 7
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 5
                            local.get 6
                            i32.mul
                            local.get 14
                            call $fn_4475
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 11
                            i32.const 0
                            i32.gt_s
                            if  ;; label = @13
                              local.get 9
                              i32.const 280
                              i32.add
                              i32.const 280
                              local.get 21
                              i32.const 0
                              i32.gt_s
                              local.tee 32
                              select
                              local.tee 24
                              i32.const 1
                              i32.sub
                              local.tee 33
                              i32.const -4
                              i32.and
                              local.tee 30
                              i32.const 1
                              i32.or
                              local.set 13
                              local.get 7
                              i32.const 36
                              i32.add
                              local.set 25
                              local.get 7
                              i32.const 20
                              i32.add
                              local.set 26
                              local.get 7
                              i32.const 4
                              i32.add
                              local.set 23
                              i32.const 0
                              local.set 9
                              loop  ;; label = @14
                                local.get 9
                                local.set 5
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      local.get 10
                                      if  ;; label = @18
                                        local.get 10
                                        local.get 5
                                        i32.const 2
                                        i32.shl
                                        i32.add
                                        i32.load
                                        local.tee 5
                                        i32.const -1
                                        i32.eq
                                        br_if 1 (;@17;)
                                      end
                                      local.get 17
                                      i32.load offset=8
                                      local.get 24
                                      local.get 3
                                      local.get 7
                                      local.get 14
                                      call $fn_810
                                      local.set 8
                                      local.get 5
                                      i32.const 548
                                      i32.mul
                                      i32.add
                                      local.tee 12
                                      local.get 14
                                      i32.load offset=16
                                      i32.load offset=4
                                      local.tee 5
                                      i32.store
                                      local.get 8
                                      i32.eqz
                                      br_if 6 (;@11;)
                                      local.get 5
                                      i32.load8_u
                                      local.set 28
                                      local.get 14
                                      i32.load offset=16
                                      local.tee 5
                                      local.get 5
                                      i32.load offset=4
                                      local.get 8
                                      i32.const 2
                                      i32.shl
                                      i32.add
                                      i32.store offset=4
                                      local.get 7
                                      i32.load
                                      local.set 8
                                      block  ;; label = @18
                                        local.get 24
                                        i32.const 2
                                        i32.lt_s
                                        br_if 0 (;@18;)
                                        local.get 8
                                        i32x4.splat
                                        local.set 36
                                        i32.const 0
                                        local.set 5
                                        loop  ;; label = @19
                                          local.get 23
                                          local.get 5
                                          i32.const 2
                                          i32.shl
                                          i32.add
                                          v128.load align=4
                                          local.get 36
                                          i32x4.max_s
                                          local.set 36
                                          local.get 5
                                          i32.const 4
                                          i32.add
                                          local.tee 5
                                          local.get 30
                                          i32.ne
                                          br_if 0 (;@19;)
                                        end
                                        local.get 36
                                        local.get 36
                                        local.get 36
                                        i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                                        i32x4.max_s
                                        local.tee 36
                                        local.get 36
                                        local.get 36
                                        i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                                        i32x4.max_s
                                        i32x4.extract_lane 0
                                        local.set 8
                                        local.get 13
                                        local.set 5
                                        local.get 30
                                        local.get 33
                                        i32.eq
                                        br_if 0 (;@18;)
                                        loop  ;; label = @19
                                          local.get 7
                                          local.get 5
                                          i32.const 2
                                          i32.shl
                                          i32.add
                                          i32.load
                                          local.tee 18
                                          local.get 8
                                          local.get 8
                                          local.get 18
                                          i32.lt_s
                                          select
                                          local.set 8
                                          local.get 5
                                          i32.const 1
                                          i32.add
                                          local.tee 5
                                          local.get 24
                                          i32.ne
                                          br_if 0 (;@19;)
                                        end
                                      end
                                      i32.const 256
                                      local.get 3
                                      local.get 7
                                      local.get 14
                                      call $fn_810
                                      local.set 5
                                      local.get 12
                                      local.get 14
                                      i32.load offset=16
                                      i32.load offset=4
                                      local.tee 18
                                      i32.store offset=4
                                      local.get 5
                                      i32.eqz
                                      br_if 6 (;@11;)
                                      local.get 18
                                      i32.load8_u
                                      local.set 18
                                      local.get 14
                                      i32.load offset=16
                                      local.tee 15
                                      local.get 15
                                      i32.load offset=4
                                      local.get 5
                                      i32.const 2
                                      i32.shl
                                      i32.add
                                      i32.store offset=4
                                      local.get 7
                                      v128.load32_splat
                                      local.set 36
                                      i32.const 0
                                      local.set 5
                                      loop  ;; label = @18
                                        local.get 25
                                        local.get 5
                                        i32.const 2
                                        i32.shl
                                        local.tee 15
                                        i32.add
                                        v128.load align=4
                                        local.get 15
                                        local.get 26
                                        i32.add
                                        v128.load align=4
                                        local.get 15
                                        local.get 23
                                        i32.add
                                        v128.load align=4
                                        local.get 36
                                        i32x4.max_s
                                        i32x4.max_s
                                        i32x4.max_s
                                        local.set 36
                                        local.get 5
                                        i32.const 12
                                        i32.add
                                        local.tee 5
                                        i32.const 252
                                        i32.ne
                                        br_if 0 (;@18;)
                                      end
                                      local.get 7
                                      i32.load offset=1020
                                      local.set 5
                                      local.get 7
                                      i32.load offset=1016
                                      local.set 15
                                      local.get 7
                                      i32.load offset=1012
                                      local.set 16
                                      i32.const 256
                                      local.get 3
                                      local.get 7
                                      local.get 14
                                      call $fn_810
                                      local.set 22
                                      local.get 12
                                      local.get 14
                                      i32.load offset=16
                                      i32.load offset=4
                                      local.tee 20
                                      i32.store offset=8
                                      local.get 22
                                      i32.eqz
                                      br_if 6 (;@11;)
                                      local.get 5
                                      local.get 15
                                      local.get 16
                                      local.get 36
                                      local.get 36
                                      local.get 36
                                      i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                                      i32x4.max_s
                                      local.tee 36
                                      local.get 36
                                      local.get 36
                                      i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                                      i32x4.max_s
                                      i32x4.extract_lane 0
                                      local.tee 19
                                      local.get 16
                                      local.get 19
                                      i32.gt_s
                                      select
                                      local.tee 16
                                      local.get 15
                                      local.get 16
                                      i32.gt_s
                                      select
                                      local.tee 15
                                      local.get 5
                                      local.get 15
                                      i32.gt_s
                                      select
                                      local.set 27
                                      i32.const 1
                                      local.set 15
                                      local.get 18
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 20
                                        i32.load8_u
                                        i32.const 0
                                        i32.ne
                                        local.set 15
                                      end
                                      local.get 20
                                      i32.load8_u
                                      local.set 34
                                      local.get 14
                                      i32.load offset=16
                                      local.tee 5
                                      local.get 5
                                      i32.load offset=4
                                      local.get 22
                                      i32.const 2
                                      i32.shl
                                      i32.add
                                      i32.store offset=4
                                      local.get 7
                                      v128.load32_splat
                                      local.set 36
                                      i32.const 0
                                      local.set 5
                                      loop  ;; label = @18
                                        local.get 25
                                        local.get 5
                                        i32.const 2
                                        i32.shl
                                        local.tee 16
                                        i32.add
                                        v128.load align=4
                                        local.get 16
                                        local.get 26
                                        i32.add
                                        v128.load align=4
                                        local.get 16
                                        local.get 23
                                        i32.add
                                        v128.load align=4
                                        local.get 36
                                        i32x4.max_s
                                        i32x4.max_s
                                        i32x4.max_s
                                        local.set 36
                                        local.get 5
                                        i32.const 12
                                        i32.add
                                        local.tee 5
                                        i32.const 252
                                        i32.ne
                                        br_if 0 (;@18;)
                                      end
                                      local.get 7
                                      i32.load offset=1020
                                      local.set 5
                                      local.get 7
                                      i32.load offset=1016
                                      local.set 16
                                      local.get 7
                                      i32.load offset=1012
                                      local.set 22
                                      i32.const 256
                                      local.get 3
                                      local.get 7
                                      local.get 14
                                      call $fn_810
                                      local.set 20
                                      local.get 12
                                      local.get 14
                                      i32.load offset=16
                                      i32.load offset=4
                                      local.tee 19
                                      i32.store offset=12
                                      local.get 20
                                      i32.eqz
                                      br_if 6 (;@11;)
                                      local.get 8
                                      local.get 27
                                      i32.add
                                      local.set 27
                                      local.get 5
                                      local.get 16
                                      local.get 22
                                      local.get 36
                                      local.get 36
                                      local.get 36
                                      i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                                      i32x4.max_s
                                      local.tee 36
                                      local.get 36
                                      local.get 36
                                      i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                                      i32x4.max_s
                                      i32x4.extract_lane 0
                                      local.tee 8
                                      local.get 8
                                      local.get 22
                                      i32.lt_s
                                      select
                                      local.tee 8
                                      local.get 8
                                      local.get 16
                                      i32.lt_s
                                      select
                                      local.tee 8
                                      local.get 5
                                      local.get 8
                                      i32.gt_s
                                      select
                                      i32.const 1
                                      local.set 8
                                      local.get 15
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 19
                                        i32.load8_u
                                        i32.const 0
                                        i32.ne
                                        local.set 8
                                      end
                                      local.get 27
                                      i32.add
                                      local.set 27
                                      local.get 19
                                      i32.load8_u
                                      local.set 19
                                      local.get 14
                                      i32.load offset=16
                                      local.tee 5
                                      local.get 5
                                      i32.load offset=4
                                      local.get 20
                                      i32.const 2
                                      i32.shl
                                      i32.add
                                      i32.store offset=4
                                      local.get 7
                                      v128.load32_splat
                                      local.set 36
                                      i32.const 0
                                      local.set 5
                                      loop  ;; label = @18
                                        local.get 25
                                        local.get 5
                                        i32.const 2
                                        i32.shl
                                        local.tee 15
                                        i32.add
                                        v128.load align=4
                                        local.get 15
                                        local.get 26
                                        i32.add
                                        v128.load align=4
                                        local.get 15
                                        local.get 23
                                        i32.add
                                        v128.load align=4
                                        local.get 36
                                        i32x4.max_s
                                        i32x4.max_s
                                        i32x4.max_s
                                        local.set 36
                                        local.get 5
                                        i32.const 12
                                        i32.add
                                        local.tee 5
                                        i32.const 252
                                        i32.ne
                                        br_if 0 (;@18;)
                                      end
                                      local.get 7
                                      i32.load offset=1020
                                      local.set 5
                                      local.get 7
                                      i32.load offset=1016
                                      local.set 15
                                      local.get 7
                                      i32.load offset=1012
                                      local.set 16
                                      i32.const 40
                                      local.get 3
                                      local.get 7
                                      local.get 14
                                      call $fn_810
                                      local.set 22
                                      local.get 12
                                      local.get 14
                                      i32.load offset=16
                                      i32.load offset=4
                                      local.tee 20
                                      i32.store offset=16
                                      local.get 22
                                      i32.eqz
                                      br_if 6 (;@11;)
                                      local.get 20
                                      i32.load8_u
                                      local.get 14
                                      i32.load offset=16
                                      local.tee 35
                                      local.get 35
                                      i32.load offset=4
                                      local.get 22
                                      i32.const 2
                                      i32.shl
                                      i32.add
                                      i32.store offset=4
                                      local.get 12
                                      i32.const 0
                                      i32.store offset=28
                                      local.get 12
                                      local.get 8
                                      i32.const 1
                                      i32.xor
                                      i32.store offset=20
                                      local.get 8
                                      br_if 1 (;@16;)
                                      local.get 12
                                      local.get 12
                                      i32.load offset=8
                                      i32.load16_u offset=2
                                      local.get 12
                                      i32.load offset=4
                                      i32.load16_u offset=2
                                      i32.const 16
                                      i32.shl
                                      i32.or
                                      local.get 12
                                      i32.load offset=12
                                      i32.load16_u offset=2
                                      i32.const 24
                                      i32.shl
                                      i32.or
                                      local.tee 8
                                      i32.store offset=24
                                      local.get 19
                                      local.get 34
                                      local.get 18
                                      local.get 28
                                      i32.add
                                      i32.add
                                      i32.add
                                      i32.or
                                      br_if 1 (;@16;)
                                      local.get 12
                                      i32.load
                                      i32.load16_u offset=2
                                      local.tee 18
                                      i32.const 255
                                      i32.gt_u
                                      br_if 1 (;@16;)
                                      local.get 12
                                      i64.const 1
                                      i64.store offset=28 align=4
                                      local.get 12
                                      local.get 8
                                      local.get 18
                                      i32.const 8
                                      i32.shl
                                      i32.const 65280
                                      i32.and
                                      i32.or
                                      i32.store offset=24
                                      br 2 (;@15;)
                                    end
                                    local.get 32
                                    i32.eqz
                                    if  ;; label = @17
                                      i32.const 280
                                      local.get 3
                                      local.get 7
                                      i32.const 0
                                      call $fn_810
                                      i32.eqz
                                      br_if 6 (;@11;)
                                      i32.const 256
                                      local.get 3
                                      local.get 7
                                      i32.const 0
                                      call $fn_810
                                      i32.eqz
                                      br_if 6 (;@11;)
                                      i32.const 256
                                      local.get 3
                                      local.get 7
                                      i32.const 0
                                      call $fn_810
                                      i32.eqz
                                      br_if 6 (;@11;)
                                      i32.const 256
                                      local.get 3
                                      local.get 7
                                      i32.const 0
                                      call $fn_810
                                      i32.eqz
                                      br_if 6 (;@11;)
                                      i32.const 40
                                      local.get 3
                                      local.get 7
                                      i32.const 0
                                      call $fn_810
                                      br_if 2 (;@15;)
                                      br 6 (;@11;)
                                    end
                                    local.get 31
                                    local.get 3
                                    local.get 7
                                    i32.const 0
                                    call $fn_810
                                    i32.eqz
                                    br_if 5 (;@11;)
                                    i32.const 256
                                    local.get 3
                                    local.get 7
                                    i32.const 0
                                    call $fn_810
                                    i32.eqz
                                    br_if 5 (;@11;)
                                    i32.const 256
                                    local.get 3
                                    local.get 7
                                    i32.const 0
                                    call $fn_810
                                    i32.eqz
                                    br_if 5 (;@11;)
                                    i32.const 256
                                    local.get 3
                                    local.get 7
                                    i32.const 0
                                    call $fn_810
                                    i32.eqz
                                    br_if 5 (;@11;)
                                    i32.const 40
                                    local.get 3
                                    local.get 7
                                    i32.const 0
                                    call $fn_810
                                    br_if 1 (;@15;)
                                    br 5 (;@11;)
                                  end
                                  local.get 12
                                  local.get 5
                                  local.get 15
                                  local.get 16
                                  local.get 36
                                  local.get 36
                                  local.get 36
                                  i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                                  i32x4.max_s
                                  local.tee 36
                                  local.get 36
                                  local.get 36
                                  i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                                  i32x4.max_s
                                  i32x4.extract_lane 0
                                  local.tee 8
                                  local.get 8
                                  local.get 16
                                  i32.lt_s
                                  select
                                  local.tee 8
                                  local.get 8
                                  local.get 15
                                  i32.lt_s
                                  select
                                  local.tee 8
                                  local.get 5
                                  local.get 8
                                  i32.gt_s
                                  select
                                  local.get 27
                                  i32.add
                                  local.tee 5
                                  i32.const 6
                                  i32.lt_s
                                  i32.store offset=32
                                  local.get 5
                                  i32.const 5
                                  i32.gt_s
                                  br_if 0 (;@15;)
                                  local.get 12
                                  i32.const 36
                                  i32.add
                                  local.set 22
                                  local.get 12
                                  i32.load
                                  local.set 20
                                  i32.const 0
                                  local.set 5
                                  loop  ;; label = @16
                                    local.get 22
                                    local.get 5
                                    i32.const 3
                                    i32.shl
                                    i32.add
                                    local.set 15
                                    local.get 20
                                    local.get 5
                                    i32.const 2
                                    i32.shl
                                    i32.add
                                    i32.load align=2
                                    local.tee 16
                                    i32.const 255
                                    i32.and
                                    local.set 8
                                    local.get 16
                                    i32.const 16
                                    i32.shr_u
                                    local.set 18
                                    local.get 16
                                    i32.const 16777216
                                    i32.ge_u
                                    if (result i32)  ;; label = @17
                                      local.get 8
                                      i32.const 256
                                      i32.or
                                    else
                                      local.get 12
                                      i32.load offset=4
                                      local.get 5
                                      local.get 8
                                      i32.shr_u
                                      local.tee 16
                                      i32.const 2
                                      i32.shl
                                      i32.add
                                      local.tee 19
                                      i32.load16_u offset=2
                                      i32.const 16
                                      i32.shl
                                      local.get 18
                                      i32.const 8
                                      i32.shl
                                      i32.or
                                      local.get 12
                                      i32.load offset=8
                                      local.get 16
                                      local.get 19
                                      i32.load8_u
                                      local.tee 16
                                      i32.shr_u
                                      local.tee 18
                                      i32.const 2
                                      i32.shl
                                      i32.add
                                      local.tee 19
                                      i32.load16_u offset=2
                                      i32.or
                                      local.get 12
                                      i32.load offset=12
                                      local.get 18
                                      local.get 19
                                      i32.load8_u
                                      local.tee 19
                                      i32.shr_u
                                      i32.const 2
                                      i32.shl
                                      i32.add
                                      local.tee 28
                                      i32.load16_u offset=2
                                      i32.const 24
                                      i32.shl
                                      i32.or
                                      local.set 18
                                      local.get 28
                                      i32.load8_u
                                      local.get 8
                                      local.get 16
                                      i32.add
                                      local.get 19
                                      i32.add
                                      i32.add
                                    end
                                    local.set 8
                                    local.get 15
                                    local.get 18
                                    i32.store offset=4
                                    local.get 15
                                    local.get 8
                                    i32.store
                                    local.get 5
                                    i32.const 1
                                    i32.add
                                    local.tee 5
                                    i32.const 64
                                    i32.ne
                                    br_if 0 (;@16;)
                                  end
                                end
                                local.get 9
                                i32.const 1
                                i32.add
                                local.tee 9
                                local.get 11
                                i32.ne
                                br_if 0 (;@14;)
                              end
                            end
                            local.get 7
                            call $free
                            i32.const 1
                            br 2 (;@10;)
                          end
                          block  ;; label = @12
                            local.get 3
                            i32.load
                            br_table 0 (;@12;) 1 (;@11;) 1 (;@11;) 1 (;@11;) 1 (;@11;) 0 (;@12;) 1 (;@11;)
                          end
                          local.get 3
                          i32.const 1
                          i32.store
                        end
                        local.get 7
                        call $free
                        local.get 14
                        call $fn_1448
                        local.get 17
                        i32.load offset=8
                        call $free_if_nonzero_208
                        local.get 17
                        i32.const 0
                        i32.store offset=8
                        i32.const 0
                      end
                      br_if 3 (;@6;)
                    end
                    local.get 10
                    call $free
                    local.get 17
                    i32.load offset=12
                    call $free
                    local.get 14
                    call $fn_1448
                    local.get 17
                    i32.load offset=8
                    call $free_if_nonzero_208
                  end
                  local.get 3
                  i32.load
                  local.set 11
                end
                i32.const 3
                local.set 10
                i32.const 0
                local.set 5
                local.get 11
                br_table 1 (;@5;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 1 (;@5;) 2 (;@4;)
              end
              local.get 17
              i32.load offset=12
              local.set 5
              local.get 3
              local.get 6
              i32.store offset=164
              local.get 3
              local.get 5
              i32.store offset=160
              local.get 3
              local.get 17
              i32.load offset=8
              i32.store offset=168
              local.get 10
              call $free
              block  ;; label = @6
                local.get 21
                i32.const 0
                i32.gt_s
                if  ;; label = @7
                  local.get 3
                  i32.const 1
                  local.get 21
                  i32.shl
                  i32.store offset=120
                  local.get 3
                  i32.const 124
                  i32.add
                  local.get 21
                  call $fn_1449
                  br_if 1 (;@6;)
                  i32.const 1
                  local.set 10
                  i32.const 0
                  local.set 5
                  local.get 3
                  i32.load
                  br_table 2 (;@5;) 3 (;@4;) 3 (;@4;) 3 (;@4;) 3 (;@4;) 2 (;@5;) 3 (;@4;)
                end
                local.get 29
                i32.const 0
                i32.store
              end
              local.get 3
              local.get 1
              i32.store offset=104
              local.get 3
              local.get 0
              i32.store offset=100
              local.get 3
              i32.const -1
              local.get 3
              i32.load offset=152
              local.tee 6
              i32.shl
              i32.const -1
              i32.xor
              i32.const -1
              local.get 6
              select
              i32.store offset=148
              local.get 3
              local.get 0
              i32.const 1
              local.get 6
              i32.shl
              i32.add
              i32.const 1
              i32.sub
              local.get 6
              i32.shr_u
              i32.store offset=156
              local.get 2
              if  ;; label = @6
                local.get 3
                i32.const 1
                i32.store offset=4
                i32.const 0
                local.set 5
                br 3 (;@3;)
              end
              local.get 0
              i64.extend_i32_s
              local.get 1
              i64.extend_i32_s
              i64.mul
              i32.const 4
              call $via_image_encode_to_bytes_282
              local.tee 5
              i32.eqz
              if  ;; label = @6
                i32.const 1
                local.set 10
                i32.const 0
                local.set 5
                local.get 3
                i32.load
                br_table 1 (;@5;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 1 (;@5;) 2 (;@4;)
              end
              local.get 3
              local.get 5
              local.get 0
              local.get 1
              local.get 1
              i32.const 0
              call $fn_3040
              i32.eqz
              br_if 1 (;@4;)
              local.get 3
              i32.load offset=48
              i32.eqz
              br_if 2 (;@3;)
              br 1 (;@4;)
            end
            local.get 3
            local.get 10
            i32.store
            i32.const 0
            local.set 5
          end
          local.get 5
          call $free
          local.get 3
          i32.load offset=160
          call $free
          local.get 3
          i32.const 172
          i32.add
          call $fn_1448
          i32.const 0
          br 1 (;@2;)
        end
        local.get 4
        if  ;; label = @3
          local.get 4
          local.get 5
          i32.store
        end
        local.get 3
        i32.const 0
        i32.store offset=112
        i32.const 1
        local.set 5
        local.get 2
        br_if 1 (;@1;)
        local.get 3
        i32.load offset=160
        call $free
        local.get 14
        call $fn_1448
        i32.const 1
      end
      local.set 5
      local.get 3
      i32.load offset=168
      call $free_if_nonzero_208
      local.get 3
      i32.const 124
      i32.add
      call $fn_1304
      local.get 3
      i32.const 136
      i32.add
      call $fn_1304
      local.get 29
      i32.const 0
      i32.const 72
      memory.fill
    end
    local.get 17
    i32.const 16
    i32.add
    global.set 0
    local.get 5)
  ;; Function 1921
  ;; Direct call path from pencil_image_encode_to_bytes
  ;; Direct callers in the API: pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_1921 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 26
    i32.add
    local.set 18
    local.get 0
    i32.const 1148
    i32.add
    local.set 19
    local.get 0
    i32.const 15
    i32.add
    local.set 20
    local.get 0
    i32.const 1104
    i32.add
    local.set 21
    local.get 0
    i32.const 4
    i32.add
    local.set 16
    local.get 0
    i32.const 1060
    i32.add
    local.set 22
    loop  ;; label = @1
      local.get 18
      local.get 14
      i32.const 264
      i32.mul
      local.tee 9
      i32.add
      local.set 23
      local.get 19
      local.get 14
      i32.const 1056
      i32.mul
      local.tee 17
      i32.add
      local.set 24
      local.get 9
      local.get 20
      i32.add
      local.set 25
      local.get 17
      local.get 21
      i32.add
      local.set 26
      i32.const 0
      local.set 15
      loop  ;; label = @2
        i32.const 0
        local.set 1
        local.get 15
        i32.const 132
        i32.mul
        local.set 12
        local.get 15
        i32.const 33
        i32.mul
        local.set 7
        loop  ;; label = @3
          local.get 17
          local.get 22
          i32.add
          local.get 12
          i32.add
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 3
          i32.const 16
          i32.shr_u
          local.set 6
          local.get 9
          i32.const 834912
          i32.add
          local.get 7
          i32.add
          local.get 1
          i32.add
          i32.load8_u
          local.set 4
          local.get 9
          i32.const 836880
          i32.add
          local.get 7
          i32.add
          local.get 1
          i32.add
          i32.load8_u
          local.set 8
          local.get 3
          i32.const 65535
          i32.and
          local.tee 2
          if (result i32)  ;; label = @4
            i32.const 255
            local.get 2
            i32.const 255
            i32.mul
            local.get 6
            i32.div_u
            i32.sub
          else
            i32.const 255
          end
          local.set 3
          local.get 5
          local.get 8
          i32.const -1
          i32.const 0
          local.get 8
          i32.const 1
          i32.shl
          i32.const 823024
          i32.add
          i32.load16_u
          local.get 6
          local.get 2
          i32.sub
          local.tee 6
          local.get 4
          i32.const 1
          i32.shl
          i32.const 823024
          i32.add
          i32.load16_u
          i32.mul
          local.get 2
          local.get 4
          i32.const 255
          i32.xor
          i32.const 1
          i32.shl
          i32.const 823024
          i32.add
          i32.load16_u
          i32.mul
          i32.add
          i32.add
          local.tee 10
          local.get 8
          i32.const 255
          i32.xor
          i32.const 1
          i32.shl
          i32.const 823024
          i32.add
          i32.load16_u
          local.get 2
          local.get 3
          i32.const 255
          i32.and
          local.tee 13
          i32.const 255
          i32.xor
          i32.const 1
          i32.shl
          i32.const 823024
          i32.add
          i32.load16_u
          i32.mul
          local.get 6
          local.get 13
          i32.const 1
          i32.shl
          i32.const 823024
          i32.add
          i32.load16_u
          i32.mul
          i32.add
          i32.add
          i32.const 2048
          i32.add
          local.tee 2
          i32.gt_s
          select
          i32.xor
          i32.const 255
          i32.and
          i32.const 1
          i32.shl
          i32.const 823024
          i32.add
          i32.load16_u
          i32.add
          local.set 5
          block  ;; label = @4
            local.get 2
            local.get 10
            i32.lt_s
            if  ;; label = @5
              local.get 9
              local.get 16
              i32.add
              local.get 7
              i32.add
              local.get 1
              i32.add
              local.get 3
              i32.store8
              local.get 5
              i32.const 2048
              i32.add
              local.set 5
              local.get 11
              local.get 3
              local.get 4
              i32.ne
              i32.or
              local.set 11
              br 1 (;@4;)
            end
            local.get 9
            local.get 16
            i32.add
            local.get 7
            i32.add
            local.get 1
            i32.add
            local.get 4
            i32.store8
          end
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          i32.const 11
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 7
        local.get 25
        i32.add
        local.set 6
        local.get 12
        local.get 26
        i32.add
        local.set 13
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 9
          i32.const 834912
          i32.add
          local.get 7
          i32.add
          local.get 1
          i32.add
          i32.load8_u offset=11
          local.set 4
          local.get 9
          i32.const 836880
          i32.add
          local.get 7
          i32.add
          local.get 1
          i32.add
          i32.load8_u offset=11
          local.set 8
          local.get 13
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 3
          i32.const 16
          i32.shr_u
          local.set 10
          local.get 3
          i32.const 65535
          i32.and
          local.tee 2
          if (result i32)  ;; label = @4
            i32.const 255
            local.get 2
            i32.const 255
            i32.mul
            local.get 10
            i32.div_u
            i32.sub
          else
            i32.const 255
          end
          local.set 3
          local.get 5
          local.get 8
          i32.const -1
          i32.const 0
          local.get 8
          i32.const 1
          i32.shl
          i32.const 823024
          i32.add
          i32.load16_u
          local.get 10
          local.get 2
          i32.sub
          local.tee 10
          local.get 4
          i32.const 1
          i32.shl
          i32.const 823024
          i32.add
          i32.load16_u
          i32.mul
          local.get 2
          local.get 4
          i32.const 255
          i32.xor
          i32.const 1
          i32.shl
          i32.const 823024
          i32.add
          i32.load16_u
          i32.mul
          i32.add
          i32.add
          local.get 8
          i32.const 255
          i32.xor
          i32.const 1
          i32.shl
          i32.const 823024
          i32.add
          i32.load16_u
          local.get 2
          local.get 3
          i32.const 255
          i32.and
          local.tee 27
          i32.const 255
          i32.xor
          i32.const 1
          i32.shl
          i32.const 823024
          i32.add
          i32.load16_u
          i32.mul
          local.get 10
          local.get 27
          i32.const 1
          i32.shl
          i32.const 823024
          i32.add
          i32.load16_u
          i32.mul
          i32.add
          i32.add
          i32.const 2048
          i32.add
          i32.gt_s
          local.tee 2
          select
          i32.xor
          i32.const 255
          i32.and
          i32.const 1
          i32.shl
          i32.const 823024
          i32.add
          i32.load16_u
          i32.add
          local.set 5
          block  ;; label = @4
            local.get 2
            i32.eqz
            if  ;; label = @5
              local.get 1
              local.get 6
              i32.add
              local.get 4
              i32.store8
              br 1 (;@4;)
            end
            local.get 1
            local.get 6
            i32.add
            local.get 3
            i32.store8
            local.get 5
            i32.const 2048
            i32.add
            local.set 5
            local.get 11
            local.get 3
            local.get 4
            i32.ne
            i32.or
            local.set 11
          end
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          i32.const 11
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 7
        local.get 23
        i32.add
        local.set 8
        local.get 12
        local.get 24
        i32.add
        local.set 10
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 9
          i32.const 834912
          i32.add
          local.get 7
          i32.add
          local.get 1
          i32.add
          i32.load8_u offset=22
          local.set 4
          local.get 9
          i32.const 836880
          i32.add
          local.get 7
          i32.add
          local.get 1
          i32.add
          i32.load8_u offset=22
          local.set 12
          local.get 10
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 3
          i32.const 16
          i32.shr_u
          local.set 6
          local.get 3
          i32.const 65535
          i32.and
          local.tee 2
          if (result i32)  ;; label = @4
            i32.const 255
            local.get 2
            i32.const 255
            i32.mul
            local.get 6
            i32.div_u
            i32.sub
          else
            i32.const 255
          end
          local.set 3
          local.get 5
          local.get 12
          i32.const -1
          i32.const 0
          local.get 12
          i32.const 1
          i32.shl
          i32.const 823024
          i32.add
          i32.load16_u
          local.get 6
          local.get 2
          i32.sub
          local.tee 6
          local.get 4
          i32.const 1
          i32.shl
          i32.const 823024
          i32.add
          i32.load16_u
          i32.mul
          local.get 2
          local.get 4
          i32.const 255
          i32.xor
          i32.const 1
          i32.shl
          i32.const 823024
          i32.add
          i32.load16_u
          i32.mul
          i32.add
          i32.add
          local.get 12
          i32.const 255
          i32.xor
          i32.const 1
          i32.shl
          i32.const 823024
          i32.add
          i32.load16_u
          local.get 2
          local.get 3
          i32.const 255
          i32.and
          local.tee 13
          i32.const 255
          i32.xor
          i32.const 1
          i32.shl
          i32.const 823024
          i32.add
          i32.load16_u
          i32.mul
          local.get 6
          local.get 13
          i32.const 1
          i32.shl
          i32.const 823024
          i32.add
          i32.load16_u
          i32.mul
          i32.add
          i32.add
          i32.const 2048
          i32.add
          i32.gt_s
          local.tee 2
          select
          i32.xor
          i32.const 255
          i32.and
          i32.const 1
          i32.shl
          i32.const 823024
          i32.add
          i32.load16_u
          i32.add
          local.set 5
          block  ;; label = @4
            local.get 2
            i32.eqz
            if  ;; label = @5
              local.get 1
              local.get 8
              i32.add
              local.get 4
              i32.store8
              br 1 (;@4;)
            end
            local.get 1
            local.get 8
            i32.add
            local.get 3
            i32.store8
            local.get 5
            i32.const 2048
            i32.add
            local.set 5
            local.get 11
            local.get 3
            local.get 4
            i32.ne
            i32.or
            local.set 11
          end
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          i32.const 11
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 15
        i32.const 1
        i32.add
        local.tee 15
        i32.const 8
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 14
      i32.const 1
      i32.add
      local.tee 14
      i32.const 4
      i32.ne
      br_if 0 (;@1;)
    end
    local.get 0
    local.get 11
    i32.store offset=19108
    local.get 5)
  ;; Function 1922
  ;; Public source: VP8LRefsCursorNextBlock | third_party/externals/libwebp/src/enc/backward_references_enc.c | match: exact
  (func $fn_1922 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    block (result i32)  ;; label = @1
      local.get 0
      i32.load offset=4
      i32.load
      local.tee 1
      i32.eqz
      if  ;; label = @2
        i32.const 0
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=4
      local.tee 2
      local.get 1
      i32.load offset=8
      i32.const 3
      i32.shl
      i32.add
    end
    i32.store offset=8
    local.get 0
    local.get 2
    i32.store
    local.get 0
    local.get 1
    i32.store offset=4)
  ;; Function 1923
  ;; Public source: VP8LRefsCursorInit | third_party/externals/libwebp/src/enc/backward_references_enc.c | match: exact
  (func $fn_1923 (type 2) (param i32 i32)
    (local i32)
    local.get 0
    local.get 1
    i32.load offset=8
    local.tee 1
    i32.store offset=4
    local.get 0
    block (result i32)  ;; label = @1
      local.get 1
      i32.eqz
      if  ;; label = @2
        i32.const 0
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=4
      local.tee 2
      local.get 1
      i32.load offset=8
      i32.const 3
      i32.shl
      i32.add
    end
    i32.store offset=8
    local.get 0
    local.get 2
    i32.store)
  ;; Function 1924
  ;; Public source: GetCombinedEntropy | third_party/externals/libwebp/src/enc/histogram_enc.c | match: exact
  (func $fn_1924 (type 91) (param i32 i32 i32 i32 i32 i32) (result f32)
    (local i32 f32 f32 v128)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 6
    global.set 0
    local.get 5
    if (result f32)  ;; label = @1
      local.get 2
      i32.const 1
      i32.sub
      f32.convert_i32_s
      f32.const 0x1.ep-3 (;=0.234375;)
      f32.mul
      f32.const 0x1.9p+0 (;=1.5625;)
      f32.add
      f32.const 0x1.7f3334p+5 (;=47.9;)
      f32.add
      f32.const 0x1.a4p+1 (;=3.28125;)
      f32.add
    else
      block  ;; label = @2
        local.get 3
        if  ;; label = @3
          local.get 4
          if  ;; label = @4
            local.get 0
            local.get 1
            local.get 2
            local.get 6
            i32.const 4
            i32.add
            local.get 6
            i32.const 24
            i32.add
            i32.const 1868112
            i32.load
            call_indirect (type 9)
            br 2 (;@2;)
          end
          local.get 0
          local.get 2
          local.get 6
          i32.const 4
          i32.add
          local.get 6
          i32.const 24
          i32.add
          i32.const 1868108
          i32.load
          call_indirect (type 6)
          br 1 (;@2;)
        end
        local.get 4
        if  ;; label = @3
          local.get 1
          local.get 2
          local.get 6
          i32.const 4
          i32.add
          local.get 6
          i32.const 24
          i32.add
          i32.const 1868108
          i32.load
          call_indirect (type 6)
          br 1 (;@2;)
        end
        local.get 6
        i32.const 0
        i32.store offset=44
        local.get 6
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=28 align=4
        local.get 6
        i32.const 1
        i32.store offset=24
        local.get 6
        i32.const 24
        i32.add
        local.get 2
        i32.const 3
        i32.gt_s
        i32.const 2
        i32.shl
        i32.or
        local.get 2
        i32.store offset=8
        local.get 6
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=4 align=4
        local.get 6
        i32.const -1
        i32.store offset=20
      end
      block (result f32)  ;; label = @2
        block  ;; label = @3
          local.get 6
          i32.load offset=12
          local.tee 0
          i32.const 4
          i32.gt_s
          if  ;; label = @4
            f32.const 0x1.410624p-1 (;=0.627;)
            local.set 7
            br 1 (;@3;)
          end
          f32.const 0x0p+0 (;=0;)
          local.get 0
          i32.const 2
          i32.lt_s
          br_if 1 (;@2;)
          drop
          f32.const 0x1.e66666p-1 (;=0.95;)
          local.set 7
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.const 2
              i32.sub
              br_table 0 (;@5;) 2 (;@3;) 1 (;@4;)
            end
            local.get 6
            i32.load offset=8
            f32.convert_i32_u
            f32.const 0x1.fae148p-1 (;=0.99;)
            f32.mul
            local.get 6
            f32.load offset=4
            f32.const 0x1.47ae14p-7 (;=0.01;)
            f32.mul
            f32.add
            br 2 (;@2;)
          end
          f32.const 0x1.666666p-1 (;=0.7;)
          local.set 7
        end
        f32.const 0x1p+0 (;=1;)
        local.get 7
        f32.sub
        local.get 6
        f32.load offset=4
        local.tee 8
        f32.mul
        local.get 7
        local.get 6
        i32.load offset=8
        f32.convert_i32_u
        local.tee 7
        local.get 7
        f32.add
        local.get 6
        i32.load offset=16
        f32.convert_i32_u
        f32.sub
        f32.mul
        f32.add
        local.tee 7
        local.get 8
        local.get 7
        local.get 8
        f32.gt
        select
      end
      local.get 6
      i32.load offset=40
      f32.convert_i32_s
      f32.const 0x1.a4p+1 (;=3.28125;)
      f32.mul
      local.get 6
      i32.load offset=32
      f32.convert_i32_s
      f32.const 0x1.ccp+0 (;=1.79688;)
      f32.mul
      local.get 6
      v128.load64_zero offset=24
      f32x4.convert_i32x4_s
      v128.const i32x4 0x3fc80000 0x40250000 0x00000000 0x00000000
      f32x4.mul
      local.get 6
      i32.const 44
      i32.add
      local.get 6
      v128.load32_zero offset=36
      v128.load32_lane 1
      f32x4.convert_i32x4_s
      v128.const i32x4 0x3e700000 0x3f340000 0x00000000 0x00000000
      f32x4.mul
      f32x4.add
      local.tee 9
      f32x4.extract_lane 0
      f32.const 0x1.7f3334p+5 (;=47.9;)
      f32.add
      local.get 9
      f32x4.extract_lane 1
      f32.add
      f32.add
      f32.add
      f32.add
    end
    local.get 6
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 1925
  (func $fn_1925 (type 24) (param i32) (result f32)
    (local i32)
    local.get 0
    i32.load
    i32.const 280
    i32.const 1
    local.get 0
    i32.load offset=3236
    local.tee 1
    i32.shl
    i32.const 280
    i32.add
    local.get 1
    i32.const 0
    i32.le_s
    select
    i32.const 0
    local.get 0
    i32.const 3260
    i32.add
    call $fn_1089
    local.get 0
    i32.const 4
    i32.add
    i32.const 256
    i32.const 0
    local.get 0
    i32.const 3261
    i32.add
    call $fn_1089
    f32.add
    local.get 0
    i32.const 1028
    i32.add
    i32.const 256
    i32.const 0
    local.get 0
    i32.const 3262
    i32.add
    call $fn_1089
    f32.add
    local.get 0
    i32.const 2052
    i32.add
    i32.const 256
    i32.const 0
    local.get 0
    i32.const 3263
    i32.add
    call $fn_1089
    f32.add
    local.get 0
    i32.const 3076
    i32.add
    local.tee 1
    i32.const 40
    i32.const 0
    local.get 0
    i32.const 3264
    i32.add
    call $fn_1089
    f32.add
    local.get 0
    i32.load
    i32.const 1024
    i32.add
    i32.const 24
    i32.const 1868096
    i32.load
    call_indirect (type 3)
    f32.convert_i32_u
    f32.add
    local.get 1
    i32.const 40
    i32.const 1868096
    i32.load
    call_indirect (type 3)
    f32.convert_i32_u
    f32.add)
  ;; Function 1926
  (func $fn_1926 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 4388
    i32.const 4
    local.get 0
    i32.shl
    i32.const 4388
    i32.add
    local.get 0
    i32.const 0
    i32.le_s
    select
    i64.extend_i32_s
    i32.const 1
    call $via_image_encode_to_bytes_282
    local.tee 1
    if  ;; label = @1
      local.get 1
      i64.const 0
      i64.store offset=3240 align=4
      local.get 1
      local.get 0
      i32.store offset=3236
      local.get 1
      local.get 1
      i32.const 3268
      i32.add
      i32.store
      local.get 1
      i32.const 3248
      i32.add
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      local.get 1
      i32.const 3264
      i32.add
      i32.const 0
      i32.store8
    end
    local.get 1)
  ;; Function 1927
  (func $fn_1927 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    i32.const 280
    i32.const 1
    local.get 0
    i32.load offset=3236
    local.tee 4
    i32.shl
    i32.const 280
    i32.add
    local.get 4
    i32.const 0
    i32.le_s
    select
    local.set 4
    local.get 0
    i32.load8_u offset=3260
    local.set 3
    local.get 1
    local.get 2
    i32.ne
    if  ;; label = @1
      local.get 1
      i32.load8_u offset=3260
      local.set 5
      block  ;; label = @2
        local.get 3
        if  ;; label = @3
          local.get 0
          i32.load
          local.set 3
          local.get 5
          if  ;; label = @4
            local.get 3
            local.get 1
            i32.load
            local.get 2
            i32.load
            local.get 4
            i32.const 1868064
            i32.load
            call_indirect (type 6)
            br 2 (;@2;)
          end
          local.get 4
          i32.const 2
          i32.shl
          local.tee 4
          i32.eqz
          br_if 1 (;@2;)
          local.get 2
          i32.load
          local.get 3
          local.get 4
          memory.copy
          br 1 (;@2;)
        end
        local.get 2
        i32.load
        local.set 3
        local.get 5
        if  ;; label = @3
          local.get 4
          i32.const 2
          i32.shl
          local.tee 4
          i32.eqz
          br_if 1 (;@2;)
          local.get 3
          local.get 1
          i32.load
          local.get 4
          memory.copy
          br 1 (;@2;)
        end
        local.get 4
        i32.const 2
        i32.shl
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.const 0
        local.get 4
        memory.fill
      end
      local.get 1
      i32.load8_u offset=3261
      local.set 4
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=3261
        if  ;; label = @3
          local.get 0
          i32.const 4
          i32.add
          local.set 3
          local.get 4
          if  ;; label = @4
            local.get 3
            local.get 1
            i32.const 4
            i32.add
            local.get 2
            i32.const 4
            i32.add
            i32.const 256
            i32.const 1868064
            i32.load
            call_indirect (type 6)
            br 2 (;@2;)
          end
          local.get 2
          i32.const 4
          i32.add
          local.get 3
          i32.const 1024
          memory.copy
          br 1 (;@2;)
        end
        local.get 2
        i32.const 4
        i32.add
        local.set 3
        local.get 4
        if  ;; label = @3
          local.get 3
          local.get 1
          i32.const 4
          i32.add
          i32.const 1024
          memory.copy
          br 1 (;@2;)
        end
        local.get 3
        i32.const 0
        i32.const 1024
        memory.fill
      end
      local.get 1
      i32.load8_u offset=3262
      local.set 4
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=3262
        if  ;; label = @3
          local.get 0
          i32.const 1028
          i32.add
          local.set 3
          local.get 4
          if  ;; label = @4
            local.get 3
            local.get 1
            i32.const 1028
            i32.add
            local.get 2
            i32.const 1028
            i32.add
            i32.const 256
            i32.const 1868064
            i32.load
            call_indirect (type 6)
            br 2 (;@2;)
          end
          local.get 2
          i32.const 1028
          i32.add
          local.get 3
          i32.const 1024
          memory.copy
          br 1 (;@2;)
        end
        local.get 2
        i32.const 1028
        i32.add
        local.set 3
        local.get 4
        if  ;; label = @3
          local.get 3
          local.get 1
          i32.const 1028
          i32.add
          i32.const 1024
          memory.copy
          br 1 (;@2;)
        end
        local.get 3
        i32.const 0
        i32.const 1024
        memory.fill
      end
      local.get 1
      i32.load8_u offset=3263
      local.set 4
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=3263
        if  ;; label = @3
          local.get 0
          i32.const 2052
          i32.add
          local.set 3
          local.get 4
          if  ;; label = @4
            local.get 3
            local.get 1
            i32.const 2052
            i32.add
            local.get 2
            i32.const 2052
            i32.add
            i32.const 256
            i32.const 1868064
            i32.load
            call_indirect (type 6)
            br 2 (;@2;)
          end
          local.get 2
          i32.const 2052
          i32.add
          local.get 3
          i32.const 1024
          memory.copy
          br 1 (;@2;)
        end
        local.get 2
        i32.const 2052
        i32.add
        local.set 3
        local.get 4
        if  ;; label = @3
          local.get 3
          local.get 1
          i32.const 2052
          i32.add
          i32.const 1024
          memory.copy
          br 1 (;@2;)
        end
        local.get 3
        i32.const 0
        i32.const 1024
        memory.fill
      end
      local.get 1
      i32.load8_u offset=3264
      local.set 4
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=3264
        if  ;; label = @3
          local.get 0
          i32.const 3076
          i32.add
          local.set 3
          local.get 4
          if  ;; label = @4
            local.get 3
            local.get 1
            i32.const 3076
            i32.add
            local.get 2
            i32.const 3076
            i32.add
            i32.const 40
            i32.const 1868064
            i32.load
            call_indirect (type 6)
            br 2 (;@2;)
          end
          local.get 2
          i32.const 3076
          i32.add
          local.get 3
          i32.const 160
          memory.copy
          br 1 (;@2;)
        end
        local.get 2
        i32.const 3076
        i32.add
        local.set 3
        local.get 4
        if  ;; label = @3
          local.get 3
          local.get 1
          i32.const 3076
          i32.add
          i32.const 160
          memory.copy
          br 1 (;@2;)
        end
        local.get 3
        i32.const 0
        i32.const 160
        memory.fill
      end
      local.get 2
      local.get 1
      i32.load8_u offset=3260
      local.get 0
      i32.load8_u offset=3260
      i32.or
      i32.store8 offset=3260
      local.get 2
      local.get 1
      i32.load8_u offset=3261
      local.get 0
      i32.load8_u offset=3261
      i32.or
      i32.store8 offset=3261
      local.get 2
      local.get 1
      i32.load8_u offset=3262
      local.get 0
      i32.load8_u offset=3262
      i32.or
      i32.store8 offset=3262
      local.get 2
      local.get 1
      i32.load8_u offset=3263
      local.get 0
      i32.load8_u offset=3263
      i32.or
      i32.store8 offset=3263
      local.get 2
      local.get 1
      i32.load8_u offset=3264
      local.get 0
      i32.load8_u offset=3264
      i32.or
      i32.store8 offset=3264
      return
    end
    block  ;; label = @1
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.set 1
      local.get 2
      i32.load8_u offset=3260
      if  ;; label = @2
        local.get 1
        local.get 2
        i32.load
        local.get 4
        i32.const 1868068
        i32.load
        call_indirect (type 4)
        br 1 (;@1;)
      end
      local.get 4
      i32.const 2
      i32.shl
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load
      local.get 1
      local.get 4
      memory.copy
    end
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=3261
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 4
      i32.add
      local.set 1
      local.get 2
      i32.load8_u offset=3261
      if  ;; label = @2
        local.get 1
        local.get 2
        i32.const 4
        i32.add
        i32.const 256
        i32.const 1868068
        i32.load
        call_indirect (type 4)
        br 1 (;@1;)
      end
      local.get 2
      i32.const 4
      i32.add
      local.get 1
      i32.const 1024
      memory.copy
    end
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=3262
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 1028
      i32.add
      local.set 1
      local.get 2
      i32.load8_u offset=3262
      if  ;; label = @2
        local.get 1
        local.get 2
        i32.const 1028
        i32.add
        i32.const 256
        i32.const 1868068
        i32.load
        call_indirect (type 4)
        br 1 (;@1;)
      end
      local.get 2
      i32.const 1028
      i32.add
      local.get 1
      i32.const 1024
      memory.copy
    end
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=3263
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 2052
      i32.add
      local.set 1
      local.get 2
      i32.load8_u offset=3263
      if  ;; label = @2
        local.get 1
        local.get 2
        i32.const 2052
        i32.add
        i32.const 256
        i32.const 1868068
        i32.load
        call_indirect (type 4)
        br 1 (;@1;)
      end
      local.get 2
      i32.const 2052
      i32.add
      local.get 1
      i32.const 1024
      memory.copy
    end
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=3264
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 3076
      i32.add
      local.set 1
      local.get 2
      i32.load8_u offset=3264
      if  ;; label = @2
        local.get 1
        local.get 2
        i32.const 3076
        i32.add
        i32.const 40
        i32.const 1868068
        i32.load
        call_indirect (type 4)
        br 1 (;@1;)
      end
      local.get 2
      i32.const 3076
      i32.add
      local.get 1
      i32.const 160
      memory.copy
    end
    local.get 2
    local.get 2
    i32.load8_u offset=3260
    local.get 0
    i32.load8_u offset=3260
    i32.or
    i32.store8 offset=3260
    local.get 2
    local.get 2
    i32.load8_u offset=3261
    local.get 0
    i32.load8_u offset=3261
    i32.or
    i32.store8 offset=3261
    local.get 2
    local.get 2
    i32.load8_u offset=3262
    local.get 0
    i32.load8_u offset=3262
    i32.or
    i32.store8 offset=3262
    local.get 2
    local.get 2
    i32.load8_u offset=3263
    local.get 0
    i32.load8_u offset=3263
    i32.or
    i32.store8 offset=3263
    local.get 2
    local.get 2
    i32.load8_u offset=3264
    local.get 0
    i32.load8_u offset=3264
    i32.or
    i32.store8 offset=3264)
  ;; Function 1928
  ;; Public source: VP8LBitWriterSwap | third_party/externals/libwebp/src/utils/bit_writer_utils.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_1928 (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    i32.const 24
    i32.add
    local.get 0
    i64.load offset=16 align=4
    i64.store
    local.get 2
    local.get 0
    v128.load align=4
    v128.store offset=8 align=8
    local.get 0
    local.get 1
    i64.load offset=16 align=4
    i64.store offset=16 align=4
    local.get 0
    local.get 1
    i64.load offset=8 align=4
    i64.store offset=8 align=4
    local.get 0
    local.get 1
    i64.load align=4
    i64.store align=4
    local.get 1
    local.get 2
    i64.load offset=24
    i64.store offset=16 align=4
    local.get 1
    local.get 2
    i64.load offset=16
    i64.store offset=8 align=4
    local.get 1
    local.get 2
    i64.load offset=8
    i64.store align=4)
  ;; Function 1929
  ;; Public source: VP8LBitWriterInit | third_party/externals/libwebp/src/utils/bit_writer_utils.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  ;; Direct callers in the API: pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_1929 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 0
    i64.const 0
    i64.store offset=16 align=4
    i64.const 1
    local.get 1
    i32.const -1024
    i32.and
    i32.const 1024
    i32.add
    local.tee 2
    call $via_image_encode_to_bytes_282
    local.tee 1
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.const 1
      i32.store offset=20
      i32.const 0
      return
    end
    local.get 0
    i32.load offset=8
    call $free
    local.get 0
    local.get 1
    local.get 2
    i32.add
    i32.store offset=16
    local.get 0
    local.get 1
    i32.store offset=12
    local.get 0
    local.get 1
    i32.store offset=8
    i32.const 1)
  ;; Function 1930
  ;; Public source: VP8IteratorNext | third_party/externals/libwebp/src/enc/iterator_enc.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  ;; Direct callers in the API: pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_1930 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 1
    i32.add
    local.tee 3
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=24
      local.tee 1
      i32.load offset=40
      local.get 3
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        local.get 0
        local.get 0
        i32.load offset=4
        local.tee 4
        i32.const 1
        i32.add
        local.tee 2
        i32.store offset=4
        local.get 0
        local.get 1
        local.get 1
        i32.load offset=52
        i32.const 1
        i32.sub
        local.get 2
        i32.and
        i32.const 5
        i32.shl
        i32.add
        i32.const 88
        i32.add
        i32.store offset=32
        local.get 0
        local.get 1
        i32.load offset=22672
        local.get 2
        local.get 1
        i32.load offset=48
        i32.mul
        i32.const 2
        i32.shl
        i32.add
        i32.store offset=36
        local.get 0
        local.get 1
        i32.load offset=22676
        i32.store offset=40
        local.get 0
        local.get 1
        i32.load offset=22668
        local.get 2
        local.get 3
        i32.mul
        i32.const 2
        i32.shl
        i32.add
        i32.store offset=28
        local.get 0
        local.get 1
        i32.load offset=22680
        i32.store offset=320
        local.get 0
        local.get 1
        i32.load offset=22684
        i32.store offset=324
        local.get 0
        i32.load offset=316
        i32.const 1
        i32.sub
        i32.const -127
        i32.const 127
        local.get 4
        i32.const 0
        i32.ge_s
        select
        local.tee 1
        i32.store8
        local.get 0
        i32.load offset=312
        i32.const 1
        i32.sub
        local.get 1
        i32.store8
        local.get 0
        i32.load offset=308
        i32.const 1
        i32.sub
        local.get 1
        i32.store8
        local.get 0
        i32.load offset=308
        local.tee 1
        i64.const -9114861777597660799
        i64.store align=1
        local.get 1
        i64.const -9114861777597660799
        i64.store offset=8 align=1
        local.get 0
        i32.load offset=312
        i64.const -9114861777597660799
        i64.store align=1
        local.get 0
        i32.load offset=316
        i64.const -9114861777597660799
        i64.store align=1
        local.get 0
        i32.const 0
        i32.store offset=160
        local.get 0
        i32.load offset=304
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.const 0
        i32.store offset=300
        br 1 (;@1;)
      end
      local.get 0
      local.get 0
      i32.load offset=36
      i32.const 4
      i32.add
      i32.store offset=36
      local.get 0
      local.get 0
      i32.load offset=28
      i32.const 4
      i32.add
      i32.store offset=28
      local.get 0
      local.get 0
      i32.load offset=40
      i32.const 4
      i32.add
      i32.store offset=40
      local.get 0
      local.get 0
      i32.load offset=320
      i32.const 16
      i32.add
      i32.store offset=320
      local.get 0
      local.get 0
      i32.load offset=324
      i32.const 16
      i32.add
      i32.store offset=324
    end
    local.get 0
    local.get 0
    i32.load offset=288
    local.tee 0
    i32.const 1
    i32.sub
    i32.store offset=288
    local.get 0
    i32.const 1
    i32.gt_s)
  ;; Function 1931
  ;; Public source: VP8IteratorInit | third_party/externals/libwebp/src/enc/iterator_enc.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  ;; Direct callers in the API: pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_1931 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 1
    local.get 0
    i32.store offset=24
    local.get 1
    local.get 1
    i32.const 447
    i32.add
    i32.const -32
    i32.and
    local.tee 2
    i32.store offset=8
    local.get 1
    local.get 2
    i32.const 1536
    i32.add
    i32.store offset=20
    local.get 1
    local.get 2
    i32.const 1024
    i32.add
    i32.store offset=16
    local.get 1
    local.get 2
    i32.const 512
    i32.add
    i32.store offset=12
    local.get 1
    local.get 0
    i32.load offset=22688
    i32.store offset=280
    local.get 0
    i32.load offset=368
    local.set 3
    local.get 1
    local.get 1
    i32.const 360
    i32.add
    i32.const -32
    i32.and
    local.tee 2
    i32.const 48
    i32.add
    i32.store offset=316
    local.get 1
    local.get 2
    i32.const 32
    i32.add
    i32.store offset=312
    local.get 1
    local.get 2
    i32.store offset=308
    local.get 1
    local.get 3
    i32.store offset=296
    local.get 0
    i32.load offset=22692
    local.set 3
    local.get 1
    local.get 0
    i32.const 88
    i32.add
    i32.store offset=32
    local.get 1
    i64.const 0
    i64.store
    local.get 1
    local.get 3
    i32.store offset=304
    local.get 1
    local.get 0
    i32.load offset=22672
    i32.store offset=36
    local.get 1
    local.get 0
    i32.load offset=22676
    i32.store offset=40
    local.get 1
    local.get 0
    i32.load offset=22668
    i32.store offset=28
    local.get 1
    local.get 0
    i32.load offset=22680
    i32.store offset=320
    local.get 1
    local.get 0
    i32.load offset=22684
    i32.store offset=324
    local.get 2
    i32.const 127
    i32.store8 offset=47
    local.get 1
    i32.load offset=312
    i32.const 1
    i32.sub
    i32.const 127
    i32.store8
    local.get 1
    i32.load offset=308
    i32.const 1
    i32.sub
    i32.const 127
    i32.store8
    local.get 1
    i32.load offset=308
    local.tee 2
    i64.const -9114861777597660799
    i64.store align=1
    local.get 2
    i64.const -9114861777597660799
    i64.store offset=8 align=1
    local.get 1
    i32.load offset=312
    i64.const -9114861777597660799
    i64.store align=1
    local.get 1
    i32.load offset=316
    i64.const -9114861777597660799
    i64.store align=1
    local.get 1
    i32.const 0
    i32.store offset=160
    local.get 1
    i32.load offset=304
    if  ;; label = @1
      local.get 1
      i32.const 0
      i32.store offset=300
    end
    local.get 1
    local.get 0
    i32.load offset=44
    local.get 0
    i32.load offset=40
    i32.mul
    local.tee 0
    i32.store offset=288
    local.get 1
    local.get 0
    i32.store offset=292
    local.get 1
    i32.load offset=24
    local.tee 0
    i32.load offset=40
    i32.const 5
    i32.shl
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=22680
      i32.const 127
      local.get 2
      memory.fill
    end
    local.get 0
    i32.load offset=40
    i32.const 2
    i32.shl
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=22676
      i32.const 0
      local.get 2
      memory.fill
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=22692
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=40
      i32.const 2
      i32.shl
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 0
      local.get 0
      memory.fill
    end
    local.get 1
    i32.const 168
    i32.add
    i32.const 0
    i32.const 96
    memory.fill
    local.get 1
    i32.const 0
    i32.store offset=284)
  ;; Function 1932
  ;; Public source: SkPoint::setNormalize(float, float) | src/core/SkPoint.cpp | match: exact
  (func $fn_1932 (type 61) (param i32 f32 f32) (result i32)
    (local i32 f32 f32 f64 f64 f64)
    local.get 0
    block (result f32)  ;; label = @1
      f32.const 0x0p+0 (;=0;)
      f64.const 0x1p+0 (;=1;)
      local.get 1
      f64.promote_f32
      local.tee 6
      local.get 6
      f64.mul
      local.get 2
      f64.promote_f32
      local.tee 7
      local.get 7
      f64.mul
      f64.add
      f64.sqrt
      f64.div
      local.tee 8
      local.get 6
      f64.mul
      f32.demote_f64
      local.tee 2
      local.get 2
      f32.sub
      local.get 8
      local.get 7
      f64.mul
      f32.demote_f64
      local.tee 5
      f32.mul
      local.tee 1
      local.get 1
      f32.ne
      br_if 0 (;@1;)
      drop
      local.get 2
      f32.const 0x0p+0 (;=0;)
      f32.eq
      if  ;; label = @2
        f32.const 0x0p+0 (;=0;)
        local.get 5
        f32.const 0x0p+0 (;=0;)
        f32.eq
        br_if 1 (;@1;)
        drop
      end
      i32.const 1
      local.set 3
      local.get 2
      local.set 4
      local.get 5
    end
    f32.store offset=4
    local.get 0
    local.get 4
    f32.store
    local.get 3)
  ;; Function 1933
  ;; Public source: VP8LDspInit | third_party/externals/libwebp/src/dsp/lossless.c | match: likely
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_1933 (type 25)
    (local i32)
    i32.const 1827888
    i32.load
    local.tee 0
    i32.const 1827904
    i32.load
    i32.ne
    if  ;; label = @1
      i32.const 1859948
      i32.const 5152
      i32.store
      i32.const 1859944
      i32.const 5152
      i32.store
      i32.const 1859940
      i32.const 5153
      i32.store
      i32.const 1859936
      i32.const 5154
      i32.store
      i32.const 1859932
      i32.const 5155
      i32.store
      i32.const 1859928
      i32.const 5156
      i32.store
      i32.const 1859924
      i32.const 5157
      i32.store
      i32.const 1859920
      i32.const 5158
      i32.store
      i32.const 1859916
      i32.const 5159
      i32.store
      i32.const 1859912
      i32.const 5160
      i32.store
      i32.const 1859908
      i32.const 5161
      i32.store
      i32.const 1859904
      i32.const 5162
      i32.store
      i32.const 1859900
      i32.const 5163
      i32.store
      i32.const 1859896
      i32.const 5164
      i32.store
      i32.const 1859892
      i32.const 5165
      i32.store
      i32.const 1859888
      i32.const 5152
      i32.store
      i32.const 1859884
      i32.const 5166
      i32.store
      i32.const 1859880
      i32.const 5166
      i32.store
      i32.const 1859876
      i32.const 5167
      i32.store
      i32.const 1859872
      i32.const 5168
      i32.store
      i32.const 1859868
      i32.const 5169
      i32.store
      i32.const 1859864
      i32.const 5170
      i32.store
      i32.const 1859860
      i32.const 5171
      i32.store
      i32.const 1859856
      i32.const 5172
      i32.store
      i32.const 1859852
      i32.const 5173
      i32.store
      i32.const 1859848
      i32.const 5174
      i32.store
      i32.const 1859844
      i32.const 5175
      i32.store
      i32.const 1859840
      i32.const 5176
      i32.store
      i32.const 1859836
      i32.const 5177
      i32.store
      i32.const 1859832
      i32.const 5178
      i32.store
      i32.const 1859828
      i32.const 5179
      i32.store
      i32.const 1859824
      i32.const 5166
      i32.store
      i32.const 1860012
      i32.const 5166
      i32.store
      i32.const 1860008
      i32.const 5166
      i32.store
      i32.const 1860004
      i32.const 5167
      i32.store
      i32.const 1860000
      i32.const 5168
      i32.store
      i32.const 1859996
      i32.const 5169
      i32.store
      i32.const 1859992
      i32.const 5170
      i32.store
      i32.const 1859988
      i32.const 5171
      i32.store
      i32.const 1859984
      i32.const 5172
      i32.store
      i32.const 1859980
      i32.const 5173
      i32.store
      i32.const 1859976
      i32.const 5174
      i32.store
      i32.const 1859972
      i32.const 5175
      i32.store
      i32.const 1859968
      i32.const 5176
      i32.store
      i32.const 1859964
      i32.const 5177
      i32.store
      i32.const 1859960
      i32.const 5178
      i32.store
      i32.const 1859956
      i32.const 5179
      i32.store
      i32.const 1859952
      i32.const 5166
      i32.store
      i32.const 1859800
      i32.const 5180
      i32.store
      i32.const 1860016
      i32.const 5181
      i32.store
      i32.const 1859808
      i32.const 5182
      i32.store
      i32.const 1859804
      i32.const 5183
      i32.store
      i32.const 1859812
      i32.const 5184
      i32.store
      i32.const 1859816
      i32.const 5185
      i32.store
      i32.const 1859820
      i32.const 5186
      i32.store
      i32.const 1860020
      i32.const 5187
      i32.store
      i32.const 1859796
      i32.const 5188
      i32.store
      i32.const 1827904
      local.get 0
      i32.store
    end)
  ;; Function 1934
  ;; Public source: SkRectPriv::ClosestDisjointEdge(SkIRect const&, SkIRect const&) | src/core/SkRect.cpp | match: exact
  (func $fn_1934 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i64 i64)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=8
        local.tee 3
        i64.extend_i32_s
        local.get 1
        i32.load
        local.tee 5
        i64.extend_i32_s
        i64.sub
        local.tee 9
        i64.const 0
        i64.le_s
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=12
        local.tee 4
        i64.extend_i32_s
        local.get 1
        i32.load offset=4
        local.tee 1
        i64.extend_i32_s
        i64.sub
        local.tee 10
        i64.const 0
        i64.le_s
        br_if 0 (;@2;)
        local.get 9
        local.get 10
        i64.or
        i64.const 2147483647
        i64.gt_u
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=8
        local.tee 7
        i64.extend_i32_s
        local.get 2
        i32.load
        local.tee 6
        i64.extend_i32_s
        i64.sub
        local.tee 9
        i64.const 0
        i64.le_s
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=12
        local.tee 8
        i64.extend_i32_s
        local.get 2
        i32.load offset=4
        local.tee 2
        i64.extend_i32_s
        i64.sub
        local.tee 10
        i64.const 0
        i64.le_s
        br_if 0 (;@2;)
        local.get 9
        local.get 10
        i64.or
        i64.const 2147483648
        i64.lt_u
        br_if 1 (;@1;)
      end
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      return
    end
    block  ;; label = @1
      local.get 3
      local.get 6
      i32.le_s
      if  ;; label = @2
        local.get 3
        i32.const 1
        i32.sub
        local.set 5
        br 1 (;@1;)
      end
      local.get 5
      local.get 7
      i32.ge_s
      if  ;; label = @2
        local.get 5
        i32.const 1
        i32.add
        local.set 3
        br 1 (;@1;)
      end
      local.get 7
      local.get 3
      local.get 3
      local.get 7
      i32.gt_s
      select
      local.tee 3
      local.get 6
      local.get 3
      local.get 6
      i32.gt_s
      select
      local.set 3
      local.get 6
      local.get 5
      local.get 5
      local.get 6
      i32.lt_s
      select
      local.set 5
    end
    block  ;; label = @1
      local.get 2
      local.get 4
      i32.ge_s
      if  ;; label = @2
        local.get 4
        i32.const 1
        i32.sub
        local.set 1
        br 1 (;@1;)
      end
      local.get 1
      local.get 8
      i32.ge_s
      if  ;; label = @2
        local.get 1
        i32.const 1
        i32.add
        local.set 4
        br 1 (;@1;)
      end
      local.get 8
      local.get 4
      local.get 4
      local.get 8
      i32.gt_s
      select
      local.tee 4
      local.get 2
      local.get 2
      local.get 4
      i32.lt_s
      select
      local.set 4
      local.get 2
      local.get 1
      local.get 1
      local.get 2
      i32.lt_s
      select
      local.set 1
    end
    local.get 0
    local.get 4
    i32.store offset=12
    local.get 0
    local.get 3
    i32.store offset=8
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    local.get 5
    i32.store)
  ;; Function 1935
  ;; Public source: emit_restart | third_party/externals/libjpeg-turbo/src/jcarith.c (shared by several files) | match: exact
  (func $fn_1935 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=364
    local.set 4
    local.get 0
    call $fn_4545
    local.get 0
    i32.load offset=24
    local.tee 2
    local.get 2
    i32.load
    local.tee 3
    i32.const 1
    i32.add
    i32.store
    local.get 3
    i32.const 255
    i32.store8
    local.get 2
    local.get 2
    i32.load offset=4
    i32.const 1
    i32.sub
    local.tee 3
    i32.store offset=4
    block  ;; label = @1
      local.get 3
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      i32.load offset=12
      call_indirect (type 1)
      br_if 0 (;@1;)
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
    local.tee 3
    i32.const 1
    i32.add
    i32.store
    local.get 3
    local.get 1
    i32.const 48
    i32.sub
    i32.store8
    local.get 2
    local.get 2
    i32.load offset=4
    i32.const 1
    i32.sub
    local.tee 1
    i32.store offset=4
    block  ;; label = @1
      local.get 1
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      i32.load offset=12
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 1
      i32.const 24
      i32.store offset=20
      local.get 0
      local.get 1
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=244
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 4
      i32.const 144
      i32.add
      local.set 6
      local.get 4
      i32.const 56
      i32.add
      local.set 7
      local.get 4
      i32.const 40
      i32.add
      local.set 8
      local.get 4
      i32.const 80
      i32.add
      local.set 9
      local.get 0
      i32.const 248
      i32.add
      local.set 10
      i32.const 0
      local.set 1
      loop  ;; label = @2
        local.get 10
        local.get 1
        i32.const 2
        i32.shl
        local.tee 3
        i32.add
        i32.load
        local.set 5
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=228
              if  ;; label = @6
                local.get 0
                i32.load offset=316
                br_if 1 (;@5;)
                local.get 0
                i32.load offset=324
                br_if 1 (;@5;)
              end
              local.get 9
              local.get 5
              i32.load offset=20
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.tee 2
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store align=1
              local.get 2
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=48 align=1
              local.get 2
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=32 align=1
              local.get 2
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=16 align=1
              local.get 3
              local.get 8
              i32.add
              i32.const 0
              i32.store
              local.get 3
              local.get 7
              i32.add
              i32.const 0
              i32.store
              local.get 0
              i32.load offset=228
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 0
            i32.load offset=320
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 6
          local.get 5
          i32.load offset=24
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.const 0
          i32.const 256
          memory.fill
        end
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 0
        i32.load offset=244
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 4
    i64.const -4294967285
    i64.store offset=32 align=4
    local.get 4
    v128.const i32x4 0x00000000 0x00010000 0x00000000 0x00000000
    v128.store offset=16 align=4)
  ;; Function 1936
  ;; Public source: jpeg_gen_optimal_table | third_party/externals/libjpeg-turbo/src/jchuff.c | match: close
  (func $fn_1936 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 3312
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 3280
    i32.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store
    local.get 3
    i32.const 3296
    i32.add
    i32.const 0
    i32.store8
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=3264
    local.get 3
    i32.const 2080
    i32.add
    i32.const 0
    i32.const 1028
    memory.fill
    local.get 3
    i32.const 255
    i32.const 1028
    memory.fill
    local.get 2
    i32.const 1
    i32.store offset=1024
    loop  ;; label = @1
      local.get 2
      local.get 4
      i32.const 2
      i32.shl
      i32.add
      i32.load
      local.tee 6
      if  ;; label = @2
        local.get 7
        i32.const 2
        i32.shl
        local.tee 5
        local.get 3
        i32.const 1040
        i32.add
        i32.add
        local.get 4
        i32.store
        local.get 2
        local.get 5
        i32.add
        local.get 6
        i32.store
        local.get 7
        i32.const 1
        i32.add
        local.set 7
      end
      block  ;; label = @2
        local.get 4
        i32.const 256
        i32.eq
        if  ;; label = @3
          i32.const 0
          local.set 6
          i32.const 0
          local.set 13
          i32.const 0
          local.set 5
          i32.const 0
          local.set 4
          local.get 7
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          i32.const -1
          local.set 11
          i32.const 1000000000
          local.set 14
          i32.const 1000000000
          local.set 8
          loop  ;; label = @4
            i32.const -1
            local.set 10
            loop  ;; label = @5
              local.get 14
              local.get 2
              local.get 9
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.tee 5
              i32.ge_s
              if  ;; label = @6
                local.get 5
                local.get 8
                local.get 5
                local.get 8
                i32.gt_s
                local.tee 4
                select
                local.set 14
                local.get 5
                local.get 8
                local.get 5
                local.get 8
                i32.lt_s
                select
                local.set 8
                local.get 9
                local.get 10
                local.get 4
                select
                local.set 11
                local.get 10
                local.get 9
                local.get 4
                select
                local.set 10
              end
              local.get 9
              i32.const 1
              i32.add
              local.tee 9
              local.get 7
              i32.ne
              br_if 0 (;@5;)
              i32.const 0
              local.set 4
              local.get 11
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 3
                  i32.const 2080
                  i32.add
                  local.get 4
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.tee 5
                  i32.const 33
                  i32.ge_s
                  if  ;; label = @8
                    local.get 0
                    i32.load
                    local.tee 2
                    i32.const 39
                    i32.store offset=20
                    local.get 0
                    local.get 2
                    i32.load
                    call_indirect (type 0)
                  end
                  local.get 3
                  i32.const 3264
                  i32.add
                  local.get 5
                  i32.add
                  local.tee 2
                  local.get 2
                  i32.load8_u
                  i32.const 1
                  i32.add
                  i32.store8
                  local.get 4
                  i32.const 1
                  i32.add
                  local.tee 4
                  local.get 7
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 3
                i32.load8_u offset=3281
                local.set 8
                local.get 3
                i32.load8_u offset=3280
                local.set 11
                local.get 3
                i32.load8_u offset=3279
                local.set 9
                local.get 3
                i32.load8_u offset=3278
                local.set 10
                local.get 3
                i32.load8_u offset=3277
                local.set 14
                local.get 3
                i32.load8_u offset=3276
                local.set 6
                local.get 3
                i32.load8_u offset=3275
                local.set 16
                local.get 3
                i32.load8_u offset=3274
                local.set 17
                local.get 3
                i32.load8_u offset=3273
                local.set 18
                local.get 3
                i32.load8_u offset=3272
                local.set 19
                local.get 3
                i32.load8_u offset=3271
                local.set 20
                local.get 3
                i32.load8_u offset=3270
                local.set 21
                local.get 3
                i32.load8_u offset=3269
                local.set 12
                local.get 3
                i32.load8_u offset=3268
                local.set 15
                local.get 3
                i32.load8_u offset=3267
                local.set 13
                local.get 3
                i32.load8_u offset=3266
                local.set 5
                local.get 3
                i32.load8_u offset=3265
                local.set 4
                br 4 (;@2;)
              end
              local.get 2
              local.get 10
              i32.const 2
              i32.shl
              local.tee 5
              i32.add
              local.tee 4
              local.get 4
              i32.load
              local.get 2
              local.get 11
              i32.const 2
              i32.shl
              local.tee 6
              i32.add
              local.tee 4
              i32.load
              i32.add
              i32.store
              local.get 4
              i32.const 1000000001
              i32.store
              local.get 3
              i32.const 2080
              i32.add
              local.get 5
              i32.add
              local.tee 4
              local.get 4
              i32.load
              i32.const 1
              i32.add
              i32.store
              local.get 3
              local.get 5
              i32.add
              local.tee 8
              i32.load
              local.tee 4
              i32.const 0
              i32.ge_s
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 4
                  i32.const 2
                  i32.shl
                  local.tee 5
                  local.get 3
                  i32.const 2080
                  i32.add
                  i32.add
                  local.tee 4
                  local.get 4
                  i32.load
                  i32.const 1
                  i32.add
                  i32.store
                  local.get 3
                  local.get 5
                  i32.add
                  local.tee 8
                  i32.load
                  local.tee 4
                  i32.const 0
                  i32.ge_s
                  br_if 0 (;@7;)
                end
              end
              local.get 8
              local.get 11
              i32.store
              local.get 3
              i32.const 2080
              i32.add
              local.get 6
              i32.add
              local.tee 4
              local.get 4
              i32.load
              i32.const 1
              i32.add
              i32.store
              i32.const 0
              local.set 9
              i32.const -1
              local.set 11
              i32.const 1000000000
              local.set 14
              i32.const 1000000000
              local.set 8
              i32.const -1
              local.set 10
              local.get 3
              local.get 6
              i32.add
              i32.load
              local.tee 4
              i32.const 0
              i32.lt_s
              br_if 0 (;@5;)
            end
            loop  ;; label = @5
              local.get 4
              i32.const 2
              i32.shl
              local.tee 5
              local.get 3
              i32.const 2080
              i32.add
              i32.add
              local.tee 4
              local.get 4
              i32.load
              i32.const 1
              i32.add
              i32.store
              local.get 3
              local.get 5
              i32.add
              i32.load
              local.tee 4
              i32.const 0
              i32.ge_s
              br_if 0 (;@5;)
            end
            br 0 (;@4;)
          end
          unreachable
        end
        local.get 2
        local.get 4
        i32.const 1
        i32.or
        local.tee 13
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 6
        if  ;; label = @3
          local.get 7
          i32.const 2
          i32.shl
          local.tee 5
          local.get 3
          i32.const 1040
          i32.add
          i32.add
          local.get 13
          i32.store
          local.get 2
          local.get 5
          i32.add
          local.get 6
          i32.store
          local.get 7
          i32.const 1
          i32.add
          local.set 7
        end
        local.get 4
        i32.const 2
        i32.add
        local.set 4
        br 1 (;@1;)
      end
    end
    local.get 3
    i32.const 0
    i32.store offset=3124
    local.get 3
    local.get 4
    i32.store offset=3128
    local.get 3
    local.get 4
    local.get 5
    i32.add
    local.tee 0
    i32.store offset=3132
    local.get 3
    local.get 0
    local.get 13
    i32.add
    local.tee 0
    i32.store offset=3136
    local.get 3
    local.get 0
    local.get 15
    i32.add
    local.tee 0
    i32.store offset=3140
    local.get 3
    local.get 0
    local.get 12
    i32.add
    local.tee 0
    i32.store offset=3144
    local.get 3
    local.get 0
    local.get 21
    i32.add
    local.tee 0
    i32.store offset=3148
    local.get 3
    local.get 0
    local.get 20
    i32.add
    local.tee 0
    i32.store offset=3152
    local.get 3
    local.get 0
    local.get 19
    i32.add
    local.tee 0
    i32.store offset=3156
    local.get 3
    local.get 0
    local.get 18
    i32.add
    local.tee 0
    i32.store offset=3160
    local.get 3
    local.get 0
    local.get 17
    i32.add
    local.tee 0
    i32.store offset=3164
    local.get 3
    local.get 0
    local.get 16
    i32.add
    local.tee 0
    i32.store offset=3168
    local.get 3
    local.get 0
    local.get 6
    i32.add
    local.tee 0
    i32.store offset=3172
    local.get 3
    local.get 0
    local.get 14
    i32.add
    local.tee 0
    i32.store offset=3176
    local.get 3
    local.get 0
    local.get 10
    i32.add
    local.tee 0
    i32.store offset=3180
    local.get 3
    local.get 0
    local.get 9
    i32.add
    local.tee 0
    i32.store offset=3184
    local.get 3
    local.get 0
    local.get 11
    i32.add
    local.tee 0
    i32.store offset=3188
    local.get 3
    local.get 0
    local.get 8
    i32.add
    local.tee 0
    i32.store offset=3192
    local.get 3
    local.get 0
    local.get 3
    i32.load8_u offset=3282
    i32.add
    local.tee 0
    i32.store offset=3196
    local.get 3
    local.get 0
    local.get 3
    i32.load8_u offset=3283
    i32.add
    local.tee 0
    i32.store offset=3200
    local.get 3
    local.get 0
    local.get 3
    i32.load8_u offset=3284
    i32.add
    local.tee 0
    i32.store offset=3204
    local.get 3
    local.get 0
    local.get 3
    i32.load8_u offset=3285
    i32.add
    local.tee 0
    i32.store offset=3208
    local.get 3
    local.get 0
    local.get 3
    i32.load8_u offset=3286
    i32.add
    local.tee 0
    i32.store offset=3212
    local.get 3
    local.get 0
    local.get 3
    i32.load8_u offset=3287
    i32.add
    local.tee 0
    i32.store offset=3216
    local.get 3
    local.get 0
    local.get 3
    i32.load8_u offset=3288
    i32.add
    local.tee 0
    i32.store offset=3220
    local.get 3
    local.get 0
    local.get 3
    i32.load8_u offset=3289
    i32.add
    local.tee 0
    i32.store offset=3224
    local.get 3
    local.get 0
    local.get 3
    i32.load8_u offset=3290
    i32.add
    local.tee 0
    i32.store offset=3228
    local.get 3
    local.get 0
    local.get 3
    i32.load8_u offset=3291
    i32.add
    local.tee 0
    i32.store offset=3232
    local.get 3
    local.get 0
    local.get 3
    i32.load8_u offset=3292
    i32.add
    local.tee 0
    i32.store offset=3236
    local.get 3
    local.get 0
    local.get 3
    i32.load8_u offset=3293
    i32.add
    local.tee 0
    i32.store offset=3240
    local.get 3
    local.get 0
    local.get 3
    i32.load8_u offset=3294
    i32.add
    local.tee 0
    i32.store offset=3244
    local.get 3
    local.get 0
    local.get 3
    i32.load8_u offset=3295
    i32.add
    i32.store offset=3248
    i32.const 32
    local.set 6
    loop  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.const 3264
        i32.add
        local.get 6
        i32.add
        local.tee 12
        i32.load8_u
        local.tee 9
        i32.eqz
        if  ;; label = @3
          local.get 6
          i32.const 1
          i32.sub
          local.set 0
          br 1 (;@2;)
        end
        local.get 6
        i32.const 2
        i32.sub
        local.set 2
        local.get 6
        i32.const 1
        i32.sub
        local.tee 0
        local.get 3
        i32.const 3264
        i32.add
        i32.add
        local.set 15
        loop  ;; label = @3
          local.get 2
          local.set 4
          loop  ;; label = @4
            local.get 4
            local.tee 5
            i32.const 1
            i32.sub
            local.set 4
            local.get 5
            local.get 3
            i32.const 3264
            i32.add
            i32.add
            local.tee 13
            i32.load8_u
            i32.eqz
            br_if 0 (;@4;)
          end
          local.get 12
          local.get 9
          i32.const 2
          i32.sub
          i32.store8
          local.get 15
          local.get 15
          i32.load8_u
          i32.const 1
          i32.add
          i32.store8
          local.get 3
          local.get 5
          i32.add
          i32.const 3265
          i32.add
          local.tee 4
          local.get 4
          i32.load8_u
          i32.const 2
          i32.add
          i32.store8
          local.get 13
          local.get 13
          i32.load8_u
          i32.const 1
          i32.sub
          i32.store8
          local.get 12
          i32.load8_u
          local.tee 9
          br_if 0 (;@3;)
        end
      end
      local.get 6
      i32.const 17
      i32.gt_u
      local.get 0
      local.set 6
      br_if 0 (;@1;)
    end
    i32.const 16
    local.set 4
    loop  ;; label = @1
      local.get 3
      i32.const 3264
      i32.add
      local.get 4
      i32.add
      local.set 2
      local.get 4
      i32.const 1
      i32.sub
      local.set 4
      local.get 2
      i32.load8_u
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
    end
    local.get 2
    local.get 0
    i32.const 1
    i32.sub
    i32.store8
    local.get 1
    local.get 3
    i32.const 3280
    i32.add
    i32.load8_u
    i32.store8 offset=16
    local.get 1
    local.get 3
    v128.load offset=3264
    v128.store align=4
    block  ;; label = @1
      local.get 7
      i32.const 2
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      i32.const 17
      i32.add
      local.set 12
      local.get 7
      i32.const 1
      i32.sub
      local.tee 0
      i32.const 1
      i32.and
      i32.const 0
      local.set 4
      local.get 7
      i32.const 2
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.const -2
        i32.and
        local.set 13
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 12
          local.get 3
          i32.const 3120
          i32.add
          local.tee 10
          local.get 4
          i32.const 2
          i32.shl
          local.tee 6
          local.get 3
          i32.const 2080
          i32.add
          local.tee 7
          i32.add
          i32.load
          i32.const 2
          i32.shl
          i32.add
          local.tee 5
          i32.load
          local.tee 0
          i32.add
          local.get 3
          i32.const 1040
          i32.add
          local.get 6
          i32.add
          i32.load
          i32.store8
          local.get 5
          local.get 0
          i32.const 1
          i32.add
          i32.store
          local.get 12
          local.get 7
          local.get 6
          i32.const 4
          i32.or
          local.tee 6
          i32.add
          i32.load
          i32.const 2
          i32.shl
          local.get 10
          i32.add
          local.tee 5
          i32.load
          local.tee 0
          i32.add
          local.get 3
          i32.const 1040
          i32.add
          local.get 6
          i32.add
          i32.load
          i32.store8
          local.get 5
          local.get 0
          i32.const 1
          i32.add
          i32.store
          local.get 4
          i32.const 2
          i32.add
          local.set 4
          local.get 2
          i32.const 2
          i32.add
          local.tee 2
          local.get 13
          i32.ne
          br_if 0 (;@3;)
        end
      end
      i32.eqz
      br_if 0 (;@1;)
      local.get 12
      local.get 3
      i32.const 3120
      i32.add
      local.get 4
      i32.const 2
      i32.shl
      local.tee 4
      local.get 3
      i32.const 2080
      i32.add
      i32.add
      i32.load
      i32.const 2
      i32.shl
      i32.add
      local.tee 2
      i32.load
      local.tee 0
      i32.add
      local.get 3
      i32.const 1040
      i32.add
      local.get 4
      i32.add
      i32.load
      i32.store8
      local.get 2
      local.get 0
      i32.const 1
      i32.add
      i32.store
    end
    local.get 1
    i32.const 0
    i32.store offset=276
    local.get 3
    i32.const 3312
    i32.add
    global.set 0)
  ;; Function 1937
  (func $fn_1937 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 1312
    i32.sub
    local.tee 6
    global.set 0
    local.get 2
    i32.const 4
    i32.ge_u
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 4
      local.get 2
      i32.store offset=24
      local.get 4
      i32.const 50
      i32.store offset=20
      local.get 0
      local.get 0
      i32.load
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    i32.const 88
    i32.const 104
    local.get 1
    select
    i32.add
    local.get 2
    i32.const 2
    i32.shl
    i32.add
    i32.load
    local.tee 7
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 4
      local.get 2
      i32.store offset=24
      local.get 4
      i32.const 50
      i32.store offset=20
      local.get 0
      local.get 0
      i32.load
      i32.load
      call_indirect (type 0)
    end
    local.get 3
    i32.load
    local.tee 9
    i32.eqz
    if  ;; label = @1
      local.get 3
      local.get 0
      i32.const 1
      i32.const 1280
      local.get 0
      i32.load offset=4
      i32.load
      call_indirect (type 5)
      local.tee 9
      i32.store
    end
    block  ;; label = @1
      local.get 7
      i32.load8_u offset=1
      local.tee 2
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 2
        br 1 (;@1;)
      end
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const 1040
      i32.add
      i32.const 1
      local.get 2
      memory.fill
    end
    local.get 2
    local.get 7
    i32.load8_u offset=2
    local.tee 4
    i32.add
    local.tee 3
    i32.const 257
    i32.ge_u
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 5
      i32.const 8
      i32.store offset=20
      local.get 0
      local.get 5
      i32.load
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 4
      i32.eqz
      if  ;; label = @2
        local.get 2
        local.set 3
        br 1 (;@1;)
      end
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const 1040
      i32.add
      local.get 2
      i32.add
      i32.const 2
      local.get 4
      memory.fill
    end
    local.get 3
    local.get 7
    i32.load8_u offset=3
    local.tee 4
    i32.add
    local.tee 2
    i32.const 257
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 5
      i32.const 8
      i32.store offset=20
      local.get 0
      local.get 5
      i32.load
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 4
      i32.eqz
      if  ;; label = @2
        local.get 3
        local.set 2
        br 1 (;@1;)
      end
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const 1040
      i32.add
      local.get 3
      i32.add
      i32.const 3
      local.get 4
      memory.fill
    end
    local.get 2
    local.get 7
    i32.load8_u offset=4
    local.tee 4
    i32.add
    local.tee 3
    i32.const 257
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 5
      i32.const 8
      i32.store offset=20
      local.get 0
      local.get 5
      i32.load
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 4
      i32.eqz
      if  ;; label = @2
        local.get 2
        local.set 3
        br 1 (;@1;)
      end
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const 1040
      i32.add
      local.get 2
      i32.add
      i32.const 4
      local.get 4
      memory.fill
    end
    local.get 3
    local.get 7
    i32.load8_u offset=5
    local.tee 4
    i32.add
    local.tee 2
    i32.const 257
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 5
      i32.const 8
      i32.store offset=20
      local.get 0
      local.get 5
      i32.load
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 4
      i32.eqz
      if  ;; label = @2
        local.get 3
        local.set 2
        br 1 (;@1;)
      end
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const 1040
      i32.add
      local.get 3
      i32.add
      i32.const 5
      local.get 4
      memory.fill
    end
    local.get 2
    local.get 7
    i32.load8_u offset=6
    local.tee 4
    i32.add
    local.tee 3
    i32.const 257
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 5
      i32.const 8
      i32.store offset=20
      local.get 0
      local.get 5
      i32.load
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 4
      i32.eqz
      if  ;; label = @2
        local.get 2
        local.set 3
        br 1 (;@1;)
      end
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const 1040
      i32.add
      local.get 2
      i32.add
      i32.const 6
      local.get 4
      memory.fill
    end
    local.get 3
    local.get 7
    i32.load8_u offset=7
    local.tee 4
    i32.add
    local.tee 2
    i32.const 257
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 5
      i32.const 8
      i32.store offset=20
      local.get 0
      local.get 5
      i32.load
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 4
      i32.eqz
      if  ;; label = @2
        local.get 3
        local.set 2
        br 1 (;@1;)
      end
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const 1040
      i32.add
      local.get 3
      i32.add
      i32.const 7
      local.get 4
      memory.fill
    end
    local.get 2
    local.get 7
    i32.load8_u offset=8
    local.tee 4
    i32.add
    local.tee 3
    i32.const 257
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 5
      i32.const 8
      i32.store offset=20
      local.get 0
      local.get 5
      i32.load
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 4
      i32.eqz
      if  ;; label = @2
        local.get 2
        local.set 3
        br 1 (;@1;)
      end
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const 1040
      i32.add
      local.get 2
      i32.add
      i32.const 8
      local.get 4
      memory.fill
    end
    local.get 3
    local.get 7
    i32.load8_u offset=9
    local.tee 4
    i32.add
    local.tee 2
    i32.const 257
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 5
      i32.const 8
      i32.store offset=20
      local.get 0
      local.get 5
      i32.load
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 4
      i32.eqz
      if  ;; label = @2
        local.get 3
        local.set 2
        br 1 (;@1;)
      end
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const 1040
      i32.add
      local.get 3
      i32.add
      i32.const 9
      local.get 4
      memory.fill
    end
    local.get 2
    local.get 7
    i32.load8_u offset=10
    local.tee 4
    i32.add
    local.tee 3
    i32.const 257
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 5
      i32.const 8
      i32.store offset=20
      local.get 0
      local.get 5
      i32.load
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 4
      i32.eqz
      if  ;; label = @2
        local.get 2
        local.set 3
        br 1 (;@1;)
      end
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const 1040
      i32.add
      local.get 2
      i32.add
      i32.const 10
      local.get 4
      memory.fill
    end
    local.get 3
    local.get 7
    i32.load8_u offset=11
    local.tee 4
    i32.add
    local.tee 2
    i32.const 257
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 5
      i32.const 8
      i32.store offset=20
      local.get 0
      local.get 5
      i32.load
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 4
      i32.eqz
      if  ;; label = @2
        local.get 3
        local.set 2
        br 1 (;@1;)
      end
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const 1040
      i32.add
      local.get 3
      i32.add
      i32.const 11
      local.get 4
      memory.fill
    end
    local.get 2
    local.get 7
    i32.load8_u offset=12
    local.tee 4
    i32.add
    local.tee 3
    i32.const 257
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 5
      i32.const 8
      i32.store offset=20
      local.get 0
      local.get 5
      i32.load
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 4
      i32.eqz
      if  ;; label = @2
        local.get 2
        local.set 3
        br 1 (;@1;)
      end
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const 1040
      i32.add
      local.get 2
      i32.add
      i32.const 12
      local.get 4
      memory.fill
    end
    local.get 3
    local.get 7
    i32.load8_u offset=13
    local.tee 4
    i32.add
    local.tee 2
    i32.const 257
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 5
      i32.const 8
      i32.store offset=20
      local.get 0
      local.get 5
      i32.load
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 4
      i32.eqz
      if  ;; label = @2
        local.get 3
        local.set 2
        br 1 (;@1;)
      end
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const 1040
      i32.add
      local.get 3
      i32.add
      i32.const 13
      local.get 4
      memory.fill
    end
    local.get 2
    local.get 7
    i32.load8_u offset=14
    local.tee 4
    i32.add
    local.tee 3
    i32.const 257
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 5
      i32.const 8
      i32.store offset=20
      local.get 0
      local.get 5
      i32.load
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 4
      i32.eqz
      if  ;; label = @2
        local.get 2
        local.set 3
        br 1 (;@1;)
      end
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const 1040
      i32.add
      local.get 2
      i32.add
      i32.const 14
      local.get 4
      memory.fill
    end
    local.get 3
    local.get 7
    i32.load8_u offset=15
    local.tee 4
    i32.add
    local.tee 2
    i32.const 257
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 5
      i32.const 8
      i32.store offset=20
      local.get 0
      local.get 5
      i32.load
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 4
      i32.eqz
      if  ;; label = @2
        local.get 3
        local.set 2
        br 1 (;@1;)
      end
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const 1040
      i32.add
      local.get 3
      i32.add
      i32.const 15
      local.get 4
      memory.fill
    end
    local.get 2
    local.get 7
    i32.load8_u offset=16
    local.tee 3
    i32.add
    local.tee 4
    i32.const 257
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 5
      i32.const 8
      i32.store offset=20
      local.get 0
      local.get 5
      i32.load
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 3
      i32.eqz
      if  ;; label = @2
        local.get 2
        local.set 4
        br 1 (;@1;)
      end
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const 1040
      i32.add
      local.get 2
      i32.add
      i32.const 16
      local.get 3
      memory.fill
    end
    i32.const 0
    local.set 2
    local.get 6
    i32.const 1040
    i32.add
    local.get 4
    i32.add
    i32.const 0
    i32.store8
    local.get 6
    i32.load8_u offset=1040
    local.tee 8
    if  ;; label = @1
      local.get 8
      i32.extend8_s
      local.set 5
      i32.const 0
      local.set 3
      loop  ;; label = @2
        local.get 8
        i32.extend8_s
        local.get 5
        i32.eq
        if  ;; label = @3
          loop  ;; label = @4
            local.get 6
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            local.get 2
            i32.store
            local.get 2
            i32.const 1
            i32.add
            local.set 2
            local.get 5
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 6
            i32.const 1040
            i32.add
            i32.add
            i32.load8_s
            local.tee 8
            i32.eq
            br_if 0 (;@4;)
          end
        end
        i32.const 1
        local.get 5
        i32.shl
        local.get 2
        i32.le_s
        if  ;; label = @3
          local.get 0
          i32.load
          local.tee 10
          i32.const 8
          i32.store offset=20
          local.get 0
          local.get 10
          i32.load
          call_indirect (type 0)
        end
        local.get 5
        i32.const 1
        i32.add
        local.set 5
        local.get 2
        i32.const 1
        i32.shl
        local.set 2
        local.get 8
        i32.const 255
        i32.and
        br_if 0 (;@2;)
      end
    end
    local.get 9
    i32.const 0
    i32.const 1280
    memory.fill
    local.get 1
    if (result i32)  ;; label = @1
      i32.const 16
      i32.const 15
      local.get 0
      i32.load offset=332
      i32.load offset=20
      select
    else
      i32.const 255
    end
    local.set 3
    local.get 4
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 9
      i32.const 1024
      i32.add
      local.set 5
      local.get 7
      i32.const 17
      i32.add
      local.set 7
      i32.const 0
      local.set 2
      loop  ;; label = @2
        block  ;; label = @3
          local.get 2
          local.get 7
          i32.add
          i32.load8_u
          local.tee 1
          local.get 3
          i32.le_u
          if  ;; label = @4
            local.get 1
            local.get 5
            i32.add
            i32.load8_u
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 0
          i32.load
          local.tee 8
          i32.const 8
          i32.store offset=20
          local.get 0
          local.get 8
          i32.load
          call_indirect (type 0)
        end
        local.get 9
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.get 6
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.load
        i32.store
        local.get 1
        local.get 5
        i32.add
        local.get 6
        i32.const 1040
        i32.add
        local.get 2
        i32.add
        i32.load8_u
        i32.store8
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 6
    i32.const 1312
    i32.add
    global.set 0)
  ;; Function 1938
  ;; Public source: emit_dqt | third_party/externals/libjpeg-turbo/src/jcmarker.c | match: exact
  (func $fn_1938 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    i32.load offset=72
    local.tee 4
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 2
      local.get 1
      i32.store offset=24
      local.get 2
      i32.const 52
      i32.store offset=20
      local.get 0
      local.get 0
      i32.load
      i32.load
      call_indirect (type 0)
    end
    local.get 4
    v128.load64_zero align=2
    local.get 4
    v128.load64_zero offset=8 align=2
    v128.or
    local.get 4
    v128.load64_zero offset=16 align=2
    v128.or
    local.get 4
    v128.load64_zero offset=24 align=2
    v128.or
    local.get 4
    v128.load64_zero offset=32 align=2
    v128.or
    local.get 4
    v128.load64_zero offset=40 align=2
    v128.or
    local.get 4
    v128.load64_zero offset=48 align=2
    v128.or
    local.get 4
    v128.load64_zero offset=56 align=2
    v128.or
    local.get 4
    v128.load64_zero offset=64 align=2
    v128.or
    local.get 4
    v128.load64_zero offset=72 align=2
    v128.or
    local.get 4
    v128.load64_zero offset=80 align=2
    v128.or
    local.get 4
    v128.load64_zero offset=88 align=2
    v128.or
    local.get 4
    v128.load64_zero offset=96 align=2
    v128.or
    local.get 4
    v128.load64_zero offset=104 align=2
    v128.or
    local.get 4
    v128.load64_zero offset=112 align=2
    v128.or
    local.get 4
    v128.load64_zero offset=120 align=2
    v128.or
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.gt_u
    i32x4.extend_low_i16x8_s
    i32x4.bitmask
    local.set 6
    local.get 4
    i32.load offset=128
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.load offset=24
      local.tee 2
      local.get 2
      i32.load
      local.tee 3
      i32.const 1
      i32.add
      i32.store
      local.get 3
      i32.const 255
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
      local.get 0
      i32.load offset=24
      local.tee 2
      local.get 2
      i32.load
      local.tee 3
      i32.const 1
      i32.add
      i32.store
      local.get 3
      i32.const 219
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
      local.get 0
      i32.load offset=24
      local.tee 2
      local.get 2
      i32.load
      local.tee 3
      i32.const 1
      i32.add
      i32.store
      local.get 3
      i32.const 0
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
      local.get 0
      i32.load offset=24
      local.tee 2
      local.get 2
      i32.load
      local.tee 3
      i32.const 1
      i32.add
      i32.store
      local.get 3
      i32.const -125
      i32.const 67
      local.get 6
      select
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
      local.get 0
      i32.load offset=24
      local.tee 3
      local.get 3
      i32.load
      local.tee 5
      i32.const 1
      i32.add
      i32.store
      i32.const 0
      local.set 2
      local.get 5
      i32.const 16
      i32.const 0
      local.get 6
      select
      local.get 1
      i32.add
      i32.store8
      local.get 3
      local.get 3
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 1
      i32.store offset=4
      block  ;; label = @2
        local.get 1
        br_if 0 (;@2;)
        local.get 0
        local.get 3
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      block  ;; label = @2
        local.get 6
        if  ;; label = @3
          loop  ;; label = @4
            local.get 4
            local.get 2
            i32.const 2
            i32.shl
            i32.const 812336
            i32.add
            i32.load
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            local.set 3
            local.get 0
            i32.load offset=24
            local.tee 1
            local.get 1
            i32.load
            local.tee 5
            i32.const 1
            i32.add
            i32.store
            local.get 5
            local.get 3
            i32.const 8
            i32.shr_u
            i32.store8
            local.get 1
            local.get 1
            i32.load offset=4
            i32.const 1
            i32.sub
            local.tee 5
            i32.store offset=4
            block  ;; label = @5
              local.get 5
              br_if 0 (;@5;)
              local.get 0
              local.get 1
              i32.load offset=12
              call_indirect (type 1)
              br_if 0 (;@5;)
              local.get 0
              i32.load
              local.tee 1
              i32.const 24
              i32.store offset=20
              local.get 0
              local.get 1
              i32.load
              call_indirect (type 0)
            end
            local.get 0
            i32.load offset=24
            local.tee 1
            local.get 1
            i32.load
            local.tee 5
            i32.const 1
            i32.add
            i32.store
            local.get 5
            local.get 3
            i32.store8
            local.get 1
            local.get 1
            i32.load offset=4
            i32.const 1
            i32.sub
            local.tee 3
            i32.store offset=4
            block  ;; label = @5
              local.get 3
              br_if 0 (;@5;)
              local.get 0
              local.get 1
              i32.load offset=12
              call_indirect (type 1)
              br_if 0 (;@5;)
              local.get 0
              i32.load
              local.tee 1
              i32.const 24
              i32.store offset=20
              local.get 0
              local.get 1
              i32.load
              call_indirect (type 0)
            end
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            i32.const 64
            i32.ne
            br_if 0 (;@4;)
            br 2 (;@2;)
          end
          unreachable
        end
        loop  ;; label = @3
          local.get 4
          local.get 2
          i32.const 2
          i32.shl
          i32.const 812336
          i32.add
          i32.load
          i32.const 1
          i32.shl
          i32.add
          i32.load8_u
          local.set 3
          local.get 0
          i32.load offset=24
          local.tee 1
          local.get 1
          i32.load
          local.tee 5
          i32.const 1
          i32.add
          i32.store
          local.get 5
          local.get 3
          i32.store8
          local.get 1
          local.get 1
          i32.load offset=4
          i32.const 1
          i32.sub
          local.tee 3
          i32.store offset=4
          block  ;; label = @4
            local.get 3
            br_if 0 (;@4;)
            local.get 0
            local.get 1
            i32.load offset=12
            call_indirect (type 1)
            br_if 0 (;@4;)
            local.get 0
            i32.load
            local.tee 1
            i32.const 24
            i32.store offset=20
            local.get 0
            local.get 1
            i32.load
            call_indirect (type 0)
          end
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          i32.const 64
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 4
      i32.const 1
      i32.store offset=128
    end
    local.get 6
    i32.const 0
    i32.ne)
  ;; Function 1939
  ;; Public source: alloc_large | third_party/externals/libjpeg-turbo/src/jmemmgr.c | match: exact
  ;; Initial table slot: 4926
  (func $fn_1939 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.set 3
    local.get 2
    i32.const 1000000001
    i32.ge_u
    if  ;; label = @1
      local.get 0
      i32.load
      i64.const 34359738422
      i64.store offset=20 align=4
      local.get 0
      local.get 0
      i32.load
      i32.load
      call_indirect (type 0)
    end
    local.get 2
    i32.const 7
    i32.add
    i32.const -8
    i32.and
    local.tee 5
    i32.const 19
    i32.add
    local.tee 4
    i32.const 1000000001
    i32.ge_u
    if  ;; label = @1
      local.get 0
      i32.load
      i64.const 12884901942
      i64.store offset=20 align=4
      local.get 0
      local.get 0
      i32.load
      i32.load
      call_indirect (type 0)
    end
    local.get 1
    i32.const 2
    i32.ge_u
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 2
      local.get 1
      i32.store offset=24
      local.get 2
      i32.const 14
      i32.store offset=20
      local.get 0
      local.get 0
      i32.load
      i32.load
      call_indirect (type 0)
    end
    local.get 4
    call $malloc
    local.tee 2
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.load
      i64.const 17179869238
      i64.store offset=20 align=4
      local.get 0
      local.get 0
      i32.load
      i32.load
      call_indirect (type 0)
    end
    local.get 3
    local.get 3
    i32.load offset=76
    local.get 4
    i32.add
    i32.store offset=76
    local.get 3
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    local.tee 0
    i32.load offset=60
    local.set 1
    local.get 2
    i32.const 0
    i32.store offset=8
    local.get 2
    local.get 5
    i32.store offset=4
    local.get 2
    local.get 1
    i32.store
    local.get 0
    local.get 2
    i32.store offset=60
    local.get 2
    i32.const 12
    i32.add
    local.tee 0
    i32.const 8
    local.get 0
    i32.const 7
    i32.and
    local.tee 0
    i32.sub
    i32.const 0
    local.get 0
    select
    i32.add)
  ;; Function 1940
  ;; Public source: SkCodecs::ColorProfile::dataSpace() const | src/codec/SkCodecColorProfile.cpp | match: exact
  ;; Initial table slot: 5799
  (func $fn_1940 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=8
    local.tee 0
    i32.const 1380401696
    i32.eq
    if  ;; label = @1
      i32.const 0
      return
    end
    block  ;; label = @1
      local.get 0
      i32.const 1196573017
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.const 1129142603
        i32.ne
        br_if 1 (;@1;)
        i32.const 1
        return
      end
      i32.const 2
      return
    end
    i32.const 3)
  ;; Function 1941
  ;; Public source: transform(SkSpan<unsigned int, 4ul>, SkSpan<unsigned char const, 64ul>) | src/core/SkMD5.cpp | match: close
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_1941 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.set 2
    local.get 0
    i32.load offset=12
    local.set 16
    local.get 0
    i32.load offset=8
    local.set 15
    local.get 0
    i32.load offset=4
    local.set 8
    local.get 0
    i32.load
    local.set 25
    block (result i32)  ;; label = @1
      local.get 1
      i32.const 3
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 4
        i32.add
        local.set 9
        local.get 1
        i32.const 8
        i32.add
        local.set 26
        local.get 1
        i32.const 12
        i32.add
        local.set 27
        local.get 1
        i32.const 16
        i32.add
        local.set 10
        local.get 1
        i32.const 24
        i32.add
        local.set 6
        local.get 1
        i32.const 28
        i32.add
        local.set 11
        local.get 1
        i32.const 32
        i32.add
        local.set 12
        local.get 1
        i32.const 36
        i32.add
        local.set 13
        local.get 1
        i32.const 40
        i32.add
        local.set 4
        local.get 1
        i32.const 44
        i32.add
        local.set 14
        local.get 1
        i32.const 48
        i32.add
        local.set 7
        local.get 1
        i32.const 52
        i32.add
        local.set 5
        local.get 1
        i32.const 56
        i32.add
        local.set 3
        local.get 1
        i32.const 60
        i32.add
        local.set 2
        local.get 1
        i32.const 20
        i32.add
        br 1 (;@1;)
      end
      local.get 2
      local.get 1
      i32.load align=1
      i32.store offset=60
      local.get 2
      local.get 1
      i32.load offset=4 align=1
      i32.store offset=56
      local.get 2
      local.get 1
      i32.load offset=8 align=1
      i32.store offset=52
      local.get 2
      local.get 1
      i32.load offset=12 align=1
      i32.store offset=48
      local.get 2
      local.get 1
      i32.load offset=16 align=1
      i32.store offset=44
      local.get 2
      local.get 1
      i32.load offset=20 align=1
      i32.store offset=40
      local.get 2
      local.get 1
      i32.load offset=24 align=1
      i32.store offset=36
      local.get 2
      local.get 1
      i32.load offset=28 align=1
      i32.store offset=32
      local.get 2
      local.get 1
      i32.load offset=32 align=1
      i32.store offset=28
      local.get 2
      local.get 1
      i32.load offset=36 align=1
      i32.store offset=24
      local.get 2
      local.get 1
      i32.load offset=40 align=1
      i32.store offset=20
      local.get 2
      local.get 1
      i32.load offset=44 align=1
      i32.store offset=16
      local.get 2
      local.get 1
      i32.load offset=48 align=1
      i32.store offset=12
      local.get 2
      local.get 1
      i32.load offset=52 align=1
      i32.store offset=8
      local.get 2
      local.get 1
      i32.load offset=56 align=1
      i32.store offset=4
      local.get 2
      local.get 1
      i32.load offset=60 align=1
      i32.store
      local.get 2
      i32.const 60
      i32.add
      local.set 1
      local.get 2
      i32.const 56
      i32.add
      local.set 9
      local.get 2
      i32.const 52
      i32.add
      local.set 26
      local.get 2
      i32.const 48
      i32.add
      local.set 27
      local.get 2
      i32.const 44
      i32.add
      local.set 10
      local.get 2
      i32.const 36
      i32.add
      local.set 6
      local.get 2
      i32.const 32
      i32.add
      local.set 11
      local.get 2
      i32.const 28
      i32.add
      local.set 12
      local.get 2
      i32.const 24
      i32.add
      local.set 13
      local.get 2
      i32.const 20
      i32.add
      local.set 4
      local.get 2
      i32.const 16
      i32.add
      local.set 14
      local.get 2
      i32.const 12
      i32.add
      local.set 7
      local.get 2
      i32.const 8
      i32.add
      local.set 5
      local.get 2
      i32.const 4
      i32.add
      local.set 3
      local.get 2
      i32.const 40
      i32.add
    end
    local.set 28
    local.get 0
    local.get 10
    i32.load
    local.tee 17
    local.get 12
    i32.load
    local.tee 18
    local.get 7
    i32.load
    local.tee 19
    local.get 1
    i32.load
    local.tee 20
    local.get 13
    i32.load
    local.tee 21
    local.get 5
    i32.load
    local.tee 22
    local.get 9
    i32.load
    local.tee 23
    local.get 19
    local.get 18
    local.get 17
    local.get 20
    local.get 2
    i32.load
    local.tee 24
    local.get 14
    i32.load
    local.tee 9
    local.get 11
    i32.load
    local.tee 10
    local.get 8
    local.get 27
    i32.load
    local.tee 11
    i32.add
    local.get 15
    local.get 26
    i32.load
    local.tee 12
    i32.add
    local.get 16
    local.get 23
    i32.add
    local.get 20
    local.get 25
    local.get 15
    local.get 16
    i32.xor
    local.get 8
    i32.and
    local.get 16
    i32.xor
    i32.add
    i32.add
    i32.const 680876936
    i32.sub
    i32.const 7
    i32.rotl
    local.get 8
    i32.add
    local.tee 7
    local.get 8
    local.get 15
    i32.xor
    i32.and
    local.get 15
    i32.xor
    i32.add
    i32.const 389564586
    i32.sub
    i32.const 12
    i32.rotl
    local.get 7
    i32.add
    local.tee 5
    local.get 7
    local.get 8
    i32.xor
    i32.and
    local.get 8
    i32.xor
    i32.add
    i32.const 606105819
    i32.add
    i32.const 17
    i32.rotl
    local.get 5
    i32.add
    local.tee 2
    local.get 5
    local.get 7
    i32.xor
    i32.and
    local.get 7
    i32.xor
    i32.add
    i32.const 1044525330
    i32.sub
    i32.const 22
    i32.rotl
    local.get 2
    i32.add
    local.tee 1
    i32.add
    local.get 6
    i32.load
    local.tee 13
    local.get 2
    i32.add
    local.get 28
    i32.load
    local.tee 14
    local.get 5
    i32.add
    local.get 7
    local.get 17
    i32.add
    local.get 1
    local.get 2
    local.get 5
    i32.xor
    i32.and
    local.get 5
    i32.xor
    i32.add
    i32.const 176418897
    i32.sub
    i32.const 7
    i32.rotl
    local.get 1
    i32.add
    local.tee 6
    local.get 1
    local.get 2
    i32.xor
    i32.and
    local.get 2
    i32.xor
    i32.add
    i32.const 1200080426
    i32.add
    i32.const 12
    i32.rotl
    local.get 6
    i32.add
    local.tee 5
    local.get 1
    local.get 6
    i32.xor
    i32.and
    local.get 1
    i32.xor
    i32.add
    i32.const 1473231341
    i32.sub
    i32.const 17
    i32.rotl
    local.get 5
    i32.add
    local.tee 2
    local.get 5
    local.get 6
    i32.xor
    i32.and
    local.get 6
    i32.xor
    i32.add
    i32.const 45705983
    i32.sub
    i32.const 22
    i32.rotl
    local.get 2
    i32.add
    local.tee 1
    i32.add
    local.get 4
    i32.load
    local.tee 7
    local.get 2
    i32.add
    local.get 5
    local.get 21
    i32.add
    local.get 6
    local.get 18
    i32.add
    local.get 1
    local.get 2
    local.get 5
    i32.xor
    i32.and
    local.get 5
    i32.xor
    i32.add
    i32.const 1770035416
    i32.add
    i32.const 7
    i32.rotl
    local.get 1
    i32.add
    local.tee 6
    local.get 1
    local.get 2
    i32.xor
    i32.and
    local.get 2
    i32.xor
    i32.add
    i32.const 1958414417
    i32.sub
    i32.const 12
    i32.rotl
    local.get 6
    i32.add
    local.tee 4
    local.get 1
    local.get 6
    i32.xor
    i32.and
    local.get 1
    i32.xor
    i32.add
    i32.const 42063
    i32.sub
    i32.const 17
    i32.rotl
    local.get 4
    i32.add
    local.tee 1
    local.get 4
    local.get 6
    i32.xor
    i32.and
    local.get 6
    i32.xor
    i32.add
    i32.const 1990404162
    i32.sub
    i32.const 22
    i32.rotl
    local.get 1
    i32.add
    local.tee 2
    i32.add
    local.get 3
    i32.load
    local.tee 5
    local.get 1
    i32.add
    local.get 4
    local.get 22
    i32.add
    local.get 6
    local.get 19
    i32.add
    local.get 2
    local.get 1
    local.get 4
    i32.xor
    i32.and
    local.get 4
    i32.xor
    i32.add
    i32.const 1804603682
    i32.add
    i32.const 7
    i32.rotl
    local.get 2
    i32.add
    local.tee 4
    local.get 1
    local.get 2
    i32.xor
    i32.and
    local.get 1
    i32.xor
    i32.add
    i32.const 40341101
    i32.sub
    i32.const 12
    i32.rotl
    local.get 4
    i32.add
    local.tee 1
    local.get 2
    local.get 4
    i32.xor
    i32.and
    local.get 2
    i32.xor
    i32.add
    i32.const 1502002290
    i32.sub
    i32.const 17
    i32.rotl
    local.get 1
    i32.add
    local.tee 3
    local.get 1
    local.get 4
    i32.xor
    i32.and
    local.get 4
    i32.xor
    i32.add
    i32.const 1236535329
    i32.add
    i32.const 22
    i32.rotl
    local.get 3
    i32.add
    local.tee 2
    i32.add
    local.get 1
    local.get 13
    i32.add
    local.get 2
    local.get 3
    i32.const -1
    i32.xor
    i32.and
    i32.add
    local.get 4
    local.get 23
    i32.add
    local.get 3
    local.get 1
    i32.const -1
    i32.xor
    i32.and
    i32.add
    local.get 1
    local.get 2
    i32.and
    i32.add
    i32.const 165796510
    i32.sub
    i32.const 5
    i32.rotl
    local.get 2
    i32.add
    local.tee 4
    local.get 3
    i32.and
    i32.add
    i32.const 1069501632
    i32.sub
    i32.const 9
    i32.rotl
    local.get 4
    i32.add
    local.tee 1
    local.get 4
    i32.const -1
    i32.xor
    i32.and
    i32.add
    local.get 3
    local.get 9
    i32.add
    local.get 4
    local.get 2
    i32.const -1
    i32.xor
    i32.and
    i32.add
    local.get 1
    local.get 2
    i32.and
    i32.add
    i32.const 643717713
    i32.add
    i32.const 14
    i32.rotl
    local.get 1
    i32.add
    local.tee 3
    local.get 4
    i32.and
    i32.add
    i32.const 373897302
    i32.sub
    i32.const 20
    i32.rotl
    local.get 3
    i32.add
    local.tee 2
    i32.add
    local.get 1
    local.get 7
    i32.add
    local.get 2
    local.get 3
    i32.const -1
    i32.xor
    i32.and
    i32.add
    local.get 4
    local.get 14
    i32.add
    local.get 3
    local.get 1
    i32.const -1
    i32.xor
    i32.and
    i32.add
    local.get 1
    local.get 2
    i32.and
    i32.add
    i32.const 701558691
    i32.sub
    i32.const 5
    i32.rotl
    local.get 2
    i32.add
    local.tee 4
    local.get 3
    i32.and
    i32.add
    i32.const 38016083
    i32.add
    i32.const 9
    i32.rotl
    local.get 4
    i32.add
    local.tee 1
    local.get 4
    i32.const -1
    i32.xor
    i32.and
    i32.add
    local.get 3
    local.get 24
    i32.add
    local.get 4
    local.get 2
    i32.const -1
    i32.xor
    i32.and
    i32.add
    local.get 1
    local.get 2
    i32.and
    i32.add
    i32.const 660478335
    i32.sub
    i32.const 14
    i32.rotl
    local.get 1
    i32.add
    local.tee 3
    local.get 4
    i32.and
    i32.add
    i32.const 405537848
    i32.sub
    i32.const 20
    i32.rotl
    local.get 3
    i32.add
    local.tee 2
    i32.add
    local.get 1
    local.get 5
    i32.add
    local.get 2
    local.get 3
    i32.const -1
    i32.xor
    i32.and
    i32.add
    local.get 4
    local.get 21
    i32.add
    local.get 3
    local.get 1
    i32.const -1
    i32.xor
    i32.and
    i32.add
    local.get 1
    local.get 2
    i32.and
    i32.add
    i32.const 568446438
    i32.add
    i32.const 5
    i32.rotl
    local.get 2
    i32.add
    local.tee 4
    local.get 3
    i32.and
    i32.add
    i32.const 1019803690
    i32.sub
    i32.const 9
    i32.rotl
    local.get 4
    i32.add
    local.tee 1
    local.get 4
    i32.const -1
    i32.xor
    i32.and
    i32.add
    local.get 3
    local.get 11
    i32.add
    local.get 4
    local.get 2
    i32.const -1
    i32.xor
    i32.and
    i32.add
    local.get 1
    local.get 2
    i32.and
    i32.add
    i32.const 187363961
    i32.sub
    i32.const 14
    i32.rotl
    local.get 1
    i32.add
    local.tee 3
    local.get 4
    i32.and
    i32.add
    i32.const 1163531501
    i32.add
    i32.const 20
    i32.rotl
    local.get 3
    i32.add
    local.tee 2
    i32.add
    local.get 1
    local.get 12
    i32.add
    local.get 2
    local.get 3
    i32.const -1
    i32.xor
    i32.and
    i32.add
    local.get 4
    local.get 22
    i32.add
    local.get 3
    local.get 1
    i32.const -1
    i32.xor
    i32.and
    i32.add
    local.get 1
    local.get 2
    i32.and
    i32.add
    i32.const 1444681467
    i32.sub
    i32.const 5
    i32.rotl
    local.get 2
    i32.add
    local.tee 1
    local.get 3
    i32.and
    i32.add
    i32.const 51403784
    i32.sub
    i32.const 9
    i32.rotl
    local.get 1
    i32.add
    local.tee 4
    local.get 1
    i32.const -1
    i32.xor
    i32.and
    i32.add
    local.get 3
    local.get 10
    i32.add
    local.get 1
    local.get 2
    i32.const -1
    i32.xor
    i32.and
    i32.add
    local.get 2
    local.get 4
    i32.and
    i32.add
    i32.const 1735328473
    i32.add
    i32.const 14
    i32.rotl
    local.get 4
    i32.add
    local.tee 3
    local.get 1
    i32.and
    i32.add
    i32.const 1926607734
    i32.sub
    i32.const 20
    i32.rotl
    local.get 3
    i32.add
    local.tee 2
    local.get 1
    local.get 14
    i32.add
    local.get 2
    local.get 3
    i32.xor
    local.tee 1
    local.get 4
    i32.xor
    i32.add
    i32.const 378558
    i32.sub
    i32.const 4
    i32.rotl
    i32.add
    local.tee 6
    i32.add
    local.get 3
    local.get 9
    i32.add
    local.get 4
    local.get 18
    i32.add
    local.get 1
    local.get 6
    i32.xor
    i32.add
    i32.const 2022574463
    i32.sub
    i32.const 11
    i32.rotl
    local.get 6
    i32.add
    local.tee 4
    local.get 2
    local.get 6
    i32.xor
    i32.xor
    i32.add
    i32.const 1839030562
    i32.add
    i32.const 16
    i32.rotl
    local.get 4
    i32.add
    local.tee 3
    local.get 4
    i32.xor
    local.get 2
    local.get 5
    i32.add
    local.get 4
    local.get 6
    i32.xor
    local.get 3
    i32.xor
    i32.add
    i32.const 35309556
    i32.sub
    i32.const 23
    i32.rotl
    local.get 3
    i32.add
    local.tee 2
    i32.xor
    i32.add
    i32.const 1530992060
    i32.sub
    i32.const 4
    i32.rotl
    local.get 2
    i32.add
    local.tee 1
    i32.add
    local.get 3
    local.get 10
    i32.add
    local.get 4
    local.get 17
    i32.add
    local.get 2
    local.get 3
    i32.xor
    local.get 1
    i32.xor
    i32.add
    i32.const 1272893353
    i32.add
    i32.const 11
    i32.rotl
    local.get 1
    i32.add
    local.tee 4
    local.get 1
    local.get 2
    i32.xor
    i32.xor
    i32.add
    i32.const 155497632
    i32.sub
    i32.const 16
    i32.rotl
    local.get 4
    i32.add
    local.tee 3
    local.get 4
    i32.xor
    local.get 2
    local.get 7
    i32.add
    local.get 1
    local.get 4
    i32.xor
    local.get 3
    i32.xor
    i32.add
    i32.const 1094730640
    i32.sub
    i32.const 23
    i32.rotl
    local.get 3
    i32.add
    local.tee 2
    i32.xor
    i32.add
    i32.const 681279174
    i32.add
    i32.const 4
    i32.rotl
    local.get 2
    i32.add
    local.tee 1
    i32.add
    local.get 3
    local.get 11
    i32.add
    local.get 4
    local.get 20
    i32.add
    local.get 2
    local.get 3
    i32.xor
    local.get 1
    i32.xor
    i32.add
    i32.const 358537222
    i32.sub
    i32.const 11
    i32.rotl
    local.get 1
    i32.add
    local.tee 4
    local.get 1
    local.get 2
    i32.xor
    i32.xor
    i32.add
    i32.const 722521979
    i32.sub
    i32.const 16
    i32.rotl
    local.get 4
    i32.add
    local.tee 3
    local.get 4
    i32.xor
    local.get 2
    local.get 13
    i32.add
    local.get 1
    local.get 4
    i32.xor
    local.get 3
    i32.xor
    i32.add
    i32.const 76029189
    i32.add
    i32.const 23
    i32.rotl
    local.get 3
    i32.add
    local.tee 2
    i32.xor
    i32.add
    i32.const 640364487
    i32.sub
    i32.const 4
    i32.rotl
    local.get 2
    i32.add
    local.tee 1
    i32.add
    local.get 2
    local.get 12
    i32.add
    local.get 4
    local.get 19
    i32.add
    local.get 2
    local.get 3
    i32.xor
    local.get 1
    i32.xor
    i32.add
    i32.const 421815835
    i32.sub
    i32.const 11
    i32.rotl
    local.get 1
    i32.add
    local.tee 4
    local.get 1
    i32.xor
    local.get 3
    local.get 24
    i32.add
    local.get 1
    local.get 2
    i32.xor
    local.get 4
    i32.xor
    i32.add
    i32.const 530742520
    i32.add
    i32.const 16
    i32.rotl
    local.get 4
    i32.add
    local.tee 3
    i32.xor
    i32.add
    i32.const 995338651
    i32.sub
    i32.const 23
    i32.rotl
    local.get 3
    i32.add
    local.tee 2
    local.get 4
    i32.const -1
    i32.xor
    i32.or
    local.get 3
    i32.xor
    i32.add
    i32.const 198630844
    i32.sub
    i32.const 6
    i32.rotl
    local.get 2
    i32.add
    local.tee 1
    i32.add
    local.get 2
    local.get 14
    i32.add
    local.get 3
    local.get 5
    i32.add
    local.get 4
    local.get 10
    i32.add
    local.get 1
    local.get 3
    i32.const -1
    i32.xor
    i32.or
    local.get 2
    i32.xor
    i32.add
    i32.const 1126891415
    i32.add
    i32.const 10
    i32.rotl
    local.get 1
    i32.add
    local.tee 5
    local.get 2
    i32.const -1
    i32.xor
    i32.or
    local.get 1
    i32.xor
    i32.add
    i32.const 1416354905
    i32.sub
    i32.const 15
    i32.rotl
    local.get 5
    i32.add
    local.tee 3
    local.get 1
    i32.const -1
    i32.xor
    i32.or
    local.get 5
    i32.xor
    i32.add
    i32.const 57434055
    i32.sub
    i32.const 21
    i32.rotl
    local.get 3
    i32.add
    local.tee 2
    local.get 5
    i32.const -1
    i32.xor
    i32.or
    local.get 3
    i32.xor
    i32.add
    i32.const 1700485571
    i32.add
    i32.const 6
    i32.rotl
    local.get 2
    i32.add
    local.tee 1
    i32.add
    local.get 2
    local.get 23
    i32.add
    local.get 3
    local.get 7
    i32.add
    local.get 5
    local.get 11
    i32.add
    local.get 1
    local.get 3
    i32.const -1
    i32.xor
    i32.or
    local.get 2
    i32.xor
    i32.add
    i32.const 1894986606
    i32.sub
    i32.const 10
    i32.rotl
    local.get 1
    i32.add
    local.tee 5
    local.get 2
    i32.const -1
    i32.xor
    i32.or
    local.get 1
    i32.xor
    i32.add
    i32.const 1051523
    i32.sub
    i32.const 15
    i32.rotl
    local.get 5
    i32.add
    local.tee 2
    local.get 1
    i32.const -1
    i32.xor
    i32.or
    local.get 5
    i32.xor
    i32.add
    i32.const 2054922799
    i32.sub
    i32.const 21
    i32.rotl
    local.get 2
    i32.add
    local.tee 1
    local.get 5
    i32.const -1
    i32.xor
    i32.or
    local.get 2
    i32.xor
    i32.add
    i32.const 1873313359
    i32.add
    i32.const 6
    i32.rotl
    local.get 1
    i32.add
    local.tee 3
    i32.add
    local.get 1
    local.get 22
    i32.add
    local.get 2
    local.get 13
    i32.add
    local.get 5
    local.get 24
    i32.add
    local.get 3
    local.get 2
    i32.const -1
    i32.xor
    i32.or
    local.get 1
    i32.xor
    i32.add
    i32.const 30611744
    i32.sub
    i32.const 10
    i32.rotl
    local.get 3
    i32.add
    local.tee 2
    local.get 1
    i32.const -1
    i32.xor
    i32.or
    local.get 3
    i32.xor
    i32.add
    i32.const 1560198380
    i32.sub
    i32.const 15
    i32.rotl
    local.get 2
    i32.add
    local.tee 1
    local.get 3
    i32.const -1
    i32.xor
    i32.or
    local.get 2
    i32.xor
    i32.add
    i32.const 1309151649
    i32.add
    i32.const 21
    i32.rotl
    local.get 1
    i32.add
    local.tee 5
    local.get 2
    i32.const -1
    i32.xor
    i32.or
    local.get 1
    i32.xor
    i32.add
    i32.const 145523070
    i32.sub
    i32.const 6
    i32.rotl
    local.get 5
    i32.add
    local.tee 3
    local.get 25
    i32.add
    i32.store
    local.get 0
    local.get 2
    local.get 9
    i32.add
    local.get 3
    local.get 1
    i32.const -1
    i32.xor
    i32.or
    local.get 5
    i32.xor
    i32.add
    i32.const 1120210379
    i32.sub
    i32.const 10
    i32.rotl
    local.get 3
    i32.add
    local.tee 2
    local.get 16
    i32.add
    i32.store offset=12
    local.get 0
    local.get 1
    local.get 12
    i32.add
    local.get 2
    local.get 5
    i32.const -1
    i32.xor
    i32.or
    local.get 3
    i32.xor
    i32.add
    i32.const 718787259
    i32.add
    i32.const 15
    i32.rotl
    local.get 2
    i32.add
    local.tee 1
    local.get 15
    i32.add
    i32.store offset=8
    local.get 0
    local.get 1
    local.get 8
    i32.add
    local.get 5
    local.get 21
    i32.add
    local.get 1
    local.get 3
    i32.const -1
    i32.xor
    i32.or
    local.get 2
    i32.xor
    i32.add
    i32.const 343485551
    i32.sub
    i32.const 21
    i32.rotl
    i32.add
    i32.store offset=4)
  ;; Function 1942
  (func $fn_1942 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 i64)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    i32.const 0
    i32.store offset=100
    local.get 5
    i64.const 0
    i64.store offset=92 align=4
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.load offset=4
        local.tee 6
        local.get 2
        i32.load
        local.tee 7
        i32.ne
        if  ;; label = @3
          local.get 6
          local.get 7
          i32.sub
          local.tee 8
          i32.const 0
          i32.lt_s
          br_if 1 (;@2;)
          local.get 5
          local.get 8
          call $allocate_or_abort_207
          local.tee 9
          i32.store offset=92
          local.get 5
          local.get 8
          local.get 9
          i32.add
          i32.store offset=100
          loop  ;; label = @4
            block  ;; label = @5
              local.get 7
              i32.load
              local.tee 8
              i32.eqz
              br_if 0 (;@5;)
              local.get 8
              i32.const 1853300
              i32.eq
              br_if 0 (;@5;)
              local.get 8
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
            end
            local.get 9
            local.get 8
            i32.store
            local.get 9
            i32.const 4
            i32.add
            local.set 9
            local.get 7
            i32.const 4
            i32.add
            local.tee 7
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 5
          local.get 9
          i32.store offset=96
        end
        local.get 5
        i32.const 0
        i32.store8 offset=140
        local.get 5
        i32.const 0
        i32.store8 offset=108
        local.get 5
        local.get 3
        i32.store offset=104
        local.get 4
        i32.load8_u offset=32
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 4
          i32.load
          local.set 8
          local.get 5
          i32.const 0
          i32.store offset=120
          local.get 5
          i64.const 0
          i64.store offset=112 align=4
          local.get 5
          local.get 8
          i32.store offset=108
          local.get 4
          i32.load offset=8
          local.tee 8
          local.get 4
          i32.load offset=4
          local.tee 6
          i32.ne
          if  ;; label = @4
            local.get 8
            local.get 6
            i32.sub
            local.tee 8
            i32.const 0
            i32.lt_s
            br_if 2 (;@2;)
            local.get 5
            local.get 8
            call $allocate_or_abort_207
            local.tee 7
            i32.store offset=112
            local.get 5
            local.get 7
            local.get 8
            i32.add
            local.tee 10
            i32.store offset=120
            local.get 8
            if  ;; label = @5
              local.get 7
              local.get 6
              local.get 8
              memory.copy
            end
            local.get 5
            local.get 10
            i32.store offset=116
          end
          local.get 4
          i32.load offset=16
          local.set 8
          local.get 5
          i32.const 0
          i32.store offset=136
          local.get 5
          i64.const 0
          i64.store offset=128 align=4
          local.get 5
          local.get 8
          i32.store offset=124
          local.get 4
          i32.load offset=24
          local.tee 8
          local.get 4
          i32.load offset=20
          local.tee 6
          i32.ne
          if  ;; label = @4
            local.get 8
            local.get 6
            i32.sub
            local.tee 8
            i32.const 0
            i32.lt_s
            br_if 2 (;@2;)
            local.get 5
            local.get 8
            call $allocate_or_abort_207
            local.tee 7
            i32.store offset=128
            local.get 5
            local.get 7
            local.get 8
            i32.add
            local.tee 10
            i32.store offset=136
            local.get 8
            if  ;; label = @5
              local.get 7
              local.get 6
              local.get 8
              memory.copy
            end
            local.get 5
            local.get 10
            i32.store offset=132
          end
          local.get 5
          i32.const 1
          i32.store8 offset=140
        end
        local.get 1
        i32.load offset=8
        local.tee 8
        i32.const 1
        i32.atomic.rmw.sub
        i32.const 0
        i32.le_s
        if  ;; label = @3
          local.get 8
          call $fn_253
        end
        block  ;; label = @3
          local.get 1
          i32.load offset=8
          i32.const 12
          i32.add
          local.get 5
          i32.const 92
          i32.add
          call $fn_4584
          local.tee 6
          if  ;; label = @4
            local.get 0
            i32.const 0
            i32.store offset=8
            local.get 0
            i64.const 0
            i64.store align=4
            local.get 6
            i32.load offset=56
            local.tee 1
            local.get 6
            i32.load offset=52
            local.tee 9
            i32.ne
            if  ;; label = @5
              local.get 1
              local.get 9
              i32.sub
              local.tee 2
              i32.const 0
              i32.lt_s
              br_if 3 (;@2;)
              local.get 0
              local.get 2
              call $allocate_or_abort_207
              local.tee 7
              i32.store
              local.get 0
              local.get 2
              local.get 7
              i32.add
              i32.store offset=8
              loop  ;; label = @6
                local.get 9
                i32.load
                local.tee 2
                if  ;; label = @7
                  local.get 2
                  i32.const 1
                  i32.atomic.rmw.add offset=4
                  drop
                end
                local.get 7
                local.get 2
                i32.store
                local.get 7
                i32.const 4
                i32.add
                local.set 7
                local.get 9
                i32.const 4
                i32.add
                local.tee 9
                local.get 1
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 0
              local.get 7
              i32.store offset=4
            end
            local.get 8
            i32.const 1
            i32.atomic.rmw.add
            i32.const 0
            i32.ge_s
            br_if 1 (;@3;)
            local.get 8
            i32.const 1
            call $fn_255
            br 1 (;@3;)
          end
          local.get 8
          i32.const 1
          i32.atomic.rmw.add
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 8
            i32.const 1
            call $fn_255
          end
          i32.const 0
          local.set 9
          i32.const 0
          local.set 8
          block  ;; label = @4
            local.get 2
            i32.load
            local.tee 12
            local.get 2
            i32.load offset=4
            local.tee 15
            i32.ne
            if  ;; label = @5
              loop  ;; label = @6
                local.get 5
                i32.const 76
                i32.add
                local.tee 2
                local.get 1
                local.get 12
                local.get 3
                call $fn_4583
                block  ;; label = @7
                  local.get 5
                  i32.load offset=76
                  local.tee 7
                  i32.eqz
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    local.get 4
                    i32.load8_u offset=32
                    i32.const 1
                    i32.eq
                    if  ;; label = @9
                      local.get 5
                      i32.const 88
                      i32.add
                      local.get 1
                      local.get 2
                      local.get 4
                      call $fn_3088
                      local.get 5
                      i32.load offset=88
                      local.set 7
                      local.get 5
                      i32.const 0
                      i32.store offset=88
                      local.get 5
                      i32.load offset=76
                      local.set 2
                      local.get 5
                      local.get 7
                      i32.store offset=76
                      local.get 2
                      if  ;; label = @10
                        local.get 2
                        i32.const -1
                        i32.atomic.rmw.add offset=4
                        i32.const 1
                        i32.eq
                        if  ;; label = @11
                          local.get 2
                          local.get 2
                          i32.load
                          i32.load offset=8
                          call_indirect (type 0)
                        end
                        block  ;; label = @11
                          local.get 5
                          i32.load offset=88
                          local.tee 2
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 2
                          i32.const -1
                          i32.atomic.rmw.add offset=4
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 2
                          local.get 2
                          i32.load
                          i32.load offset=8
                          call_indirect (type 0)
                        end
                        local.get 5
                        i32.load offset=76
                        local.set 7
                      end
                      local.get 7
                      i32.eqz
                      br_if 1 (;@8;)
                    end
                    local.get 9
                    local.get 11
                    i32.lt_u
                    if  ;; label = @9
                      local.get 5
                      i32.const 0
                      i32.store offset=76
                      local.get 9
                      local.get 7
                      i32.store
                      local.get 9
                      i32.const 4
                      i32.add
                      local.set 9
                      br 1 (;@8;)
                    end
                    local.get 9
                    local.get 8
                    i32.sub
                    local.tee 2
                    i32.const 2
                    i32.shr_s
                    local.tee 10
                    i32.const 1
                    i32.add
                    local.tee 6
                    i32.const 1073741824
                    i32.ge_u
                    br_if 6 (;@2;)
                    i32.const 1073741823
                    local.get 11
                    local.get 8
                    i32.sub
                    local.tee 11
                    i32.const 1
                    i32.shr_s
                    local.tee 13
                    local.get 6
                    local.get 6
                    local.get 13
                    i32.lt_u
                    select
                    local.get 11
                    i32.const 2147483644
                    i32.ge_u
                    select
                    local.tee 6
                    i32.const 1073741824
                    i32.ge_u
                    br_if 7 (;@1;)
                    local.get 6
                    i32.const 2
                    i32.shl
                    local.tee 16
                    call $allocate_or_abort_207
                    local.set 11
                    local.get 5
                    i32.const 0
                    i32.store offset=76
                    local.get 2
                    local.get 11
                    i32.add
                    local.tee 13
                    local.get 7
                    i32.store
                    local.get 13
                    local.get 10
                    i32.const 2
                    i32.shl
                    i32.sub
                    local.set 10
                    local.get 8
                    local.get 9
                    i32.ne
                    if  ;; label = @9
                      local.get 8
                      local.set 7
                      local.get 10
                      local.set 6
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 2
                          i32.const 4
                          i32.sub
                          local.tee 2
                          i32.const 44
                          i32.lt_u
                          br_if 0 (;@11;)
                          local.get 11
                          local.get 2
                          i32.const -4
                          i32.and
                          local.tee 14
                          i32.add
                          i32.const 4
                          i32.add
                          local.get 7
                          i32.gt_u
                          local.get 6
                          local.get 7
                          local.get 14
                          i32.add
                          i32.const 4
                          i32.add
                          i32.lt_u
                          i32.and
                          br_if 0 (;@11;)
                          local.get 6
                          local.get 2
                          i32.const 2
                          i32.shr_u
                          i32.const 1
                          i32.add
                          local.tee 17
                          i32.const 2147483644
                          i32.and
                          local.tee 14
                          i32.const 2
                          i32.shl
                          local.tee 2
                          i32.add
                          local.set 6
                          local.get 2
                          local.get 7
                          i32.add
                          local.set 7
                          i32.const 0
                          local.set 2
                          loop  ;; label = @12
                            local.get 8
                            local.get 2
                            i32.const 2
                            i32.shl
                            local.tee 18
                            i32.add
                            local.tee 19
                            v128.load align=4
                            local.set 20
                            local.get 19
                            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                            v128.store align=4
                            local.get 10
                            local.get 18
                            i32.add
                            local.get 20
                            v128.store align=4
                            local.get 2
                            i32.const 4
                            i32.add
                            local.tee 2
                            local.get 14
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          local.get 14
                          local.get 17
                          i32.eq
                          br_if 1 (;@10;)
                        end
                        loop  ;; label = @11
                          local.get 7
                          i32.load
                          local.set 2
                          local.get 7
                          i32.const 0
                          i32.store
                          local.get 6
                          local.get 2
                          i32.store
                          local.get 6
                          i32.const 4
                          i32.add
                          local.set 6
                          local.get 7
                          i32.const 4
                          i32.add
                          local.tee 7
                          local.get 9
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 8
                      local.set 7
                      loop  ;; label = @10
                        block  ;; label = @11
                          local.get 7
                          i32.load
                          local.tee 2
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 2
                          i32.const -1
                          i32.atomic.rmw.add offset=4
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 2
                          local.get 2
                          i32.load
                          i32.load offset=8
                          call_indirect (type 0)
                        end
                        local.get 7
                        i32.const 4
                        i32.add
                        local.tee 7
                        local.get 9
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 11
                    local.get 16
                    i32.add
                    local.set 11
                    local.get 13
                    i32.const 4
                    i32.add
                    local.set 9
                    local.get 8
                    if  ;; label = @9
                      local.get 8
                      call $free
                    end
                    local.get 10
                    local.set 8
                  end
                  local.get 5
                  i32.load offset=76
                  local.tee 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 2
                  i32.load
                  i32.load offset=8
                  call_indirect (type 0)
                end
                local.get 12
                i32.const 4
                i32.add
                local.tee 12
                local.get 15
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 8
              local.get 9
              i32.ne
              br_if 1 (;@4;)
            end
            local.get 5
            i32.const 0
            i32.store offset=88
            block  ;; label = @5
              local.get 1
              i32.load offset=40
              local.tee 2
              local.get 1
              i32.load offset=44
              local.tee 10
              i32.ne
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 5
                  i32.const 76
                  i32.add
                  local.get 1
                  local.get 2
                  local.get 3
                  call $fn_4583
                  local.get 5
                  i32.load offset=76
                  local.set 7
                  local.get 5
                  i32.const 0
                  i32.store offset=76
                  local.get 5
                  i32.load offset=88
                  local.set 6
                  local.get 5
                  local.get 7
                  i32.store offset=88
                  local.get 6
                  if (result i32)  ;; label = @8
                    local.get 6
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.eq
                    if  ;; label = @9
                      local.get 6
                      local.get 6
                      i32.load
                      i32.load offset=8
                      call_indirect (type 0)
                    end
                    block  ;; label = @9
                      local.get 5
                      i32.load offset=76
                      local.tee 6
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 6
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 6
                      local.get 6
                      i32.load
                      i32.load offset=8
                      call_indirect (type 0)
                    end
                    local.get 5
                    i32.load offset=88
                  else
                    local.get 7
                  end
                  br_if 2 (;@5;)
                  local.get 2
                  i32.const 4
                  i32.add
                  local.tee 2
                  local.get 10
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 5
              i32.const 76
              i32.add
              local.get 1
              call $fn_2361
              local.get 5
              i32.load offset=76
              local.tee 7
              local.get 5
              i32.load offset=80
              local.tee 10
              i32.ne
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 5
                  i32.const 72
                  i32.add
                  local.get 7
                  i32.load
                  local.tee 2
                  i32.const 0
                  local.get 3
                  local.get 2
                  i32.load
                  i32.load offset=60
                  call_indirect (type 6)
                  local.get 5
                  i32.load offset=72
                  local.set 6
                  local.get 5
                  i32.const 0
                  i32.store offset=72
                  local.get 5
                  i32.load offset=88
                  local.set 2
                  local.get 5
                  local.get 6
                  i32.store offset=88
                  local.get 2
                  if (result i32)  ;; label = @8
                    local.get 2
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.eq
                    if  ;; label = @9
                      local.get 2
                      local.get 2
                      i32.load
                      i32.load offset=8
                      call_indirect (type 0)
                    end
                    block  ;; label = @9
                      local.get 5
                      i32.load offset=72
                      local.tee 2
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 2
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 2
                      local.get 2
                      i32.load
                      i32.load offset=8
                      call_indirect (type 0)
                    end
                    local.get 5
                    i32.load offset=88
                  else
                    local.get 6
                  end
                  i32.eqz
                  if  ;; label = @8
                    local.get 7
                    i32.const 4
                    i32.add
                    local.tee 7
                    local.get 10
                    i32.ne
                    br_if 1 (;@7;)
                  end
                end
                local.get 5
                i32.load offset=76
                local.set 7
              end
              local.get 7
              if  ;; label = @6
                local.get 7
                local.tee 2
                local.get 5
                i32.load offset=80
                local.tee 6
                i32.ne
                if  ;; label = @7
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 6
                      i32.const 4
                      i32.sub
                      local.tee 6
                      i32.load
                      local.tee 2
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 2
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 2
                      local.get 2
                      i32.load
                      i32.load offset=8
                      call_indirect (type 0)
                    end
                    local.get 6
                    local.get 7
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  local.get 5
                  i32.load offset=76
                  local.set 2
                end
                local.get 5
                local.get 7
                i32.store offset=80
                local.get 5
                i32.load offset=84
                drop
                local.get 2
                call $free
              end
              local.get 5
              i32.load offset=88
              i32.eqz
              br_if 1 (;@4;)
            end
            block  ;; label = @5
              local.get 4
              i32.load8_u offset=32
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 5
              i32.const 76
              i32.add
              local.get 1
              local.get 5
              i32.const 88
              i32.add
              local.get 4
              call $fn_3088
              local.get 5
              i32.load offset=76
              local.set 3
              local.get 5
              i32.const 0
              i32.store offset=76
              local.get 5
              i32.load offset=88
              local.set 2
              local.get 5
              local.get 3
              i32.store offset=88
              local.get 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 2
                local.get 2
                i32.load
                i32.load offset=8
                call_indirect (type 0)
              end
              local.get 5
              i32.load offset=76
              local.tee 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              local.get 2
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            block  ;; label = @5
              local.get 8
              local.get 11
              i32.lt_u
              if  ;; label = @6
                local.get 5
                i32.load offset=88
                local.set 2
                local.get 5
                i32.const 0
                i32.store offset=88
                local.get 9
                local.get 2
                i32.store
                br 1 (;@5;)
              end
              i32.const 1073741823
              i32.const 1
              local.get 11
              local.get 8
              i32.sub
              local.tee 2
              i32.const 1
              i32.shr_s
              local.tee 3
              local.get 3
              i32.const 1
              i32.le_u
              select
              local.get 2
              i32.const 2147483644
              i32.ge_u
              select
              local.tee 2
              i32.const 1073741824
              i32.ge_u
              br_if 4 (;@1;)
              local.get 2
              i32.const 2
              i32.shl
              local.tee 3
              call $allocate_or_abort_207
              local.set 2
              local.get 5
              i32.load offset=88
              local.set 4
              local.get 5
              i32.const 0
              i32.store offset=88
              local.get 2
              local.get 4
              i32.store
              local.get 2
              local.get 3
              i32.add
              local.set 11
              local.get 8
              i32.eqz
              if  ;; label = @6
                local.get 2
                i32.const 4
                i32.add
                local.set 9
                local.get 2
                local.set 8
                br 2 (;@4;)
              end
              local.get 8
              call $free
              local.get 2
              local.tee 8
              local.set 9
            end
            local.get 9
            i32.const 4
            i32.add
            local.set 9
            local.get 5
            i32.load offset=88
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
          local.get 1
          i32.load offset=8
          local.tee 12
          i32.const 1
          i32.atomic.rmw.sub
          i32.const 0
          i32.le_s
          if  ;; label = @4
            local.get 12
            call $fn_253
          end
          block  ;; label = @4
            local.get 1
            i32.load offset=8
            i32.const 12
            i32.add
            local.get 5
            i32.const 92
            i32.add
            call $fn_4584
            local.tee 2
            if  ;; label = @5
              local.get 0
              i32.const 0
              i32.store offset=8
              local.get 0
              i64.const 0
              i64.store align=4
              local.get 2
              i32.load offset=56
              local.tee 1
              local.get 2
              i32.load offset=52
              local.tee 6
              i32.eq
              br_if 1 (;@4;)
              local.get 1
              local.get 6
              i32.sub
              local.tee 2
              i32.const 0
              i32.lt_s
              br_if 3 (;@2;)
              local.get 0
              local.get 2
              call $allocate_or_abort_207
              local.tee 7
              i32.store
              local.get 0
              local.get 2
              local.get 7
              i32.add
              i32.store offset=8
              loop  ;; label = @6
                local.get 6
                i32.load
                local.tee 2
                if  ;; label = @7
                  local.get 2
                  i32.const 1
                  i32.atomic.rmw.add offset=4
                  drop
                end
                local.get 7
                local.get 2
                i32.store
                local.get 7
                i32.const 4
                i32.add
                local.set 7
                local.get 6
                i32.const 4
                i32.add
                local.tee 6
                local.get 1
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 0
              local.get 7
              i32.store offset=4
              br 1 (;@4;)
            end
            local.get 1
            i32.load offset=8
            local.get 5
            i32.const 0
            i32.store offset=28
            local.get 5
            i64.const 0
            i64.store offset=20 align=4
            local.get 5
            i32.load offset=96
            local.tee 2
            local.get 5
            i32.load offset=92
            local.tee 7
            i32.ne
            if  ;; label = @5
              local.get 2
              local.get 7
              i32.sub
              local.tee 1
              i32.const 0
              i32.lt_s
              br_if 3 (;@2;)
              local.get 5
              local.get 1
              call $allocate_or_abort_207
              local.tee 6
              i32.store offset=24
              local.get 5
              local.get 6
              i32.store offset=20
              local.get 5
              local.get 1
              local.get 6
              i32.add
              i32.store offset=28
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 7
                  i32.load
                  local.tee 1
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const 1853300
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const 1
                  i32.atomic.rmw.add offset=4
                  drop
                end
                local.get 6
                local.get 1
                i32.store
                local.get 6
                i32.const 4
                i32.add
                local.set 6
                local.get 7
                i32.const 4
                i32.add
                local.tee 7
                local.get 2
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 5
              local.get 6
              i32.store offset=24
            end
            local.get 5
            i32.const 0
            i32.store8 offset=68
            local.get 5
            i32.const 0
            i32.store8 offset=36
            local.get 5
            local.get 5
            i32.load offset=104
            i32.store offset=32
            local.get 5
            i32.load8_u offset=140
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 5
              i32.const 0
              i32.store offset=48
              local.get 5
              i64.const 0
              i64.store offset=40 align=4
              local.get 5
              local.get 5
              i32.load offset=108
              i32.store offset=36
              local.get 5
              i32.load offset=116
              local.tee 1
              local.get 5
              i32.load offset=112
              local.tee 3
              i32.ne
              if  ;; label = @6
                local.get 1
                local.get 3
                i32.sub
                local.tee 1
                i32.const 0
                i32.lt_s
                br_if 4 (;@2;)
                local.get 5
                local.get 1
                call $allocate_or_abort_207
                local.tee 2
                i32.store offset=44
                local.get 5
                local.get 2
                i32.store offset=40
                local.get 5
                local.get 1
                local.get 2
                i32.add
                local.tee 6
                i32.store offset=48
                local.get 1
                if  ;; label = @7
                  local.get 2
                  local.get 3
                  local.get 1
                  memory.copy
                end
                local.get 5
                local.get 6
                i32.store offset=44
              end
              local.get 5
              i32.const 0
              i32.store offset=64
              local.get 5
              i64.const 0
              i64.store offset=56 align=4
              local.get 5
              local.get 5
              i32.load offset=124
              i32.store offset=52
              local.get 5
              i32.load offset=132
              local.tee 1
              local.get 5
              i32.load offset=128
              local.tee 3
              i32.ne
              if  ;; label = @6
                local.get 1
                local.get 3
                i32.sub
                local.tee 1
                i32.const 0
                i32.lt_s
                br_if 4 (;@2;)
                local.get 5
                local.get 1
                call $allocate_or_abort_207
                local.tee 2
                i32.store offset=60
                local.get 5
                local.get 2
                i32.store offset=56
                local.get 5
                local.get 1
                local.get 2
                i32.add
                local.tee 6
                i32.store offset=64
                local.get 1
                if  ;; label = @7
                  local.get 2
                  local.get 3
                  local.get 1
                  memory.copy
                end
                local.get 5
                local.get 6
                i32.store offset=60
              end
              local.get 5
              i32.const 1
              i32.store8 offset=68
            end
            local.get 5
            i32.const 0
            i32.store offset=16
            local.get 5
            i64.const 0
            i64.store offset=8 align=4
            local.get 8
            local.get 9
            i32.ne
            if  ;; label = @5
              local.get 9
              local.get 8
              i32.sub
              local.tee 1
              i32.const 0
              i32.lt_s
              br_if 3 (;@2;)
              local.get 5
              local.get 1
              call $allocate_or_abort_207
              local.tee 7
              i32.store offset=12
              local.get 5
              local.get 7
              i32.store offset=8
              local.get 5
              local.get 1
              local.get 7
              i32.add
              i32.store offset=16
              local.get 8
              local.set 6
              loop  ;; label = @6
                local.get 6
                i32.load
                local.tee 1
                if  ;; label = @7
                  local.get 1
                  i32.const 1
                  i32.atomic.rmw.add offset=4
                  drop
                end
                local.get 7
                local.get 1
                i32.store
                local.get 7
                i32.const 4
                i32.add
                local.set 7
                local.get 6
                i32.const 4
                i32.add
                local.tee 6
                local.get 9
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 5
              local.get 7
              i32.store offset=12
            end
            global.get 0
            i32.const -64
            i32.add
            local.tee 6
            global.set 0
            local.get 6
            local.get 5
            i32.load offset=20
            i32.store
            local.get 6
            local.get 5
            i32.load offset=24
            i32.store offset=4
            local.get 6
            local.get 5
            i32.load offset=28
            i32.store offset=8
            local.get 5
            i32.const 0
            i32.store offset=28
            local.get 5
            i64.const 0
            i64.store offset=20 align=4
            local.get 5
            i32.load offset=32
            local.set 1
            local.get 6
            i32.const 0
            i32.store8 offset=48
            local.get 6
            i32.const 0
            i32.store8 offset=16
            local.get 6
            local.get 1
            i32.store offset=12
            local.get 5
            i32.load8_u offset=68
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 6
              local.get 5
              i32.load offset=36
              i32.store offset=16
              local.get 6
              local.get 5
              i32.load offset=40
              i32.store offset=20
              local.get 6
              local.get 5
              i32.load offset=44
              i32.store offset=24
              local.get 6
              local.get 5
              i32.load offset=48
              i32.store offset=28
              local.get 5
              i32.const 0
              i32.store offset=48
              local.get 5
              i64.const 0
              i64.store offset=40 align=4
              local.get 6
              local.get 5
              i32.load offset=52
              i32.store offset=32
              local.get 6
              local.get 5
              i32.load offset=56
              i32.store offset=36
              local.get 6
              local.get 5
              i32.load offset=60
              i32.store offset=40
              local.get 6
              local.get 5
              i32.load offset=64
              i32.store offset=44
              local.get 5
              i32.const 0
              i32.store offset=64
              local.get 5
              i64.const 0
              i64.store offset=56 align=4
              local.get 6
              i32.const 1
              i32.store8 offset=48
            end
            local.get 6
            local.get 5
            i32.load offset=8
            i32.store offset=52
            local.get 6
            local.get 5
            i32.load offset=12
            i32.store offset=56
            local.get 6
            local.get 5
            i32.load offset=16
            i32.store offset=60
            local.get 5
            i32.const 0
            i32.store offset=16
            local.get 5
            i64.const 0
            i64.store offset=8 align=4
            i32.const 12
            i32.add
            local.tee 2
            i32.load offset=4
            local.tee 1
            i32.const 3
            i32.mul
            local.get 2
            i32.load
            i32.const 2
            i32.shl
            i32.le_s
            if  ;; label = @5
              i32.const 0
              local.set 3
              local.get 2
              i32.const 0
              i32.store
              local.get 2
              i32.load offset=4
              local.set 13
              local.get 2
              i32.const 4
              local.get 1
              i32.const 1
              i32.shl
              local.get 1
              i32.const 0
              i32.le_s
              select
              local.tee 10
              i32.store offset=4
              local.get 2
              i32.load offset=8
              local.set 7
              i32.const -1
              i32.const -1
              local.get 10
              i64.extend_i32_u
              i64.const 68
              i64.mul
              local.tee 21
              i32.wrap_i64
              local.tee 1
              i32.const 4
              i32.add
              local.tee 4
              local.get 1
              local.get 4
              i32.gt_u
              select
              local.get 21
              i64.const 32
              i64.shr_u
              i32.wrap_i64
              select
              call $allocate_or_abort_207
              local.tee 1
              local.get 10
              i32.store
              local.get 1
              i32.const 4
              i32.add
              local.set 1
              block  ;; label = @6
                local.get 10
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                local.set 4
                local.get 10
                i32.const 68
                i32.mul
                local.tee 10
                i32.const 68
                i32.sub
                local.tee 14
                i32.const 68
                i32.div_u
                local.tee 15
                i32.const 7
                i32.and
                i32.const 7
                i32.ne
                if  ;; label = @7
                  local.get 15
                  i32.const 1
                  i32.add
                  i32.const 7
                  i32.and
                  local.set 15
                  loop  ;; label = @8
                    local.get 4
                    i32.const 0
                    i32.store
                    local.get 4
                    i32.const 68
                    i32.add
                    local.set 4
                    local.get 3
                    i32.const 1
                    i32.add
                    local.tee 3
                    local.get 15
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 14
                i32.const 476
                i32.lt_u
                br_if 0 (;@6;)
                local.get 1
                local.get 10
                i32.add
                local.set 3
                loop  ;; label = @7
                  local.get 4
                  i32.const 0
                  i32.store offset=476
                  local.get 4
                  i32.const 0
                  i32.store offset=408
                  local.get 4
                  i32.const 0
                  i32.store offset=340
                  local.get 4
                  i32.const 0
                  i32.store offset=272
                  local.get 4
                  i32.const 0
                  i32.store offset=204
                  local.get 4
                  i32.const 0
                  i32.store offset=136
                  local.get 4
                  i32.const 0
                  i32.store offset=68
                  local.get 4
                  i32.const 0
                  i32.store
                  local.get 4
                  i32.const 544
                  i32.add
                  local.tee 4
                  local.get 3
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 2
              local.get 1
              i32.store offset=8
              i32.const 0
              local.set 4
              block  ;; label = @6
                block  ;; label = @7
                  local.get 13
                  i32.const 0
                  i32.gt_s
                  if  ;; label = @8
                    loop  ;; label = @9
                      local.get 7
                      local.get 4
                      i32.const 68
                      i32.mul
                      i32.add
                      local.tee 1
                      i32.load
                      if  ;; label = @10
                        local.get 2
                        local.get 1
                        i32.const 4
                        i32.add
                        call $fn_4582
                      end
                      local.get 4
                      i32.const 1
                      i32.add
                      local.tee 4
                      local.get 13
                      i32.ne
                      br_if 0 (;@9;)
                      br 2 (;@7;)
                    end
                    unreachable
                  end
                  local.get 7
                  i32.eqz
                  br_if 1 (;@6;)
                end
                local.get 7
                i32.const 4
                i32.sub
                local.tee 4
                i32.load
                local.tee 1
                if  ;; label = @7
                  local.get 7
                  local.get 1
                  i32.const 68
                  i32.mul
                  i32.add
                  local.set 3
                  loop  ;; label = @8
                    local.get 3
                    i32.const 68
                    i32.sub
                    local.tee 1
                    i32.load
                    if  ;; label = @9
                      local.get 3
                      i32.const -64
                      i32.add
                      call $fn_1943
                      local.get 1
                      i32.const 0
                      i32.store
                    end
                    local.get 1
                    local.tee 3
                    local.get 7
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 4
                call $free
              end
            end
            local.get 2
            local.get 6
            call $fn_4582
            local.get 6
            i32.load offset=52
            local.tee 1
            if  ;; label = @5
              local.get 1
              local.tee 2
              local.get 6
              i32.load offset=56
              local.tee 4
              i32.ne
              if  ;; label = @6
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 4
                    i32.const 4
                    i32.sub
                    local.tee 4
                    i32.load
                    local.tee 2
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 2
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 2
                    local.get 2
                    i32.load
                    i32.load offset=8
                    call_indirect (type 0)
                  end
                  local.get 1
                  local.get 4
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 6
                i32.load offset=52
                local.set 2
              end
              local.get 6
              local.get 1
              i32.store offset=56
              local.get 6
              i32.load offset=60
              drop
              local.get 2
              call $free
            end
            block  ;; label = @5
              local.get 6
              i32.load8_u offset=48
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 6
              i32.load offset=36
              local.tee 1
              if  ;; label = @6
                local.get 6
                local.get 1
                i32.store offset=40
                local.get 6
                i32.load offset=44
                drop
                local.get 1
                call $free
              end
              local.get 6
              i32.load offset=20
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 6
              local.get 1
              i32.store offset=24
              local.get 6
              i32.load offset=28
              drop
              local.get 1
              call $free
            end
            local.get 6
            i32.load
            local.tee 1
            if  ;; label = @5
              local.get 1
              local.tee 2
              local.get 6
              i32.load offset=4
              local.tee 4
              i32.ne
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 1
                  local.get 4
                  i32.const 4
                  i32.sub
                  call $fn_209
                  local.tee 4
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 6
                i32.load
                local.set 2
              end
              local.get 6
              local.get 1
              i32.store offset=4
              local.get 6
              i32.load offset=8
              drop
              local.get 2
              call $free
            end
            local.get 6
            i32.const -64
            i32.sub
            global.set 0
            local.get 5
            i32.load offset=8
            local.tee 1
            if  ;; label = @5
              local.get 1
              local.tee 6
              local.get 5
              i32.load offset=12
              local.tee 7
              i32.ne
              if  ;; label = @6
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 7
                    i32.const 4
                    i32.sub
                    local.tee 7
                    i32.load
                    local.tee 2
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 2
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 2
                    local.get 2
                    i32.load
                    i32.load offset=8
                    call_indirect (type 0)
                  end
                  local.get 1
                  local.get 7
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 5
                i32.load offset=8
                local.set 6
              end
              local.get 5
              local.get 1
              i32.store offset=12
              local.get 5
              i32.load offset=16
              drop
              local.get 6
              call $free
            end
            block  ;; label = @5
              local.get 5
              i32.load8_u offset=68
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 5
              i32.load offset=56
              local.tee 1
              if  ;; label = @6
                local.get 5
                local.get 1
                i32.store offset=60
                local.get 5
                i32.load offset=64
                drop
                local.get 1
                call $free
              end
              local.get 5
              i32.load offset=40
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 5
              local.get 1
              i32.store offset=44
              local.get 5
              i32.load offset=48
              drop
              local.get 1
              call $free
            end
            local.get 5
            i32.load offset=20
            local.tee 1
            if  ;; label = @5
              local.get 1
              local.tee 2
              local.get 5
              i32.load offset=24
              local.tee 7
              i32.ne
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 1
                  local.get 7
                  i32.const 4
                  i32.sub
                  call $fn_209
                  local.tee 7
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 5
                i32.load offset=20
                local.set 2
              end
              local.get 5
              local.get 1
              i32.store offset=24
              local.get 5
              i32.load offset=28
              drop
              local.get 2
              call $free
            end
            local.get 0
            local.get 11
            i32.store offset=8
            local.get 0
            local.get 9
            i32.store offset=4
            local.get 0
            local.get 8
            i32.store
            i32.const 0
            local.set 8
            i32.const 0
            local.set 9
          end
          local.get 12
          i32.const 1
          i32.atomic.rmw.add
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 12
            i32.const 1
            call $fn_255
          end
          local.get 8
          i32.eqz
          br_if 0 (;@3;)
          local.get 8
          local.get 9
          i32.ne
          if  ;; label = @4
            loop  ;; label = @5
              block  ;; label = @6
                local.get 9
                i32.const 4
                i32.sub
                local.tee 9
                i32.load
                local.tee 0
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 0
                local.get 0
                i32.load
                i32.load offset=8
                call_indirect (type 0)
              end
              local.get 8
              local.get 9
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 8
          call $free
        end
        block  ;; label = @3
          local.get 5
          i32.load8_u offset=140
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 5
          i32.load offset=128
          local.tee 0
          if  ;; label = @4
            local.get 5
            local.get 0
            i32.store offset=132
            local.get 5
            i32.load offset=136
            drop
            local.get 0
            call $free
          end
          local.get 5
          i32.load offset=112
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          local.get 0
          i32.store offset=116
          local.get 5
          i32.load offset=120
          drop
          local.get 0
          call $free
        end
        local.get 5
        i32.load offset=92
        local.tee 0
        if  ;; label = @3
          local.get 0
          local.tee 6
          local.get 5
          i32.load offset=96
          local.tee 7
          i32.ne
          if  ;; label = @4
            loop  ;; label = @5
              local.get 0
              local.get 7
              i32.const 4
              i32.sub
              call $fn_209
              local.tee 7
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 5
            i32.load offset=92
            local.set 6
          end
          local.get 5
          local.get 0
          i32.store offset=96
          local.get 5
          i32.load offset=100
          drop
          local.get 6
          call $free
        end
        local.get 5
        i32.const 144
        i32.add
        global.set 0
        return
      end
      call $fn_225
      unreachable
    end
    call $fn_237
    unreachable)
  ;; Function 1943
  ;; Public source: std::__2::pair<skia::textlayout::FontCollection::FaceCache::FamilyKey, std::__2::vector<sk_sp<SkTypeface>, std::__2::allocator<sk_sp<SkTypeface>>>>::~pair() | modules/skparagraph/src/FontCollection.cpp | match: close
  ;; Direct callers in the API: pencil_font_collection_clear_caches
  (func $fn_1943 (type 0) (param i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=52
    local.tee 2
    if  ;; label = @1
      local.get 2
      local.tee 1
      local.get 0
      i32.load offset=56
      local.tee 3
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.const 4
            i32.sub
            local.tee 3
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
          local.get 2
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 0
        i32.load offset=52
        local.set 1
      end
      local.get 0
      local.get 2
      i32.store offset=56
      local.get 0
      i32.load offset=60
      drop
      local.get 1
      call $free
    end
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=48
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=36
      local.tee 1
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.store offset=40
        local.get 0
        i32.load offset=44
        drop
        local.get 1
        call $free
      end
      local.get 0
      i32.load offset=20
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.store offset=24
      local.get 0
      i32.load offset=28
      drop
      local.get 1
      call $free
    end
    local.get 0
    i32.load
    local.tee 2
    if  ;; label = @1
      local.get 2
      local.tee 1
      local.get 0
      i32.load offset=4
      local.tee 3
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          local.get 2
          local.get 3
          i32.const 4
          i32.sub
          call $fn_209
          local.tee 3
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 0
        i32.load
        local.set 1
      end
      local.get 0
      local.get 2
      i32.store offset=4
      local.get 0
      i32.load offset=8
      drop
      local.get 1
      call $free
    end)
  ;; Function 1944
  ;; Public source: hb_buffer_create_similar | third_party/externals/harfbuzz/src/hb-buffer.cc | match: likely
  (func $fn_1944 (type 1) (param i32) (result i32)
    (local i32 i32)
    call $fn_3096
    local.tee 1
    i32.load offset=12
    call $fn_1945
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.atomic.load
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 1
    local.get 2
    i32.store offset=12
    local.get 1
    local.get 0
    v128.load offset=16 align=8
    v128.store offset=16 align=8
    local.get 1
    local.get 0
    i32.load offset=32
    i32.store offset=32
    local.get 1
    local.get 0
    i32.load offset=36
    i32.store offset=36
    local.get 1)
  ;; Function 1945
  ;; Public source: hb_unicode_funcs_destroy | third_party/externals/harfbuzz/src/hb-unicode.cc | match: likely
  (func $fn_1945 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.atomic.load
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const -57005
      i32.atomic.store
      local.get 0
      i32.atomic.load offset=8
      local.tee 1
      if  ;; label = @2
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
      i32.load offset=80
      local.tee 1
      if  ;; label = @2
        local.get 0
        i32.load offset=48
        local.get 1
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=84
      local.tee 1
      if  ;; label = @2
        local.get 0
        i32.load offset=52
        local.get 1
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=88
      local.tee 1
      if  ;; label = @2
        local.get 0
        i32.load offset=56
        local.get 1
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=92
      local.tee 1
      if  ;; label = @2
        local.get 0
        i32.load offset=60
        local.get 1
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=96
      local.tee 1
      if  ;; label = @2
        local.get 0
        i32.load offset=64
        local.get 1
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=100
      local.tee 1
      if  ;; label = @2
        local.get 0
        i32.load offset=68
        local.get 1
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=104
      local.tee 1
      if  ;; label = @2
        local.get 0
        i32.load offset=72
        local.get 1
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=108
      local.tee 1
      if  ;; label = @2
        local.get 0
        i32.load offset=76
        local.get 1
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=12
      call $fn_1945
      local.get 0
      call $free
    end)
  ;; Function 1946
  ;; Public source: hb_face_get_table_tags | third_party/externals/harfbuzz/src/hb-face.cc | match: exact
  (func $fn_1946 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32)
    block (result i32)  ;; label = @1
      local.get 0
      i32.load offset=36
      local.tee 4
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.get 2
        i32.eqz
        br_if 1 (;@1;)
        drop
        local.get 2
        i32.const 0
        i32.store
        i32.const 0
        return
      end
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      local.get 0
      i32.load offset=40
      local.get 4
      call_indirect (type 10)
    end)
  ;; Function 1947
  ;; Public source: OT::BaseCoordFormat3::sanitize(hb_sanitize_context_t*) const | third_party/externals/harfbuzz/src/hb-ot-layout.cc (shared by several files) | match: close
  (func $fn_1947 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.load offset=12
      local.tee 3
      local.get 0
      local.get 1
      i32.load offset=4
      local.tee 4
      i32.sub
      i32.lt_u
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=8
      local.tee 5
      local.get 0
      i32.sub
      i32.const 6
      i32.lt_u
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.const 4
      i32.add
      local.tee 2
      local.get 4
      i32.sub
      i32.lt_u
      br_if 0 (;@1;)
      local.get 5
      local.get 2
      i32.sub
      i32.const 2
      i32.lt_u
      br_if 0 (;@1;)
      i32.const 1
      local.set 3
      block  ;; label = @2
        local.get 2
        i32.load16_u align=1
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=12
        local.tee 4
        local.get 0
        local.get 2
        i32.const 8
        i32.shl
        local.get 2
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        i32.add
        local.tee 0
        i32.const 4
        i32.add
        local.tee 2
        local.get 1
        i32.load offset=4
        local.tee 5
        i32.sub
        i32.lt_u
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=8
        local.tee 6
        local.get 2
        i32.sub
        i32.const 2
        i32.lt_u
        br_if 1 (;@1;)
        local.get 2
        i32.load16_u align=1
        local.tee 2
        i32.const 8
        i32.shl
        local.get 2
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        local.tee 2
        i32.const 1
        i32.sub
        i32.const 3
        i32.ge_u
        if  ;; label = @3
          local.get 2
          i32.const 32768
          i32.ne
          br_if 1 (;@2;)
          local.get 0
          local.get 5
          i32.sub
          local.get 4
          i32.le_u
          local.get 6
          local.get 0
          i32.sub
          i32.const 5
          i32.gt_u
          i32.and
          return
        end
        local.get 4
        local.get 0
        local.get 5
        i32.sub
        i32.lt_u
        br_if 1 (;@1;)
        i32.const 6
        local.set 4
        local.get 6
        local.get 0
        i32.sub
        local.tee 5
        i32.const 6
        i32.lt_u
        br_if 1 (;@1;)
        local.get 0
        i32.load16_u offset=2 align=1
        local.tee 3
        i32.const 8
        i32.shl
        local.get 3
        i32.const 8
        i32.shr_u
        i32.or
        local.tee 6
        i32.const 65535
        i32.and
        local.get 0
        i32.load16_u align=1
        local.tee 0
        i32.const 8
        i32.shl
        local.get 0
        i32.const 8
        i32.shr_u
        i32.or
        local.tee 0
        i32.const 65535
        i32.and
        i32.ge_u
        if  ;; label = @3
          i32.const 0
          local.set 3
          local.get 5
          local.get 6
          local.get 0
          i32.sub
          i32.const 65535
          i32.and
          i32.const 4
          local.get 2
          i32.sub
          i32.shr_u
          i32.const 1
          i32.shl
          i32.const 8
          i32.add
          local.tee 4
          i32.lt_u
          br_if 1 (;@2;)
        end
        local.get 1
        local.get 1
        i32.load offset=16
        local.get 4
        i32.sub
        local.tee 0
        i32.store offset=16
        local.get 0
        i32.const 0
        i32.gt_s
        local.set 3
      end
      local.get 3
      return
    end
    i32.const 0)
  ;; Function 1948
  ;; Public source: OT::intersects_class(hb_set_t const*, unsigned int, void const*, void*) | third_party/externals/harfbuzz/src/hb-ot-layout.cc (shared by several files) | match: exact
  ;; Initial table slot: 4674, 6504
  (func $fn_1948 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    local.get 1
    i32.store offset=12
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.load offset=32
        local.tee 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        local.get 1
        i32.const 506952113
        i32.mul
        i32.const 1073741823
        i32.and
        local.get 3
        i32.load offset=28
        i32.rem_u
        local.tee 4
        i32.const 12
        i32.mul
        i32.add
        local.tee 7
        i32.load offset=4
        local.tee 8
        i32.const 2
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 7
        i32.load
        i32.ne
        if  ;; label = @3
          local.get 3
          i32.load offset=24
          local.set 9
          i32.const 0
          local.set 7
          loop  ;; label = @4
            local.get 5
            local.get 7
            i32.const 1
            i32.add
            local.tee 7
            local.get 4
            i32.add
            local.get 9
            i32.and
            local.tee 4
            i32.const 12
            i32.mul
            i32.add
            local.tee 10
            i32.load offset=4
            local.tee 8
            i32.const 2
            i32.and
            i32.eqz
            br_if 2 (;@2;)
            local.get 10
            i32.load
            local.get 1
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 8
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        local.get 4
        i32.const 12
        i32.mul
        i32.add
        i32.load offset=8
        i32.const 0
        i32.ne
        br 1 (;@1;)
      end
      i32.const 0
      local.set 4
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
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
            i32.const 1
            i32.sub
            br_table 0 (;@4;) 1 (;@3;) 2 (;@2;)
          end
          local.get 2
          local.get 0
          local.get 1
          i32.const 65535
          i32.and
          call $fn_1013
          local.set 4
          br 1 (;@2;)
        end
        local.get 2
        local.get 0
        local.get 1
        i32.const 65535
        i32.and
        call $fn_1012
        local.set 4
      end
      local.get 6
      local.get 4
      i32.store8 offset=11
      local.get 1
      i32.const -1640531535
      i32.mul
      local.set 0
      i32.const 0
      local.set 2
      local.get 3
      i32.load8_u offset=12
      i32.const 1
      i32.eq
      if  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.load offset=24
          local.get 3
          i32.load offset=20
          local.tee 1
          i32.const 1
          i32.shr_u
          local.get 1
          i32.add
          i32.le_u
          if  ;; label = @4
            local.get 3
            i32.const 0
            call $fn_526
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 3
          i32.load offset=32
          local.tee 4
          local.get 0
          i32.const 1073741823
          i32.and
          local.tee 7
          local.get 3
          i32.load offset=28
          i32.rem_u
          local.tee 1
          i32.const 12
          i32.mul
          i32.add
          local.tee 5
          i32.load offset=4
          local.tee 8
          i32.const 2
          i32.and
          if (result i32)  ;; label = @4
            local.get 3
            i32.load offset=24
            local.set 9
            local.get 6
            i32.load offset=12
            local.set 10
            i32.const -1
            local.set 0
            loop  ;; label = @5
              local.get 5
              i32.load
              local.get 10
              i32.ne
              if  ;; label = @6
                local.get 0
                local.get 0
                local.get 1
                local.get 0
                i32.const -1
                i32.ne
                select
                local.get 8
                i32.const 1
                i32.and
                select
                local.set 0
                local.get 4
                local.get 9
                local.get 2
                i32.const 1
                i32.add
                local.tee 2
                local.get 1
                i32.add
                i32.and
                local.tee 1
                i32.const 12
                i32.mul
                i32.add
                local.tee 5
                i32.load offset=4
                local.tee 8
                i32.const 2
                i32.and
                br_if 1 (;@5;)
              end
            end
            local.get 1
            local.get 0
            local.get 0
            i32.const -1
            i32.eq
            select
          else
            local.get 1
          end
          i32.const 12
          i32.mul
          local.get 4
          i32.add
          local.tee 0
          i32.load8_u offset=4
          i32.const 2
          i32.and
          if  ;; label = @4
            local.get 3
            local.get 3
            i32.load offset=20
            i32.const 1
            i32.sub
            i32.store offset=20
            local.get 3
            local.get 3
            i32.load offset=16
            local.get 0
            i32.load offset=4
            i32.const 1
            i32.and
            i32.sub
            i32.store offset=16
          end
          local.get 0
          local.get 6
          i32.load offset=12
          i32.store
          local.get 6
          i32.load8_u offset=11
          local.set 1
          local.get 0
          local.get 7
          i32.const 2
          i32.shl
          i32.const 3
          i32.or
          i32.store offset=4
          local.get 0
          local.get 1
          i32.store offset=8
          local.get 3
          local.get 3
          i32.load offset=20
          i32.const 1
          i32.add
          local.tee 0
          i32.store offset=20
          local.get 3
          local.get 3
          i32.load offset=16
          i32.const 1
          i32.add
          i32.store offset=16
          local.get 2
          local.get 3
          i32.load16_u offset=14
          i32.le_u
          br_if 0 (;@3;)
          local.get 3
          i32.load offset=24
          local.tee 1
          local.get 0
          i32.const 3
          i32.shl
          i32.ge_u
          br_if 0 (;@3;)
          local.get 3
          local.get 1
          i32.const 8
          i32.sub
          call $fn_526
          drop
        end
      end
      local.get 6
      i32.load8_u offset=11
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0
    i32.const 1
    i32.and)
  ;; Function 1949
  (func $fn_1949 (type 36) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 160
    i32.sub
    local.tee 10
    global.set 0
    local.get 10
    i32.const 1
    i32.atomic.store offset=56
    local.get 10
    i32.const 1
    i32.atomic.store8 offset=60
    local.get 10
    i32.const 0
    i32.atomic.store offset=64
    local.get 10
    i32.const 0
    i32.store offset=72
    local.get 10
    i32.const 1
    i32.store8 offset=68
    local.get 10
    i32.const 0
    i32.atomic.store offset=76
    local.get 10
    i32.const 0
    i32.store8 offset=104
    local.get 10
    i64.const 0
    i64.store offset=96 align=4
    local.get 10
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=80 align=4
    local.get 10
    i32.const 1
    i32.atomic.store offset=4
    local.get 10
    i32.const 1
    i32.atomic.store8 offset=8
    local.get 10
    i32.const 0
    i32.atomic.store offset=12
    local.get 10
    i32.const 0
    i32.store offset=20
    local.get 10
    i32.const 1
    i32.store8 offset=16
    local.get 10
    i32.const 0
    i32.atomic.store offset=24
    local.get 10
    i32.const 0
    i32.store8 offset=52
    local.get 10
    i64.const 0
    i64.store offset=44 align=4
    local.get 10
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=28 align=4
    block  ;; label = @1
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 10
      i32.const 16
      i32.add
      local.set 15
      local.get 10
      i32.const 68
      i32.add
      local.set 18
      local.get 0
      i32.const -64
      i32.sub
      local.set 16
      local.get 1
      local.get 6
      i32.const 3
      i32.eq
      i32.add
      local.set 22
      i64.const 1
      local.get 5
      i32.const 63
      i32.and
      i64.extend_i32_u
      i64.shl
      local.set 28
      local.get 6
      i32.const 1
      i32.sub
      local.set 23
      local.get 5
      i32.const 6
      i32.shr_u
      i32.const 7
      i32.and
      i32.const 3
      i32.shl
      local.set 24
      loop  ;; label = @2
        block  ;; label = @3
          local.get 1
          local.get 4
          local.get 19
          i32.const 2
          i32.shl
          i32.add
          local.tee 25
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
          local.tee 14
          i32.le_u
          br_if 0 (;@3;)
          local.get 14
          i32.const 9
          i32.shr_u
          local.set 13
          local.get 10
          i32.load offset=88
          local.set 21
          block  ;; label = @4
            block (result i32)  ;; label = @5
              i32.const 0
              block (result i32)  ;; label = @6
                block  ;; label = @7
                  local.get 10
                  i32.load offset=84
                  local.tee 11
                  local.get 10
                  i32.atomic.load offset=76
                  local.tee 12
                  i32.le_u
                  br_if 0 (;@7;)
                  local.get 21
                  local.get 12
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 12
                  i32.load
                  local.get 13
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 10
                  i32.load offset=100
                  local.get 12
                  i32.load offset=4
                  i32.const 72
                  i32.mul
                  i32.add
                  br 1 (;@6;)
                end
                i32.const 0
                local.get 11
                i32.const 0
                i32.le_s
                br_if 1 (;@5;)
                drop
                local.get 11
                i32.const 1
                i32.sub
                local.set 11
                i32.const 0
                local.set 12
                block  ;; label = @7
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 21
                      local.get 11
                      local.get 12
                      i32.add
                      i32.const 1
                      i32.shr_u
                      local.tee 17
                      i32.const 3
                      i32.shl
                      i32.add
                      local.tee 26
                      i32.load
                      local.tee 27
                      local.get 13
                      i32.gt_s
                      if  ;; label = @10
                        local.get 17
                        i32.const 1
                        i32.sub
                        local.set 11
                        br 1 (;@9;)
                      end
                      local.get 13
                      local.get 27
                      i32.eq
                      br_if 2 (;@7;)
                      local.get 17
                      i32.const 1
                      i32.add
                      local.set 12
                    end
                    local.get 11
                    local.get 12
                    i32.ge_s
                    br_if 0 (;@8;)
                  end
                  i32.const 0
                  br 2 (;@5;)
                end
                local.get 10
                local.get 17
                i32.atomic.store offset=76
                local.get 10
                i32.load offset=100
                local.get 26
                i32.load offset=4
                i32.const 72
                i32.mul
                i32.add
              end
              local.tee 11
              i32.eqz
              br_if 0 (;@5;)
              drop
              local.get 11
              local.get 14
              i32.const 3
              i32.shr_u
              i32.const 56
              i32.and
              i32.add
              i64.load offset=8
              local.get 14
              i32.const 63
              i32.and
              i64.extend_i32_u
              i64.shr_u
              i32.wrap_i64
              i32.const 1
              i32.and
            end
            local.get 10
            i32.load8_u offset=104
            i32.ne
            local.tee 13
            br_if 0 (;@4;)
            local.get 15
            i32.const 0
            call $fn_473
            drop
            local.get 10
            i32.load8_u offset=16
            local.tee 11
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 10
              i32.const 0
              i32.store8 offset=52
              local.get 10
              i32.const 0
              i32.store offset=20
            end
            local.get 20
            i32.eqz
            if  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 23
                    br_table 0 (;@8;) 1 (;@7;) 2 (;@6;) 4 (;@4;)
                  end
                  local.get 10
                  i32.load8_u offset=52
                  i32.const 1
                  i32.eq
                  if  ;; label = @8
                    local.get 15
                    local.get 5
                    call $fn_265
                    br 4 (;@4;)
                  end
                  local.get 5
                  i32.const -1
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 11
                  i32.eqz
                  br_if 3 (;@4;)
                  local.get 10
                  i32.const -1
                  i32.store offset=20
                  local.get 15
                  local.get 5
                  call $fn_243
                  local.tee 11
                  i32.eqz
                  br_if 3 (;@4;)
                  local.get 11
                  local.get 24
                  i32.add
                  local.tee 12
                  local.get 12
                  i64.load offset=8
                  local.get 28
                  i64.or
                  i64.store offset=8
                  local.get 11
                  i32.const -1
                  i32.store
                  br 3 (;@4;)
                end
                local.get 0
                i32.load offset=72
                local.get 0
                i32.load offset=68
                local.tee 11
                i32.const 52
                i32.mul
                i32.add
                i32.const 52
                i32.sub
                local.get 0
                i32.load offset=8
                local.get 11
                select
                local.get 7
                local.get 5
                local.get 10
                i32.const 4
                i32.add
                local.get 9
                local.get 8
                call_indirect (type 9)
                br 2 (;@4;)
              end
              local.get 15
              local.get 0
              i32.load offset=72
              local.get 0
              i32.load offset=68
              local.tee 11
              i32.const 52
              i32.mul
              i32.add
              i32.const 52
              i32.sub
              local.get 0
              i32.load offset=8
              local.get 11
              select
              local.tee 11
              i32.const 12
              i32.add
              call $fn_749
              local.get 10
              i32.load8_u offset=16
              i32.const 1
              i32.ne
              br_if 1 (;@4;)
              local.get 10
              local.get 11
              i32.load8_u offset=48
              i32.store8 offset=52
              br 1 (;@4;)
            end
            local.get 14
            i32.const 1
            i32.sub
            local.set 11
            local.get 0
            i32.load offset=8
            local.get 6
            i32.const 1
            i32.eq
            if (result i32)  ;; label = @5
              local.get 2
            else
              local.get 2
              local.get 11
              i32.const 1
              i32.shl
              i32.add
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
              local.set 11
              local.get 7
            end
            local.get 11
            local.get 10
            i32.const 4
            i32.add
            local.get 9
            local.get 8
            call_indirect (type 9)
          end
          block  ;; label = @4
            local.get 10
            i32.load8_u offset=104
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 18
              local.get 14
              call $fn_265
              br 1 (;@4;)
            end
            local.get 10
            i32.load8_u offset=68
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 10
            i32.const -1
            i32.store offset=72
            local.get 18
            local.get 14
            call $fn_243
            local.tee 11
            i32.eqz
            br_if 0 (;@4;)
            local.get 11
            local.get 14
            i32.const 3
            i32.shr_u
            i32.const 56
            i32.and
            i32.add
            local.tee 12
            local.get 12
            i64.load offset=8
            i64.const 1
            local.get 14
            i32.const 63
            i32.and
            i64.extend_i32_u
            i64.shl
            i64.or
            i64.store offset=8
            local.get 11
            i32.const -1
            i32.store
          end
          block  ;; label = @4
            local.get 16
            local.get 0
            i32.load offset=68
            i32.const 1
            i32.add
            i32.const 0
            call $fn_1095
            i32.eqz
            if  ;; label = @5
              i32.const 1858944
              local.tee 11
              i32.const 810032
              v128.load
              v128.store
              i32.const 1858992
              i32.const 810080
              i32.load
              i32.store
              i32.const 1858976
              i32.const 810064
              v128.load
              v128.store
              i32.const 1858960
              i32.const 810048
              v128.load
              v128.store
              br 1 (;@4;)
            end
            local.get 0
            i32.load offset=72
            local.get 0
            i32.load offset=68
            i32.const 52
            i32.mul
            i32.add
            i32.const 52
            i32.sub
            local.set 11
          end
          local.get 16
          i32.load
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 11
          i32.eqz
          br_if 2 (;@1;)
          block  ;; label = @4
            local.get 13
            i32.eqz
            if  ;; label = @5
              local.get 11
              i32.load8_u offset=12
              i32.const 1
              i32.ne
              br_if 1 (;@4;)
              local.get 10
              i32.load8_u offset=16
              i32.const 1
              i32.and
              i32.eqz
              br_if 1 (;@4;)
              local.get 11
              i32.load8_u offset=48
              local.set 13
              local.get 11
              local.get 10
              i32.load8_u offset=52
              i32.store8 offset=48
              local.get 10
              local.get 13
              i32.store8 offset=52
              local.get 11
              i32.const 12
              i32.add
              local.get 15
              call $fn_2372
              br 1 (;@4;)
            end
            local.get 11
            i32.const 12
            i32.add
            local.get 0
            i32.load offset=8
            local.tee 13
            i32.const 12
            i32.add
            call $fn_749
            local.get 11
            i32.load8_u offset=12
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 11
            local.get 13
            i32.load8_u offset=48
            i32.store8 offset=48
          end
          block  ;; label = @4
            local.get 0
            i32.load offset=80
            local.tee 13
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=76
            local.tee 12
            i32.eqz
            br_if 0 (;@4;)
            local.get 25
            i32.load16_u offset=2 align=1
            local.set 11
            local.get 0
            local.get 13
            i32.const 1
            i32.sub
            i32.store offset=80
            local.get 0
            local.get 11
            i32.const 8
            i32.shl
            local.get 11
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            local.get 10
            i32.const 56
            i32.add
            local.get 14
            local.get 22
            local.get 12
            call_indirect (type 9)
            local.get 0
            local.get 0
            i32.load offset=80
            i32.const 1
            i32.add
            i32.store offset=80
          end
          local.get 0
          i32.load offset=68
          i32.eqz
          br_if 0 (;@3;)
          local.get 10
          i32.const 108
          i32.add
          local.tee 11
          local.get 16
          call $fn_1314
          local.get 11
          call $fn_267
          local.get 10
          i32.load offset=144
          i32.const 1
          i32.sub
          i32.const -3
          i32.le_u
          if  ;; label = @4
            local.get 10
            i32.const 0
            i32.store offset=148
            local.get 10
            i32.load offset=152
            call $free
          end
          local.get 10
          i32.const 0
          i32.store offset=152
          local.get 10
          i64.const 0
          i64.store offset=144 align=4
          local.get 10
          i32.load offset=132
          i32.const 1
          i32.sub
          i32.const -3
          i32.gt_u
          br_if 0 (;@3;)
          local.get 10
          i32.const 0
          i32.store offset=136
          local.get 10
          i32.load offset=140
          call $free
        end
        local.get 19
        i32.const 1
        i32.add
        local.tee 19
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 10
    i32.const 4
    i32.add
    call $fn_267
    local.get 10
    i32.load offset=40
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 10
      i32.const 0
      i32.store offset=44
      local.get 10
      i32.load offset=48
      call $free
    end
    local.get 10
    i32.const 0
    i32.store offset=48
    local.get 10
    i64.const 0
    i64.store offset=40 align=4
    local.get 10
    i32.load offset=28
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 10
      i32.const 0
      i32.store offset=32
      local.get 10
      i32.load offset=36
      call $free
    end
    local.get 10
    i32.const 56
    i32.add
    call $fn_267
    local.get 10
    i32.load offset=92
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 10
      i32.const 0
      i32.store offset=96
      local.get 10
      i32.load offset=100
      call $free
    end
    local.get 10
    i32.const 0
    i32.store offset=100
    local.get 10
    i64.const 0
    i64.store offset=92 align=4
    local.get 10
    i32.load offset=80
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 10
      i32.const 0
      i32.store offset=84
      local.get 10
      i32.load offset=88
      call $free
    end
    local.get 10
    i32.const 160
    i32.add
    global.set 0)
  ;; Function 1950
  ;; Public source: bool hb_hashmap_t<unsigned int, hb::unique_ptr<hb_set_t>, false>::set_with_hash<unsigned int const&, hb::unique_ptr<hb_set_t>>(unsigned int const&, unsigned int, hb::unique_ptr<hb_set_t>&&, bool) | third_party/externals/harfbuzz/src/hb-ot-layout.cc (shared by several files) | match: exact
  (func $fn_1950 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load8_u offset=12
    i32.const 1
    i32.ne
    if  ;; label = @1
      i32.const 0
      return
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=24
      local.get 0
      i32.load offset=20
      local.tee 4
      i32.const 1
      i32.shr_u
      local.get 4
      i32.add
      i32.le_u
      if  ;; label = @2
        i32.const 0
        local.set 4
        local.get 0
        i32.const 0
        call $fn_4686
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=32
      local.tee 5
      local.get 2
      i32.const 1073741823
      i32.and
      local.tee 9
      local.get 0
      i32.load offset=28
      i32.rem_u
      local.tee 2
      i32.const 12
      i32.mul
      i32.add
      local.tee 6
      i32.load offset=4
      local.tee 7
      i32.const 2
      i32.and
      if (result i32)  ;; label = @2
        local.get 0
        i32.load offset=24
        local.set 10
        local.get 1
        i32.load
        local.set 11
        i32.const -1
        local.set 4
        loop  ;; label = @3
          local.get 6
          i32.load
          local.get 11
          i32.ne
          if  ;; label = @4
            local.get 4
            local.get 4
            local.get 2
            local.get 4
            i32.const -1
            i32.ne
            select
            local.get 7
            i32.const 1
            i32.and
            select
            local.set 4
            local.get 5
            local.get 10
            local.get 8
            i32.const 1
            i32.add
            local.tee 8
            local.get 2
            i32.add
            i32.and
            local.tee 2
            i32.const 12
            i32.mul
            i32.add
            local.tee 6
            i32.load offset=4
            local.tee 7
            i32.const 2
            i32.and
            br_if 1 (;@3;)
          end
        end
        local.get 2
        local.get 4
        local.get 4
        i32.const -1
        i32.eq
        select
      else
        local.get 2
      end
      i32.const 12
      i32.mul
      local.get 5
      i32.add
      local.tee 2
      i32.load8_u offset=4
      i32.const 2
      i32.and
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load offset=20
        i32.const 1
        i32.sub
        i32.store offset=20
        local.get 0
        local.get 0
        i32.load offset=16
        local.get 2
        i32.load offset=4
        i32.const 1
        i32.and
        i32.sub
        i32.store offset=16
      end
      local.get 2
      local.get 1
      i32.load
      i32.store
      local.get 2
      i32.load offset=8
      call $fn_440
      local.get 2
      local.get 3
      i32.load
      i32.store offset=8
      local.get 3
      i32.const 0
      i32.store
      local.get 2
      local.get 9
      i32.const 2
      i32.shl
      i32.const 3
      i32.or
      i32.store offset=4
      i32.const 1
      local.set 4
      local.get 0
      local.get 0
      i32.load offset=20
      i32.const 1
      i32.add
      local.tee 1
      i32.store offset=20
      local.get 0
      local.get 0
      i32.load offset=16
      i32.const 1
      i32.add
      i32.store offset=16
      local.get 8
      local.get 0
      i32.load16_u offset=14
      i32.le_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=24
      local.tee 2
      local.get 1
      i32.const 3
      i32.shl
      i32.ge_u
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      i32.const 8
      i32.sub
      call $fn_4686
      drop
    end
    local.get 4)
  ;; Function 1951
  ;; Public source: void hb_buffer_t::collect_codepoints<hb_bit_set_t>(hb_bit_set_t&) const | third_party/externals/harfbuzz/src/hb-aat-layout.cc (shared by several files) | match: exact
  (func $fn_1951 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.const 0
    call $fn_473
    drop
    block  ;; label = @1
      local.get 1
      i32.load8_u
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.const 0
      i32.store offset=4
      local.get 0
      i32.load offset=72
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.set 2
      local.get 1
      i32.const -1
      i32.store offset=4
      local.get 1
      local.get 2
      i32.load
      local.tee 0
      call $fn_243
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 3
        i32.const 8
        i32.add
        local.set 6
        local.get 0
        i32.const -512
        i32.and
        local.tee 7
        i32.const 512
        i32.add
        local.set 8
        local.get 2
        local.set 4
        loop  ;; label = @3
          local.get 0
          i32.const -1
          i32.ne
          if  ;; label = @4
            local.get 6
            local.get 0
            i32.const 3
            i32.shr_u
            i32.const 56
            i32.and
            i32.add
            local.tee 2
            local.get 2
            i64.load
            i64.const 1
            local.get 0
            i32.const 63
            i32.and
            i64.extend_i32_u
            i64.shl
            i64.or
            i64.store
            local.get 3
            i32.const -1
            i32.store
          end
          local.get 5
          i32.const 1
          i32.sub
          local.tee 5
          i32.eqz
          br_if 2 (;@1;)
          local.get 4
          i32.const 20
          i32.add
          local.set 2
          local.get 4
          i32.load offset=20
          local.tee 0
          local.get 7
          i32.ge_u
          if  ;; label = @4
            local.get 2
            local.set 4
            local.get 0
            local.get 8
            i32.lt_u
            br_if 1 (;@3;)
          end
        end
        local.get 1
        local.get 0
        call $fn_243
        local.tee 3
        br_if 0 (;@2;)
      end
    end)
  ;; Function 1952
  ;; Public source: OT::hb_ot_layout_lookup_accelerator_t::fini() | third_party/externals/harfbuzz/src/hb-ot-layout.cc | match: exact
  (func $fn_1952 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.load offset=24
    if  ;; label = @1
      local.get 0
      i32.const 48
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 2
        local.get 1
        i32.const 48
        i32.mul
        i32.add
        i32.load
        call $free
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 0
        i32.load offset=24
        i32.lt_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 1953
  ;; Public source: _hb_ot_shaper_font_data_destroy | third_party/externals/harfbuzz/src/hb-ot-shape.cc | match: exact
  ;; Direct call path from pencil_font_collection_clear_caches
  (func $via_font_collection_clear_caches_1953 (type 0) (param i32)
    block  ;; label = @1
      local.get 0
      i32.const 810032
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      call $free
    end)
  ;; Function 1954
  ;; Public source: SkRect::setBoundsCheck(SkSpan<SkPoint const, 4294967295ul>) | src/core/SkRect.cpp | match: exact
  ;; Direct callers in the API: pencil_path_make_as_winding
  (func $fn_1954 (type 3) (param i32 i32) (result i32)
    (local i32 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 1
    i64.load align=4
    local.tee 3
    i64.store offset=8
    local.get 2
    local.get 3
    i64.store offset=16
    local.get 2
    i32.const 28
    i32.add
    local.get 2
    i32.const 8
    i32.add
    call $fn_458
    block  ;; label = @1
      local.get 2
      i32.load8_u offset=44
      local.tee 1
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 2
        v128.load offset=28 align=4
        v128.store align=4
        br 1 (;@1;)
      end
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
    end
    local.get 2
    i32.const 48
    i32.add
    global.set 0
    local.get 1)
  ;; Function 1955
  ;; Public source: hb_blob_t* hb_data_wrapper_t<hb_face_t, 18u>::call_create<hb_blob_t, hb_table_lazy_loader_t<OT::fvar, 18u, true>>() const | third_party/externals/harfbuzz/src/hb-font.cc (shared by several files) | match: exact
  (func $fn_1955 (type 1) (param i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    i32.const 72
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
    local.get 1
    local.get 0
    i32.const 1719034226
    call $fn_288
    call $fn_4727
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
  ;; Function 1956
  ;; Public source: OT::SegmentMaps::map_float(float, unsigned int, unsigned int) const | third_party/externals/harfbuzz/src/hb-ot-var.cc (shared by several files) | match: exact
  (func $fn_1956 (type 128) (param i32 f32 i32 i32) (result f32)
    (local i32 i32 i32 i32 i32 i32 i32 f32)
    local.get 0
    i32.const 2
    i32.add
    local.set 6
    local.get 0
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
    local.tee 5
    i32.const 1
    i32.le_u
    if  ;; label = @1
      local.get 4
      i32.eqz
      if  ;; label = @2
        local.get 1
        return
      end
      local.get 1
      local.get 6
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
      i32.extend16_s
      f32.convert_i32_s
      f32.const 0x1p-14 (;=6.10352e-05;)
      f32.mul
      f32.sub
      local.get 6
      local.get 3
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
      i32.extend16_s
      f32.convert_i32_s
      f32.const 0x1p-14 (;=6.10352e-05;)
      f32.mul
      f32.add
      return
    end
    i32.const 0
    local.set 4
    block  ;; label = @1
      local.get 6
      local.get 2
      i32.const 1
      i32.shl
      local.tee 8
      i32.add
      local.tee 10
      i32.load16_u align=1
      local.tee 7
      i32.const 8
      i32.shl
      local.get 7
      i32.const 8
      i32.shr_u
      i32.or
      i32.extend16_s
      f32.convert_i32_s
      f32.const 0x1p-14 (;=6.10352e-05;)
      f32.mul
      local.tee 11
      f32.const -0x1p+0 (;=-1;)
      f32.ne
      br_if 0 (;@1;)
      local.get 6
      local.get 3
      i32.const 1
      i32.shl
      i32.add
      i32.load16_u align=1
      local.tee 7
      i32.const 8
      i32.shl
      local.get 7
      i32.const 8
      i32.shr_u
      i32.or
      i32.extend16_s
      f32.convert_i32_s
      f32.const 0x1p-14 (;=6.10352e-05;)
      f32.mul
      f32.const -0x1p+0 (;=-1;)
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 8
      i32.add
      i32.load16_u offset=6 align=1
      local.tee 0
      i32.const 8
      i32.shl
      local.get 0
      i32.const 8
      i32.shr_u
      i32.or
      i32.extend16_s
      f32.convert_i32_s
      f32.const 0x1p-14 (;=6.10352e-05;)
      f32.mul
      f32.const -0x1p+0 (;=-1;)
      f32.ne
      br_if 0 (;@1;)
      i32.const 1
      local.set 4
    end
    block  ;; label = @1
      local.get 6
      local.get 5
      i32.const 2
      i32.shl
      i32.add
      local.tee 0
      i32.const 4
      i32.sub
      local.tee 7
      local.get 2
      i32.const 1
      i32.shl
      local.tee 9
      i32.add
      i32.load16_u align=1
      local.tee 8
      i32.const 8
      i32.shl
      local.get 8
      i32.const 8
      i32.shr_u
      i32.or
      i32.extend16_s
      f32.convert_i32_s
      f32.const 0x1p-14 (;=6.10352e-05;)
      f32.mul
      f32.const 0x1p+0 (;=1;)
      f32.ne
      br_if 0 (;@1;)
      local.get 7
      local.get 3
      i32.const 1
      i32.shl
      i32.add
      i32.load16_u align=1
      local.tee 7
      i32.const 8
      i32.shl
      local.get 7
      i32.const 8
      i32.shr_u
      i32.or
      i32.extend16_s
      f32.convert_i32_s
      f32.const 0x1p-14 (;=6.10352e-05;)
      f32.mul
      f32.const 0x1p+0 (;=1;)
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 9
      i32.add
      i32.const 8
      i32.sub
      i32.load16_u align=1
      local.tee 0
      i32.const 8
      i32.shl
      local.get 0
      i32.const 8
      i32.shr_u
      i32.or
      i32.extend16_s
      f32.convert_i32_s
      f32.const 0x1p-14 (;=6.10352e-05;)
      f32.mul
      f32.const 0x1p+0 (;=1;)
      f32.ne
      br_if 0 (;@1;)
      local.get 5
      i32.const 1
      i32.sub
      local.set 5
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 4
            local.get 5
            i32.ge_u
            br_if 0 (;@4;)
            local.get 2
            i32.const 1
            i32.shl
            local.set 8
            local.get 4
            local.set 0
            loop  ;; label = @5
              local.get 6
              local.get 0
              i32.const 2
              i32.shl
              i32.add
              local.tee 7
              local.get 8
              i32.add
              i32.load16_u align=1
              local.tee 9
              i32.const 8
              i32.shl
              local.get 9
              i32.const 8
              i32.shr_u
              i32.or
              i32.extend16_s
              f32.convert_i32_s
              f32.const 0x1p-14 (;=6.10352e-05;)
              f32.mul
              local.get 1
              f32.eq
              if  ;; label = @6
                local.get 0
                local.set 2
                loop  ;; label = @7
                  local.get 5
                  local.get 2
                  local.tee 4
                  i32.const 1
                  i32.add
                  local.tee 2
                  i32.gt_u
                  if  ;; label = @8
                    local.get 1
                    local.get 10
                    local.get 2
                    i32.const 2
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
                    i32.extend16_s
                    f32.convert_i32_s
                    f32.const 0x1p-14 (;=6.10352e-05;)
                    f32.mul
                    f32.eq
                    br_if 1 (;@7;)
                  end
                end
                local.get 0
                local.get 4
                i32.ne
                br_if 3 (;@3;)
                local.get 7
                local.get 3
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
                i32.extend16_s
                f32.convert_i32_s
                f32.const 0x1p-14 (;=6.10352e-05;)
                f32.mul
                return
              end
              local.get 0
              i32.const 1
              i32.add
              local.tee 0
              local.get 5
              i32.ne
              br_if 0 (;@5;)
            end
            loop  ;; label = @5
              local.get 1
              local.get 10
              local.get 4
              i32.const 2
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
              i32.extend16_s
              f32.convert_i32_s
              f32.const 0x1p-14 (;=6.10352e-05;)
              f32.mul
              f32.lt
              br_if 1 (;@4;)
              local.get 4
              i32.const 1
              i32.add
              local.tee 4
              local.get 5
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 5
            local.set 4
          end
          local.get 4
          br_if 1 (;@2;)
          local.get 1
          local.get 11
          f32.sub
          local.get 6
          local.get 3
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
          i32.extend16_s
          f32.convert_i32_s
          f32.const 0x1p-14 (;=6.10352e-05;)
          f32.mul
          f32.add
          return
        end
        local.get 4
        local.get 0
        i32.const 2
        i32.add
        i32.eq
        if  ;; label = @3
          local.get 7
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          i32.load16_u offset=4 align=1
          local.tee 0
          i32.const 8
          i32.shl
          local.get 0
          i32.const 8
          i32.shr_u
          i32.or
          i32.extend16_s
          f32.convert_i32_s
          f32.const 0x1p-14 (;=6.10352e-05;)
          f32.mul
          return
        end
        local.get 1
        f32.const 0x0p+0 (;=0;)
        f32.lt
        if  ;; label = @3
          local.get 6
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          local.get 3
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
          i32.extend16_s
          f32.convert_i32_s
          f32.const 0x1p-14 (;=6.10352e-05;)
          f32.mul
          return
        end
        local.get 7
        local.get 3
        i32.const 1
        i32.shl
        local.tee 0
        i32.add
        i32.load16_u align=1
        local.tee 2
        i32.const 8
        i32.shl
        local.get 2
        i32.const 8
        i32.shr_u
        i32.or
        i32.extend16_s
        f32.convert_i32_s
        f32.const 0x1p-14 (;=6.10352e-05;)
        f32.mul
        local.set 11
        local.get 1
        f32.const 0x0p+0 (;=0;)
        f32.gt
        br_if 1 (;@1;)
        local.get 11
        f32.abs
        local.get 6
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        local.get 0
        i32.add
        i32.load16_u align=1
        local.tee 0
        i32.const 8
        i32.shl
        local.get 0
        i32.const 8
        i32.shr_u
        i32.or
        i32.extend16_s
        f32.convert_i32_s
        f32.const 0x1p-14 (;=6.10352e-05;)
        f32.mul
        local.tee 1
        f32.abs
        f32.lt
        br_if 1 (;@1;)
        local.get 1
        return
      end
      local.get 4
      local.get 5
      i32.eq
      if  ;; label = @2
        local.get 1
        local.get 6
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        i32.const 4
        i32.sub
        local.tee 0
        local.get 2
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u align=1
        local.tee 2
        i32.const 8
        i32.shl
        local.get 2
        i32.const 8
        i32.shr_u
        i32.or
        i32.extend16_s
        f32.convert_i32_s
        f32.const 0x1p-14 (;=6.10352e-05;)
        f32.mul
        f32.sub
        local.get 0
        local.get 3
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
        i32.extend16_s
        f32.convert_i32_s
        f32.const 0x1p-14 (;=6.10352e-05;)
        f32.mul
        f32.add
        return
      end
      local.get 6
      local.get 4
      i32.const 2
      i32.shl
      i32.add
      local.tee 0
      i32.const 4
      i32.sub
      local.tee 4
      local.get 3
      i32.const 1
      i32.shl
      local.tee 3
      i32.add
      i32.load16_u align=1
      local.tee 5
      i32.const 8
      i32.shl
      local.get 5
      i32.const 8
      i32.shr_u
      i32.or
      i32.extend16_s
      f32.convert_i32_s
      f32.const 0x1p-14 (;=6.10352e-05;)
      f32.mul
      local.tee 11
      local.get 1
      local.get 4
      local.get 2
      i32.const 1
      i32.shl
      local.tee 2
      i32.add
      i32.load16_u align=1
      local.tee 4
      i32.const 8
      i32.shl
      local.get 4
      i32.const 8
      i32.shr_u
      i32.or
      i32.extend16_s
      f32.convert_i32_s
      f32.const 0x1p-14 (;=6.10352e-05;)
      f32.mul
      local.tee 1
      f32.sub
      local.get 0
      local.get 3
      i32.add
      i32.load16_u align=1
      local.tee 3
      i32.const 8
      i32.shl
      local.get 3
      i32.const 8
      i32.shr_u
      i32.or
      i32.extend16_s
      f32.convert_i32_s
      f32.const 0x1p-14 (;=6.10352e-05;)
      f32.mul
      local.get 11
      f32.sub
      f32.mul
      local.get 0
      local.get 2
      i32.add
      i32.load16_u align=1
      local.tee 0
      i32.const 8
      i32.shl
      local.get 0
      i32.const 8
      i32.shr_u
      i32.or
      i32.extend16_s
      f32.convert_i32_s
      f32.const 0x1p-14 (;=6.10352e-05;)
      f32.mul
      local.get 1
      f32.sub
      f32.div
      f32.add
      local.set 11
    end
    local.get 11)
  ;; Function 1957
  ;; Public source: CFF::Charset::get_sid(unsigned int, unsigned int, CFF::code_pair_t*) const | third_party/externals/harfbuzz/src/hb-ot-font.cc (shared by several files) | match: exact
  (func $fn_1957 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load8_u
            br_table 0 (;@4;) 1 (;@3;) 2 (;@2;) 3 (;@1;)
          end
          local.get 1
          i32.eqz
          br_if 2 (;@1;)
          local.get 1
          local.get 2
          i32.ge_u
          br_if 2 (;@1;)
          local.get 1
          i32.const 1
          i32.shl
          local.get 0
          i32.add
          i32.const 1
          i32.sub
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
          return
        end
        local.get 1
        local.get 2
        i32.ge_u
        br_if 1 (;@1;)
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.load offset=4
            local.tee 2
            local.get 1
            i32.gt_u
            br_if 0 (;@4;)
            local.get 3
            i32.load
            local.set 4
            br 1 (;@3;)
          end
          i32.const 1
          local.set 2
          local.get 1
          i32.eqz
          br_if 2 (;@1;)
        end
        local.get 1
        local.get 2
        i32.sub
        local.tee 1
        local.get 0
        i32.const 1
        i32.add
        local.tee 6
        local.get 4
        i32.const 3
        i32.mul
        i32.add
        local.tee 5
        i32.load8_u offset=2
        local.tee 0
        i32.gt_u
        if  ;; label = @3
          loop  ;; label = @4
            local.get 2
            local.get 0
            i32.const 1
            i32.add
            local.tee 0
            i32.add
            local.set 2
            local.get 1
            local.get 0
            i32.sub
            local.tee 1
            local.get 6
            local.get 4
            i32.const 1
            i32.add
            local.tee 4
            i32.const 3
            i32.mul
            i32.add
            local.tee 5
            i32.load8_u offset=2
            local.tee 0
            i32.gt_u
            br_if 0 (;@4;)
          end
        end
        local.get 3
        if  ;; label = @3
          local.get 3
          local.get 2
          i32.store offset=4
          local.get 3
          local.get 4
          i32.store
        end
        local.get 1
        local.get 5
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
        return
      end
      local.get 1
      local.get 2
      i32.ge_u
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.load offset=4
          local.tee 2
          local.get 1
          i32.gt_u
          br_if 0 (;@3;)
          local.get 3
          i32.load
          local.set 4
          br 1 (;@2;)
        end
        i32.const 1
        local.set 2
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 1
      local.get 2
      i32.sub
      local.tee 1
      local.get 0
      i32.const 1
      i32.add
      local.tee 6
      local.get 4
      i32.const 2
      i32.shl
      i32.add
      local.tee 5
      i32.load16_u offset=2 align=1
      local.tee 0
      i32.const 8
      i32.shl
      local.get 0
      i32.const 8
      i32.shr_u
      i32.or
      i32.const 65535
      i32.and
      local.tee 0
      i32.gt_u
      if  ;; label = @2
        loop  ;; label = @3
          local.get 2
          local.get 0
          i32.const 1
          i32.add
          local.tee 7
          i32.add
          local.set 2
          local.get 6
          local.get 4
          i32.const 1
          i32.add
          local.tee 4
          i32.const 2
          i32.shl
          i32.add
          local.tee 5
          i32.load16_u offset=2 align=1
          local.tee 0
          i32.const 8
          i32.shl
          local.get 0
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          local.tee 0
          local.get 1
          local.get 7
          i32.sub
          local.tee 1
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 3
      if  ;; label = @2
        local.get 3
        local.get 2
        i32.store offset=4
        local.get 3
        local.get 4
        i32.store
      end
      local.get 1
      local.get 5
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
      local.set 4
    end
    local.get 4)
  ;; Function 1958
  ;; Public source: OT::gvar_accelerator_t* hb_data_wrapper_t<hb_face_t, 21u>::call_create<OT::gvar_accelerator_t, hb_face_lazy_loader_t<OT::gvar_accelerator_t, 21u>>() const | third_party/externals/harfbuzz/src/OT/Var/VARC/VARC.cc (shared by several files) | match: close
  (func $fn_1958 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.const 84
    i32.sub
    i32.load
    local.set 0
    i32.const 1
    i32.const 8
    call $fn_289
    local.tee 2
    if  ;; label = @1
      global.get 0
      i32.const 48
      i32.sub
      local.tee 1
      global.set 0
      local.get 2
      i32.const 0
      i32.store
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
      i32.const 0
      i32.store offset=32
      local.get 1
      i32.const 0
      i32.store8 offset=41
      local.get 0
      call $fn_324
      local.set 3
      local.get 1
      i32.const 1
      i32.store8 offset=40
      local.get 1
      local.get 3
      i32.store offset=36
      local.get 2
      local.get 1
      local.get 0
      i32.const 1735811442
      call $fn_288
      call $fn_4780
      local.tee 5
      i32.store
      local.get 1
      i32.load offset=32
      local.tee 3
      if  ;; label = @2
        local.get 3
        call $via_font_collection_clear_caches_210
        local.get 2
        i32.load
        local.set 5
      end
      block  ;; label = @2
        i32.const 810032
        local.get 5
        i32.const 810032
        local.get 5
        select
        local.tee 3
        i32.load offset=12
        local.get 3
        i32.load offset=16
        i32.const 20
        i32.lt_u
        select
        i32.load align=1
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.atomic.load offset=20
        local.tee 4
        i32.const -1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        call $fn_318
        local.set 4
      end
      local.get 2
      local.get 4
      i32.store offset=4
      local.get 1
      i32.const 48
      i32.add
      global.set 0
    end
    local.get 2)
  ;; Function 1959
  ;; Public source: hb_ot_font_set_funcs | third_party/externals/harfbuzz/src/hb-ot-font.cc | match: likely
  ;; Initial table slot: 4613
  (func $fn_1959 (type 0) (param i32)
    (local i32 i32 i32 i32)
    i32.const 1
    i32.const 40
    call $fn_289
    local.tee 4
    if  ;; label = @1
      local.get 4
      local.get 0
      i32.load offset=24
      i32.const 56
      i32.add
      i32.store
      block  ;; label = @2
        i32.const 1858928
        i32.atomic.load
        local.tee 2
        br_if 0 (;@2;)
        loop  ;; label = @3
          call $fn_4738
          local.tee 2
          i32.const 4558
          call $fn_4737
          local.get 2
          i32.const 4559
          call $fn_4736
          block  ;; label = @4
            local.get 2
            i32.atomic.load8_u offset=4
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            block  ;; label = @5
              local.get 2
              i32.load offset=16
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.load offset=16
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.load offset=12
              local.tee 3
              if (result i32)  ;; label = @6
                local.get 3
                i32.load offset=16
              else
                i32.const 0
              end
              local.get 1
              call_indirect (type 0)
            end
            local.get 2
            i32.const 4560
            i32.store offset=36
            local.get 2
            i32.load offset=12
            local.tee 1
            if  ;; label = @5
              local.get 1
              i32.const 0
              i32.store offset=16
            end
            local.get 2
            i32.load offset=16
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.const 0
            i32.store offset=16
          end
          block  ;; label = @4
            local.get 2
            i32.atomic.load8_u offset=4
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            block  ;; label = @5
              local.get 2
              i32.load offset=16
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.load
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.load offset=12
              local.tee 3
              if (result i32)  ;; label = @6
                local.get 3
                i32.load
              else
                i32.const 0
              end
              local.get 1
              call_indirect (type 0)
            end
            local.get 2
            i32.const 4561
            i32.store offset=20
            local.get 2
            i32.load offset=12
            local.tee 1
            if  ;; label = @5
              local.get 1
              i32.const 0
              i32.store
            end
            local.get 2
            i32.load offset=16
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.const 0
            i32.store
          end
          local.get 2
          i32.const 4562
          call $fn_4735
          block  ;; label = @4
            local.get 2
            i32.atomic.load8_u offset=4
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            block  ;; label = @5
              local.get 2
              i32.load offset=16
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.load offset=4
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.load offset=12
              local.tee 3
              if (result i32)  ;; label = @6
                local.get 3
                i32.load offset=4
              else
                i32.const 0
              end
              local.get 1
              call_indirect (type 0)
            end
            local.get 2
            i32.const 4563
            i32.store offset=24
            local.get 2
            i32.load offset=12
            local.tee 1
            if  ;; label = @5
              local.get 1
              i32.const 0
              i32.store offset=4
            end
            local.get 2
            i32.load offset=16
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.const 0
            i32.store offset=4
          end
          block  ;; label = @4
            local.get 2
            i32.atomic.load8_u offset=4
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            block  ;; label = @5
              local.get 2
              i32.load offset=16
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.load offset=32
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.load offset=12
              local.tee 3
              if (result i32)  ;; label = @6
                local.get 3
                i32.load offset=32
              else
                i32.const 0
              end
              local.get 1
              call_indirect (type 0)
            end
            local.get 2
            i32.const 4564
            i32.store offset=52
            local.get 2
            i32.load offset=12
            local.tee 1
            if  ;; label = @5
              local.get 1
              i32.const 0
              i32.store offset=32
            end
            local.get 2
            i32.load offset=16
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.const 0
            i32.store offset=32
          end
          block  ;; label = @4
            local.get 2
            i32.atomic.load8_u offset=4
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            block  ;; label = @5
              local.get 2
              i32.load offset=16
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.load offset=48
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.load offset=12
              local.tee 3
              if (result i32)  ;; label = @6
                local.get 3
                i32.load offset=48
              else
                i32.const 0
              end
              local.get 1
              call_indirect (type 0)
            end
            local.get 2
            i32.const 4565
            i32.store offset=68
            local.get 2
            i32.load offset=12
            local.tee 1
            if  ;; label = @5
              local.get 1
              i32.const 0
              i32.store offset=48
            end
            local.get 2
            i32.load offset=16
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.const 0
            i32.store offset=48
          end
          block  ;; label = @4
            local.get 2
            i32.atomic.load8_u offset=4
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            block  ;; label = @5
              local.get 2
              i32.load offset=16
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.load offset=76
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.load offset=12
              local.tee 3
              if (result i32)  ;; label = @6
                local.get 3
                i32.load offset=76
              else
                i32.const 0
              end
              local.get 1
              call_indirect (type 0)
            end
            local.get 2
            i32.const 4566
            i32.store offset=96
            local.get 2
            i32.load offset=12
            local.tee 1
            if  ;; label = @5
              local.get 1
              i32.const 0
              i32.store offset=76
            end
            local.get 2
            i32.load offset=16
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.const 0
            i32.store offset=76
          end
          block  ;; label = @4
            local.get 2
            i32.atomic.load8_u offset=4
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            block  ;; label = @5
              local.get 2
              i32.load offset=16
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.load offset=80
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.load offset=12
              local.tee 3
              if (result i32)  ;; label = @6
                local.get 3
                i32.load offset=80
              else
                i32.const 0
              end
              local.get 1
              call_indirect (type 0)
            end
            local.get 2
            i32.const 4567
            i32.store offset=100
            local.get 2
            i32.load offset=12
            local.tee 1
            if  ;; label = @5
              local.get 1
              i32.const 0
              i32.store offset=80
            end
            local.get 2
            i32.load offset=16
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.const 0
            i32.store offset=80
          end
          local.get 2
          i32.const 4568
          call $fn_4734
          block  ;; label = @4
            local.get 2
            i32.atomic.load8_u offset=4
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            block  ;; label = @5
              local.get 2
              i32.load offset=16
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.load offset=68
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.load offset=12
              local.tee 3
              if (result i32)  ;; label = @6
                local.get 3
                i32.load offset=68
              else
                i32.const 0
              end
              local.get 1
              call_indirect (type 0)
            end
            local.get 2
            i32.const 4569
            i32.store offset=88
            local.get 2
            i32.load offset=12
            local.tee 1
            if  ;; label = @5
              local.get 1
              i32.const 0
              i32.store offset=68
            end
            local.get 2
            i32.load offset=16
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.const 0
            i32.store offset=68
          end
          block  ;; label = @4
            local.get 2
            i32.atomic.load8_u offset=4
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            block  ;; label = @5
              local.get 2
              i32.load offset=16
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.load offset=72
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.load offset=12
              local.tee 3
              if (result i32)  ;; label = @6
                local.get 3
                i32.load offset=72
              else
                i32.const 0
              end
              local.get 1
              call_indirect (type 0)
            end
            local.get 2
            i32.const 4570
            i32.store offset=92
            local.get 2
            i32.load offset=12
            local.tee 1
            if  ;; label = @5
              local.get 1
              i32.const 0
              i32.store offset=72
            end
            local.get 2
            i32.load offset=16
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.const 0
            i32.store offset=72
          end
          local.get 2
          i32.atomic.load8_u offset=4
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 2
            i32.const 0
            i32.atomic.store8 offset=4
          end
          i32.const 1858928
          i32.const 0
          local.get 2
          i32.const 1825108
          local.get 2
          select
          local.tee 2
          i32.atomic.rmw.cmpxchg
          i32.eqz
          br_if 1 (;@2;)
          block  ;; label = @4
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const 1825108
            i32.eq
            br_if 0 (;@4;)
            local.get 2
            call $via_font_collection_clear_caches_3133
          end
          i32.const 1858928
          i32.atomic.load
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 2
      local.get 4
      i32.const 4557
      call $fn_4728
    end)
  ;; Function 1960
  (func $fn_1960 (type 2) (param i32 i32)
    (local i32 i32 i32)
    local.get 1
    i32.const 12
    i32.add
    local.set 3
    local.get 0
    i32.const 12
    i32.add
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=48
      local.tee 4
      local.get 1
      i32.load8_u offset=48
      i32.eq
      if  ;; label = @2
        local.get 4
        if  ;; label = @3
          local.get 2
          i32.const 4480
          i32.const 0
          i32.const 0
          local.get 3
          call $fn_448
          br 2 (;@1;)
        end
        local.get 2
        i32.const 4481
        i32.const 1
        i32.const 1
        local.get 3
        call $fn_448
        br 1 (;@1;)
      end
      local.get 4
      if  ;; label = @2
        local.get 2
        i32.const 4482
        i32.const 1
        i32.const 0
        local.get 3
        call $fn_448
        br 1 (;@1;)
      end
      local.get 2
      i32.const 4483
      i32.const 0
      i32.const 1
      local.get 3
      call $fn_448
    end
    local.get 2
    i32.load8_u
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load8_u offset=48
      local.get 1
      i32.load8_u offset=48
      i32.or
      i32.const 1
      i32.and
      i32.store8 offset=48
    end)
  ;; Function 1961
  ;; Public source: AAT::hb_aat_apply_context_t::replace_glyph_inplace(unsigned int, unsigned int) | third_party/externals/harfbuzz/src/hb-aat-layout.cc | match: exact
  (func $fn_1961 (type 4) (param i32 i32 i32)
    (local i32 i32)
    local.get 0
    i32.load offset=16
    i32.load offset=84
    local.get 1
    i32.const 20
    i32.mul
    i32.add
    local.get 2
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=85
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.const -1
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=88
      local.tee 3
      i32.load8_u
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const -1
      i32.store offset=4
      local.get 3
      local.get 2
      call $fn_243
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.get 2
      i32.const 3
      i32.shr_u
      i32.const 56
      i32.and
      i32.add
      local.tee 4
      local.get 4
      i64.load offset=8
      i64.const 1
      local.get 2
      i32.const 63
      i32.and
      i64.extend_i32_u
      i64.shl
      i64.or
      i64.store offset=8
      local.get 3
      i32.const -1
      i32.store
    end
    local.get 0
    i32.load8_u offset=72
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 0
      i32.load offset=16
      i32.load offset=84
      i32.const 0
      local.set 3
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=68
              local.tee 0
              local.get 2
              call $fn_1685
              i32.const 1
              i32.sub
              br_table 0 (;@5;) 1 (;@4;) 2 (;@3;) 3 (;@2;)
            end
            i32.const 2
            local.set 3
            br 2 (;@2;)
          end
          i32.const 4
          local.set 3
          br 1 (;@2;)
        end
        local.get 0
        local.get 2
        call $fn_1684
        i32.const 8
        i32.shl
        i32.const 8
        i32.or
        local.set 3
      end
      local.get 1
      i32.const 20
      i32.mul
      i32.add
      local.get 3
      i32.store16 offset=12
    end)
  ;; Function 1962
  ;; Public source: void AAT::Lookup<OT::NumType<true, unsigned short, 2u>>::collect_glyphs_filtered<hb_bit_set_t, hb_bit_page_t>(hb_bit_set_t&, unsigned int, hb_bit_page_t const&) const | third_party/externals/harfbuzz/src/hb-aat-layout.cc | match: close
  (func $fn_1962 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 0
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
                  br_table 0 (;@7;) 6 (;@1;) 1 (;@6;) 6 (;@1;) 2 (;@5;) 6 (;@1;) 3 (;@4;) 6 (;@1;) 4 (;@3;) 6 (;@1;) 5 (;@2;) 6 (;@1;)
                end
                local.get 2
                i32.eqz
                br_if 5 (;@1;)
                local.get 3
                i32.const 8
                i32.add
                local.set 4
                local.get 0
                i32.const 2
                i32.add
                local.set 5
                i32.const 0
                local.set 3
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 4
                    local.get 5
                    local.get 3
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
                    local.tee 0
                    i32.const 3
                    i32.shr_u
                    i32.const 56
                    i32.and
                    i32.add
                    i64.load
                    local.get 0
                    i32.const 63
                    i32.and
                    i64.extend_i32_u
                    i64.shr_u
                    i64.const 1
                    i64.and
                    i64.eqz
                    br_if 0 (;@8;)
                    local.get 1
                    i32.load8_u
                    i32.const 1
                    i32.and
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 1
                    i32.const -1
                    i32.store offset=4
                    local.get 1
                    local.get 3
                    call $fn_243
                    local.tee 0
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 3
                    i32.const 3
                    i32.shr_u
                    i32.const 56
                    i32.and
                    i32.add
                    local.tee 7
                    local.get 7
                    i64.load offset=8
                    i64.const 1
                    local.get 3
                    i32.const 63
                    i32.and
                    i64.extend_i32_u
                    i64.shl
                    i64.or
                    i64.store offset=8
                    local.get 0
                    i32.const -1
                    i32.store
                  end
                  local.get 3
                  i32.const 1
                  i32.add
                  local.tee 3
                  local.get 2
                  i32.ne
                  br_if 0 (;@7;)
                end
                br 5 (;@1;)
              end
              i32.const 0
              local.set 2
              local.get 0
              i32.load16_u offset=4 align=1
              local.tee 4
              i32.const 8
              i32.shl
              local.get 4
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              local.set 5
              block  ;; label = @6
                local.get 4
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                local.get 5
                i32.const 1
                i32.sub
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
                i32.mul
                i32.add
                local.tee 4
                i32.load16_u offset=12 align=1
                i32.const 65535
                i32.ne
                br_if 0 (;@6;)
                i32.const -1
                i32.const 0
                local.get 4
                i32.load16_u offset=14 align=1
                i32.const 65535
                i32.eq
                select
                local.set 2
              end
              local.get 2
              local.get 5
              i32.add
              local.tee 7
              if  ;; label = @6
                local.get 3
                i32.const 8
                i32.add
                local.set 6
                local.get 0
                i32.const 12
                i32.add
                local.set 3
                i32.const 0
                local.set 2
                loop  ;; label = @7
                  local.get 0
                  i32.load16_u offset=4 align=1
                  local.tee 4
                  i32.const 8
                  i32.shl
                  local.get 4
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.const 65535
                  i32.and
                  local.set 5
                  block  ;; label = @8
                    block (result i32)  ;; label = @9
                      i32.const 0
                      local.get 4
                      i32.eqz
                      br_if 0 (;@9;)
                      drop
                      i32.const 0
                      local.get 3
                      local.get 5
                      i32.const 1
                      i32.sub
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
                      i32.mul
                      i32.add
                      local.tee 4
                      i32.load16_u align=1
                      i32.const 65535
                      i32.ne
                      br_if 0 (;@9;)
                      drop
                      i32.const -1
                      i32.const 0
                      local.get 4
                      i32.load16_u offset=2 align=1
                      i32.const 65535
                      i32.eq
                      select
                    end
                    local.get 5
                    i32.add
                    local.get 2
                    i32.le_u
                    if (result i32)  ;; label = @9
                      i32.const 810032
                    else
                      local.get 3
                      local.get 2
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
                      i32.mul
                      i32.add
                    end
                    local.tee 4
                    i32.load16_u offset=2 align=1
                    local.tee 5
                    i32.const 65535
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 6
                    local.get 4
                    i32.load16_u offset=4 align=1
                    local.tee 8
                    i32.const 8
                    i32.shl
                    local.get 8
                    i32.const 8
                    i32.shr_u
                    i32.or
                    local.tee 8
                    i32.const 3
                    i32.shr_u
                    i32.const 56
                    i32.and
                    i32.add
                    i64.load
                    local.get 8
                    i32.const 63
                    i32.and
                    i64.extend_i32_u
                    i64.shr_u
                    i64.const 1
                    i64.and
                    i64.eqz
                    br_if 0 (;@8;)
                    local.get 1
                    local.get 5
                    i32.const 8
                    i32.shl
                    local.get 5
                    i32.const 8
                    i32.shr_u
                    i32.or
                    i32.const 65535
                    i32.and
                    local.get 4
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
                    call $fn_474
                    drop
                  end
                  local.get 2
                  i32.const 1
                  i32.add
                  local.tee 2
                  local.get 7
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              return
            end
            i32.const 0
            local.set 2
            local.get 0
            i32.load16_u offset=4 align=1
            local.tee 4
            i32.const 8
            i32.shl
            local.get 4
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            local.set 5
            block  ;; label = @5
              local.get 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              local.get 5
              i32.const 1
              i32.sub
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
              i32.mul
              i32.add
              local.tee 4
              i32.load16_u offset=12 align=1
              i32.const 65535
              i32.ne
              br_if 0 (;@5;)
              i32.const -1
              i32.const 0
              local.get 4
              i32.load16_u offset=14 align=1
              i32.const 65535
              i32.eq
              select
              local.set 2
            end
            local.get 2
            local.get 5
            i32.add
            local.tee 8
            if  ;; label = @5
              local.get 0
              i32.const 12
              i32.add
              local.set 7
              i32.const 0
              local.set 2
              loop  ;; label = @6
                local.get 0
                i32.load16_u offset=4 align=1
                local.tee 4
                i32.const 8
                i32.shl
                local.get 4
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                local.set 5
                block  ;; label = @7
                  block (result i32)  ;; label = @8
                    i32.const 0
                    local.get 4
                    i32.eqz
                    br_if 0 (;@8;)
                    drop
                    i32.const 0
                    local.get 7
                    local.get 5
                    i32.const 1
                    i32.sub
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
                    i32.mul
                    i32.add
                    local.tee 4
                    i32.load16_u align=1
                    i32.const 65535
                    i32.ne
                    br_if 0 (;@8;)
                    drop
                    i32.const -1
                    i32.const 0
                    local.get 4
                    i32.load16_u offset=2 align=1
                    i32.const 65535
                    i32.eq
                    select
                  end
                  local.get 5
                  i32.add
                  local.get 2
                  i32.le_u
                  if (result i32)  ;; label = @8
                    i32.const 810032
                  else
                    local.get 7
                    local.get 2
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
                    i32.mul
                    i32.add
                  end
                  local.tee 5
                  i32.load16_u offset=2 align=1
                  local.tee 4
                  i32.const 65535
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 4
                  i32.const 8
                  i32.shl
                  local.get 4
                  i32.const 8
                  i32.shr_u
                  i32.or
                  local.tee 4
                  i32.const 65535
                  i32.and
                  local.get 5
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
                  i32.gt_u
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 5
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
                  i32.add
                  local.set 9
                  local.get 3
                  i32.const 8
                  i32.add
                  local.set 10
                  local.get 4
                  i32.const 65535
                  i32.and
                  local.set 4
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 10
                      local.get 9
                      local.get 4
                      local.get 5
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
                      i32.sub
                      i32.const 1
                      i32.shl
                      i32.add
                      i32.load16_u align=1
                      local.tee 6
                      i32.const 8
                      i32.shl
                      local.get 6
                      i32.const 8
                      i32.shr_u
                      i32.or
                      local.tee 6
                      i32.const 3
                      i32.shr_u
                      i32.const 56
                      i32.and
                      i32.add
                      i64.load
                      local.get 6
                      i32.const 63
                      i32.and
                      i64.extend_i32_u
                      i64.shr_u
                      i64.const 1
                      i64.and
                      i64.eqz
                      br_if 0 (;@9;)
                      local.get 1
                      i32.load8_u
                      i32.const 1
                      i32.and
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 1
                      i32.const -1
                      i32.store offset=4
                      local.get 1
                      local.get 4
                      call $fn_243
                      local.tee 6
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 6
                      local.get 4
                      i32.const 3
                      i32.shr_u
                      i32.const 56
                      i32.and
                      i32.add
                      local.tee 11
                      local.get 11
                      i64.load offset=8
                      i64.const 1
                      local.get 4
                      i32.const 63
                      i32.and
                      i64.extend_i32_u
                      i64.shl
                      i64.or
                      i64.store offset=8
                      local.get 6
                      i32.const -1
                      i32.store
                    end
                    local.get 4
                    local.get 5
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
                    i32.lt_u
                    local.get 4
                    i32.const 1
                    i32.add
                    local.set 4
                    br_if 0 (;@8;)
                  end
                end
                local.get 2
                i32.const 1
                i32.add
                local.tee 2
                local.get 8
                i32.ne
                br_if 0 (;@6;)
              end
            end
            return
          end
          local.get 0
          i32.load16_u offset=4 align=1
          local.tee 2
          i32.const 8
          i32.shl
          local.get 2
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          local.set 4
          local.get 2
          if (result i32)  ;; label = @4
            i32.const -1
            i32.const 0
            local.get 0
            local.get 4
            i32.const 1
            i32.sub
            local.get 0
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
            i32.mul
            i32.add
            i32.load16_u offset=12 align=1
            i32.const 65535
            i32.eq
            select
          else
            i32.const 0
          end
          local.get 4
          i32.add
          local.tee 7
          if  ;; label = @4
            local.get 3
            i32.const 8
            i32.add
            local.set 6
            local.get 0
            i32.const 12
            i32.add
            local.set 3
            i32.const 0
            local.set 2
            loop  ;; label = @5
              local.get 0
              i32.load16_u offset=4 align=1
              local.tee 4
              i32.const 8
              i32.shl
              local.get 4
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              local.set 5
              block  ;; label = @6
                local.get 4
                if (result i32)  ;; label = @7
                  i32.const -1
                  i32.const 0
                  local.get 3
                  local.get 5
                  i32.const 1
                  i32.sub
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
                  i32.mul
                  i32.add
                  i32.load16_u align=1
                  i32.const 65535
                  i32.eq
                  select
                else
                  i32.const 0
                end
                local.get 5
                i32.add
                local.get 2
                i32.le_u
                if (result i32)  ;; label = @7
                  i32.const 810032
                else
                  local.get 3
                  local.get 2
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
                  i32.mul
                  i32.add
                end
                local.tee 5
                i32.load16_u align=1
                local.tee 4
                i32.const 65535
                i32.eq
                br_if 0 (;@6;)
                local.get 6
                local.get 5
                i32.load16_u offset=2 align=1
                local.tee 5
                i32.const 8
                i32.shl
                local.get 5
                i32.const 8
                i32.shr_u
                i32.or
                local.tee 5
                i32.const 3
                i32.shr_u
                i32.const 56
                i32.and
                i32.add
                i64.load
                local.get 5
                i32.const 63
                i32.and
                i64.extend_i32_u
                i64.shr_u
                i64.const 1
                i64.and
                i64.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.load8_u
                i32.const 1
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.const -1
                i32.store offset=4
                local.get 1
                local.get 4
                i32.const 8
                i32.shl
                local.get 4
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                local.tee 4
                call $fn_243
                local.tee 5
                i32.eqz
                br_if 0 (;@6;)
                local.get 5
                local.get 4
                i32.const 3
                i32.shr_u
                i32.const 56
                i32.and
                i32.add
                local.tee 8
                local.get 8
                i64.load offset=8
                i64.const 1
                local.get 4
                i32.const 63
                i32.and
                i64.extend_i32_u
                i64.shl
                i64.or
                i64.store offset=8
                local.get 5
                i32.const -1
                i32.store
              end
              local.get 2
              i32.const 1
              i32.add
              local.tee 2
              local.get 7
              i32.ne
              br_if 0 (;@5;)
            end
          end
          return
        end
        local.get 0
        i32.load16_u offset=4 align=1
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load16_u offset=2 align=1
        i32.const 65535
        i32.eq
        br_if 1 (;@1;)
        local.get 3
        i32.const 8
        i32.add
        local.set 5
        local.get 0
        i32.const 6
        i32.add
        local.set 7
        i32.const 0
        local.set 3
        loop  ;; label = @3
          block  ;; label = @4
            local.get 5
            local.get 7
            local.get 3
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u align=1
            local.tee 2
            i32.const 8
            i32.shl
            local.get 2
            i32.const 8
            i32.shr_u
            i32.or
            local.tee 2
            i32.const 3
            i32.shr_u
            i32.const 56
            i32.and
            i32.add
            i64.load
            local.get 2
            i32.const 63
            i32.and
            i64.extend_i32_u
            i64.shr_u
            i64.const 1
            i64.and
            i64.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load8_u
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            i32.load16_u offset=2 align=1
            local.set 2
            local.get 1
            i32.const -1
            i32.store offset=4
            local.get 1
            local.get 3
            local.get 2
            i32.const 8
            i32.shl
            local.get 2
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            i32.add
            local.tee 2
            call $fn_243
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            local.get 2
            i32.const 3
            i32.shr_u
            i32.const 56
            i32.and
            i32.add
            local.tee 6
            local.get 6
            i64.load offset=8
            i64.const 1
            local.get 2
            i32.const 63
            i32.and
            i64.extend_i32_u
            i64.shl
            i64.or
            i64.store offset=8
            local.get 4
            i32.const -1
            i32.store
          end
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 0
          i32.load16_u offset=4 align=1
          local.tee 2
          i32.const 8
          i32.shl
          local.get 2
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          i32.lt_u
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 0
        local.tee 2
        i32.load16_u offset=6 align=1
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load16_u offset=4 align=1
        i32.const 65535
        i32.eq
        br_if 0 (;@2;)
        local.get 3
        i32.const 8
        i32.add
        local.set 10
        local.get 0
        i32.const 8
        i32.add
        local.set 3
        loop  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.load16_u offset=2 align=1
            local.tee 0
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 5
              br 1 (;@4;)
            end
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
            local.tee 4
            local.get 4
            i32.const 1
            i32.le_u
            select
            local.tee 7
            i32.const 3
            i32.and
            local.set 6
            i32.const 0
            local.set 8
            local.get 3
            local.set 0
            i32.const 0
            local.set 5
            local.get 4
            i32.const 4
            i32.ge_u
            if  ;; label = @5
              local.get 7
              i32.const 65532
              i32.and
              local.set 11
              loop  ;; label = @6
                local.get 0
                local.tee 4
                i32.const 4
                i32.add
                local.set 0
                local.get 5
                i32.const 4
                i32.add
                local.tee 5
                local.get 11
                i32.ne
                br_if 0 (;@6;)
              end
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
              local.set 5
            end
            local.get 6
            if  ;; label = @5
              loop  ;; label = @6
                local.get 0
                i32.load8_u
                local.get 5
                i32.const 8
                i32.shl
                i32.or
                local.set 5
                local.get 0
                i32.const 1
                i32.add
                local.set 0
                local.get 8
                i32.const 1
                i32.add
                local.tee 8
                local.get 6
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 3
            local.get 7
            i32.add
            local.set 3
          end
          block  ;; label = @4
            local.get 10
            local.get 5
            i32.const 3
            i32.shr_u
            i32.const 56
            i32.and
            i32.add
            i64.load
            local.get 5
            i32.const 63
            i32.and
            i64.extend_i32_u
            i64.shr_u
            i64.const 1
            i64.and
            i64.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load8_u
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            i32.load16_u offset=4 align=1
            local.set 0
            local.get 1
            i32.const -1
            i32.store offset=4
            local.get 1
            local.get 9
            local.get 0
            i32.const 8
            i32.shl
            local.get 0
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            i32.add
            local.tee 0
            call $fn_243
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            local.get 0
            i32.const 3
            i32.shr_u
            i32.const 56
            i32.and
            i32.add
            local.tee 5
            local.get 5
            i64.load offset=8
            i64.const 1
            local.get 0
            i32.const 63
            i32.and
            i64.extend_i32_u
            i64.shl
            i64.or
            i64.store offset=8
            local.get 4
            i32.const -1
            i32.store
          end
          local.get 9
          i32.const 1
          i32.add
          local.tee 9
          local.get 2
          i32.load16_u offset=6 align=1
          local.tee 0
          i32.const 8
          i32.shl
          local.get 0
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
    end)
  ;; Function 1963
  ;; Public source: AAT::hb_aat_apply_context_t::hb_aat_apply_context_t(hb_ot_shape_plan_t const*, hb_font_t*, hb_buffer_t*, hb_blob_t*) | third_party/externals/harfbuzz/src/hb-aat-layout.cc | match: likely
  (func $fn_1963 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    local.get 0
    local.get 2
    i32.store offset=8
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    i32.const 0
    i32.store
    local.get 2
    i32.load offset=24
    local.set 2
    local.get 0
    local.get 3
    i32.store offset=16
    local.get 0
    local.get 2
    i32.store offset=12
    local.get 0
    i64.const 0
    i64.store offset=20 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=28 align=4
    local.get 0
    i64.const 0
    i64.store offset=41 align=1
    local.get 0
    i32.const 810032
    i32.store offset=64
    local.get 0
    i32.const 0
    i32.store16 offset=60
    local.get 0
    i64.const 281474976710656
    i64.store offset=52 align=4
    block  ;; label = @1
      local.get 2
      i32.atomic.load offset=156
      local.tee 1
      br_if 0 (;@1;)
      local.get 2
      i32.const 156
      i32.add
      local.set 3
      loop  ;; label = @2
        local.get 2
        i32.load offset=56
        i32.eqz
        if  ;; label = @3
          i32.const 810032
          local.set 1
          br 2 (;@1;)
        end
        local.get 3
        call $fn_1320
        local.tee 1
        i32.eqz
        if  ;; label = @3
          i32.const 810032
          local.set 1
        end
        local.get 3
        i32.const 0
        local.get 1
        i32.atomic.rmw.cmpxchg
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        call $fn_1319
        local.get 3
        i32.atomic.load
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.const 810032
    local.get 1
    i32.load
    local.tee 1
    i32.const 810032
    local.get 1
    select
    local.tee 1
    i32.load offset=12
    local.get 1
    i32.load offset=16
    i32.const 4
    i32.lt_u
    select
    local.tee 1
    i32.store offset=68
    local.get 1
    i32.load16_u offset=4 align=1
    local.set 2
    local.get 1
    i32.load16_u align=1
    local.set 1
    local.get 0
    i64.const 0
    i64.store offset=76 align=4
    local.get 0
    i32.const 0
    i32.store16 offset=84
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=88 align=4
    local.get 0
    i32.const 0
    i32.store offset=104
    local.get 0
    local.get 1
    i32.const 256
    i32.eq
    local.get 2
    i32.const 0
    i32.ne
    i32.and
    i32.store8 offset=72
    block  ;; label = @1
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.atomic.load
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 4
    local.set 2
    local.get 0
    i32.const 0
    i32.store8 offset=48
    local.get 0
    local.get 2
    i32.store offset=52
    local.get 0
    i32.load offset=12
    local.tee 3
    i32.atomic.load offset=20
    local.tee 1
    i32.const -1
    i32.eq
    if  ;; label = @1
      local.get 3
      call $fn_318
      local.set 1
      local.get 0
      i32.load offset=52
      local.set 2
    end
    local.get 0
    i32.const 1
    i32.store8 offset=60
    local.get 0
    local.get 1
    i32.store offset=56
    block  ;; label = @1
      local.get 2
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=24
        local.set 1
        local.get 0
        i32.load offset=28
        local.set 2
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      i32.load offset=12
      local.tee 1
      i32.store offset=24
      local.get 0
      local.get 1
      local.get 2
      i32.load offset=16
      i32.add
      local.tee 2
      i32.store offset=28
    end
    local.get 0
    i32.const 0
    i32.store offset=44
    local.get 0
    i32.const 0
    i32.store offset=20
    local.get 0
    i32.const 1073741823
    i32.store offset=36
    local.get 0
    local.get 2
    local.get 1
    i32.sub
    i32.store offset=32
    local.get 0)
  ;; Function 1964
  ;; Public source: OT::cff2::accelerator_templ_t<CFF::cff2_private_dict_opset_t, CFF::cff2_private_dict_values_base_t<CFF::dict_val_t>>::_fini() | third_party/externals/harfbuzz/src/OT/Var/VARC/VARC.cc (shared by several files) | match: close
  ;; Direct call path from pencil_font_collection_clear_caches
  (func $via_font_collection_clear_caches_1964 (type 0) (param i32)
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
    i32.load offset=52
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=56
      local.get 0
      i32.load offset=60
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=60
    local.get 0
    i64.const 0
    i64.store offset=52 align=4
    local.get 0
    i32.load offset=104
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.load offset=108
      local.tee 2
      if  ;; label = @2
        local.get 0
        i32.load offset=112
        local.get 2
        i32.const 28
        i32.mul
        i32.add
        local.set 1
        loop  ;; label = @3
          local.get 1
          i32.const 24
          i32.sub
          local.tee 3
          i32.load
          i32.const 1
          i32.sub
          i32.const -3
          i32.le_u
          if  ;; label = @4
            local.get 1
            i32.const 20
            i32.sub
            i32.const 0
            i32.store
            local.get 1
            i32.const 16
            i32.sub
            i32.load
            call $free
          end
          local.get 1
          i32.const 20
          i32.sub
          i32.const 0
          i32.store
          local.get 3
          i32.const 0
          i32.store
          local.get 1
          i32.const 16
          i32.sub
          i32.const 0
          i32.store
          local.get 1
          i32.const 28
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
      i32.store offset=108
      local.get 0
      i32.load offset=112
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=112
    local.get 0
    i64.const 0
    i64.store offset=104 align=4
    local.get 0
    i32.load offset=116
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.load offset=120
      local.tee 2
      if  ;; label = @2
        local.get 0
        i32.load offset=124
        local.get 2
        i32.const 28
        i32.mul
        i32.add
        local.set 1
        loop  ;; label = @3
          local.get 1
          i32.const 24
          i32.sub
          local.tee 3
          i32.load
          i32.const 1
          i32.sub
          i32.const -3
          i32.le_u
          if  ;; label = @4
            local.get 1
            i32.const 20
            i32.sub
            i32.const 0
            i32.store
            local.get 1
            i32.const 16
            i32.sub
            i32.load
            call $free
          end
          local.get 1
          i32.const 20
          i32.sub
          i32.const 0
          i32.store
          local.get 3
          i32.const 0
          i32.store
          local.get 1
          i32.const 16
          i32.sub
          i32.const 0
          i32.store
          local.get 1
          i32.const 28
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
      i32.store offset=120
      local.get 0
      i32.load offset=124
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=124
    local.get 0
    i64.const 0
    i64.store offset=116 align=4
    local.get 0
    i32.load offset=44
    call $via_font_collection_clear_caches_210
    local.get 0
    i32.const 0
    i32.store offset=44
    block  ;; label = @1
      local.get 0
      i32.atomic.load offset=128
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.const 0
      i32.atomic.rmw.cmpxchg offset=128
      local.get 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.load
      i32.const 1
      i32.sub
      i32.const -3
      i32.le_u
      if  ;; label = @2
        local.get 1
        i32.const 0
        i32.store offset=4
        local.get 1
        i32.load offset=8
        call $free
      end
      local.get 1
      i32.const 0
      i32.store offset=8
      local.get 1
      i64.const 0
      i64.store align=4
      local.get 1
      call $free
    end)
  ;; Function 1965
  ;; Public source: Sk4px::approxMulDiv255(Sk4px const&) const | src/core/SkBlitMask_opts.cpp | match: exact
  (func $fn_1965 (type 4) (param i32 i32 i32)
    (local v128 v128 v128)
    local.get 0
    local.get 2
    v128.load
    local.tee 3
    local.get 3
    i8x16.shuffle 5 15 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    i16x8.extend_low_i8x16_u
    v128.const i32x4 0x00010001 0x00010001 0x00010001 0x00010001
    i16x8.add
    local.get 1
    v128.load
    local.tee 4
    local.get 3
    i8x16.shuffle 5 15 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    i16x8.extend_low_i8x16_u
    i16x8.mul
    v128.const i32x4 0xff00ff00 0xff00ff00 0xff00ff00 0xff00ff00
    v128.and
    local.get 3
    local.get 3
    i8x16.shuffle 4 14 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    i16x8.extend_low_i8x16_u
    v128.const i32x4 0x00010001 0x00010001 0x00010001 0x00010001
    i16x8.add
    local.get 4
    local.get 3
    i8x16.shuffle 4 14 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    i16x8.extend_low_i8x16_u
    i16x8.mul
    i32.const 8
    i16x8.shr_u
    v128.or
    i32x4.extend_low_i16x8_u
    i64x2.extend_low_i32x4_u
    local.tee 5
    i64x2.extract_lane 0
    i64.const 32
    i64.shl
    i64x2.splat
    local.get 5
    i64x2.extract_lane 1
    i64.const 48
    i64.shl
    i64x2.replace_lane 1
    local.get 3
    local.get 3
    i8x16.shuffle 7 13 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    i16x8.extend_low_i8x16_u
    v128.const i32x4 0x00010001 0x00010001 0x00010001 0x00010001
    i16x8.add
    local.get 4
    local.get 3
    i8x16.shuffle 7 13 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    i16x8.extend_low_i8x16_u
    i16x8.mul
    v128.const i32x4 0xff00ff00 0xff00ff00 0xff00ff00 0xff00ff00
    v128.and
    local.get 3
    local.get 3
    i8x16.shuffle 6 12 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    i16x8.extend_low_i8x16_u
    v128.const i32x4 0x00010001 0x00010001 0x00010001 0x00010001
    i16x8.add
    local.get 4
    local.get 3
    i8x16.shuffle 6 12 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    i16x8.extend_low_i8x16_u
    i16x8.mul
    i32.const 8
    i16x8.shr_u
    v128.or
    i32x4.extend_low_i16x8_u
    i64x2.extend_low_i32x4_u
    local.tee 5
    i64x2.extract_lane 0
    i64.const 48
    i64.shl
    i64x2.splat
    local.get 5
    i64x2.extract_lane 1
    i64.const 32
    i64.shl
    i64x2.replace_lane 1
    v128.or
    local.get 3
    local.get 3
    i8x16.shuffle 3 11 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    i16x8.extend_low_i8x16_u
    v128.const i32x4 0x00010001 0x00010001 0x00010001 0x00010001
    i16x8.add
    local.get 4
    local.get 3
    i8x16.shuffle 3 11 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    i16x8.extend_low_i8x16_u
    i16x8.mul
    v128.const i32x4 0xff00ff00 0xff00ff00 0xff00ff00 0xff00ff00
    v128.and
    local.get 3
    local.get 3
    i8x16.shuffle 2 10 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    i16x8.extend_low_i8x16_u
    v128.const i32x4 0x00010001 0x00010001 0x00010001 0x00010001
    i16x8.add
    local.get 4
    local.get 3
    i8x16.shuffle 2 10 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    i16x8.extend_low_i8x16_u
    i16x8.mul
    i32.const 8
    i16x8.shr_u
    v128.or
    i32x4.extend_low_i16x8_u
    i64x2.extend_low_i32x4_u
    i32.const 16
    i64x2.shl
    local.get 3
    local.get 3
    i8x16.shuffle 1 9 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    i16x8.extend_low_i8x16_u
    v128.const i32x4 0x00010001 0x00010001 0x00010001 0x00010001
    i16x8.add
    local.get 4
    local.get 3
    i8x16.shuffle 1 9 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    i16x8.extend_low_i8x16_u
    i16x8.mul
    v128.const i32x4 0xff00ff00 0xff00ff00 0xff00ff00 0xff00ff00
    v128.and
    local.get 3
    local.get 3
    i8x16.shuffle 0 8 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    i16x8.extend_low_i8x16_u
    v128.const i32x4 0x00010001 0x00010001 0x00010001 0x00010001
    i16x8.add
    local.get 4
    local.get 3
    i8x16.shuffle 0 8 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    i16x8.extend_low_i8x16_u
    i16x8.mul
    i32.const 8
    i16x8.shr_u
    v128.or
    i32x4.extend_low_i16x8_u
    i64x2.extend_low_i32x4_u
    v128.or
    v128.or
    v128.store)
  ;; Function 1966
  ;; Public source: portable::blit_mask_d32_a8_opaque(unsigned int*, unsigned long, unsigned char const*, unsigned long, unsigned int, int, int)::$_0::operator()(Sk4px const&, Sk4px const&) const | src/core/SkBlitMask_opts.cpp | match: exact
  (func $fn_1966 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    i32.const 32
    i32.add
    local.get 1
    local.get 3
    call $fn_1965
    local.get 6
    local.get 3
    v128.load
    local.tee 4
    local.get 4
    i8x16.shuffle 6 15 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    v128.not
    i16x8.extend_low_i8x16_u
    i32x4.extend_low_i16x8_u
    i64x2.extend_low_i32x4_u
    local.tee 5
    i64x2.extract_lane 0
    i64.const 16
    i64.shl
    i64x2.splat
    local.get 5
    i64x2.extract_lane 1
    i64.const 24
    i64.shl
    i64x2.replace_lane 1
    local.get 4
    local.get 4
    i8x16.shuffle 7 14 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    v128.not
    i16x8.extend_low_i8x16_u
    i32x4.extend_low_i16x8_u
    i64x2.extend_low_i32x4_u
    local.tee 5
    i64x2.extract_lane 0
    i64.const 24
    i64.shl
    i64x2.splat
    local.get 5
    i64x2.extract_lane 1
    i64.const 16
    i64.shl
    i64x2.replace_lane 1
    v128.or
    local.get 4
    local.get 4
    i8x16.shuffle 5 13 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    v128.not
    i16x8.extend_low_i8x16_u
    i32x4.extend_low_i16x8_u
    i64x2.extend_low_i32x4_u
    i32.const 8
    i64x2.shl
    local.get 4
    local.get 4
    i8x16.shuffle 4 12 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    v128.not
    i16x8.extend_low_i8x16_u
    i32x4.extend_low_i16x8_u
    i64x2.extend_low_i32x4_u
    v128.or
    v128.or
    i32.const 32
    i64x2.shl
    local.get 4
    local.get 4
    i8x16.shuffle 2 11 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    v128.not
    i16x8.extend_low_i8x16_u
    i32x4.extend_low_i16x8_u
    i64x2.extend_low_i32x4_u
    local.tee 5
    i64x2.extract_lane 0
    i64.const 16
    i64.shl
    i64x2.splat
    local.get 5
    i64x2.extract_lane 1
    i64.const 24
    i64.shl
    i64x2.replace_lane 1
    local.get 4
    local.get 4
    i8x16.shuffle 3 10 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    v128.not
    i16x8.extend_low_i8x16_u
    i32x4.extend_low_i16x8_u
    i64x2.extend_low_i32x4_u
    local.tee 5
    i64x2.extract_lane 0
    i64.const 24
    i64.shl
    i64x2.splat
    local.get 5
    i64x2.extract_lane 1
    i64.const 16
    i64.shl
    i64x2.replace_lane 1
    v128.or
    local.get 4
    local.get 4
    i8x16.shuffle 1 9 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    v128.not
    i16x8.extend_low_i8x16_u
    i32x4.extend_low_i16x8_u
    i64x2.extend_low_i32x4_u
    i32.const 8
    i64x2.shl
    local.get 4
    local.get 4
    i8x16.shuffle 0 8 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    v128.not
    i16x8.extend_low_i8x16_u
    i32x4.extend_low_i16x8_u
    i64x2.extend_low_i32x4_u
    v128.or
    v128.or
    v128.or
    v128.store
    local.get 6
    i32.const 16
    i32.add
    local.get 2
    local.get 6
    call $fn_1965
    local.get 0
    local.get 6
    v128.load offset=16
    local.get 6
    v128.load offset=32
    i8x16.add
    local.tee 4
    local.get 4
    i8x16.shuffle 6 15 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    i16x8.extend_low_i8x16_u
    i32x4.extend_low_i16x8_u
    i64x2.extend_low_i32x4_u
    local.tee 5
    i64x2.extract_lane 0
    i64.const 16
    i64.shl
    i64x2.splat
    local.get 5
    i64x2.extract_lane 1
    i64.const 24
    i64.shl
    i64x2.replace_lane 1
    local.get 4
    local.get 4
    i8x16.shuffle 7 14 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    i16x8.extend_low_i8x16_u
    i32x4.extend_low_i16x8_u
    i64x2.extend_low_i32x4_u
    local.tee 5
    i64x2.extract_lane 0
    i64.const 24
    i64.shl
    i64x2.splat
    local.get 5
    i64x2.extract_lane 1
    i64.const 16
    i64.shl
    i64x2.replace_lane 1
    v128.or
    local.get 4
    local.get 4
    i8x16.shuffle 5 13 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    i16x8.extend_low_i8x16_u
    i32x4.extend_low_i16x8_u
    i64x2.extend_low_i32x4_u
    i32.const 8
    i64x2.shl
    local.get 4
    local.get 4
    i8x16.shuffle 4 12 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    i16x8.extend_low_i8x16_u
    i32x4.extend_low_i16x8_u
    i64x2.extend_low_i32x4_u
    v128.or
    v128.or
    i32.const 32
    i64x2.shl
    local.get 4
    local.get 4
    i8x16.shuffle 2 11 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    i16x8.extend_low_i8x16_u
    i32x4.extend_low_i16x8_u
    i64x2.extend_low_i32x4_u
    local.tee 5
    i64x2.extract_lane 0
    i64.const 16
    i64.shl
    i64x2.splat
    local.get 5
    i64x2.extract_lane 1
    i64.const 24
    i64.shl
    i64x2.replace_lane 1
    local.get 4
    local.get 4
    i8x16.shuffle 3 10 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    i16x8.extend_low_i8x16_u
    i32x4.extend_low_i16x8_u
    i64x2.extend_low_i32x4_u
    local.tee 5
    i64x2.extract_lane 0
    i64.const 24
    i64.shl
    i64x2.splat
    local.get 5
    i64x2.extract_lane 1
    i64.const 16
    i64.shl
    i64x2.replace_lane 1
    v128.or
    local.get 4
    local.get 4
    i8x16.shuffle 1 9 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    i16x8.extend_low_i8x16_u
    i32x4.extend_low_i16x8_u
    i64x2.extend_low_i32x4_u
    i32.const 8
    i64x2.shl
    local.get 4
    local.get 4
    i8x16.shuffle 0 8 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    i16x8.extend_low_i8x16_u
    i32x4.extend_low_i16x8_u
    i64x2.extend_low_i32x4_u
    v128.or
    v128.or
    v128.or
    v128.store
    local.get 6
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 1967
  ;; Public source: ubidi_getMemory | third_party/externals/icu/source/common/ubidi.cpp | match: exact
  (func $fn_1967 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load
        local.tee 5
        i32.eqz
        if  ;; label = @3
          local.get 2
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          local.get 3
          call $fn_228
          local.tee 0
          i32.store
          local.get 0
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        i32.const 1
        local.set 4
        local.get 3
        local.get 1
        i32.load
        i32.le_s
        br_if 1 (;@1;)
        i32.const 0
        local.set 4
        local.get 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 5
        local.get 3
        call $fn_491
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 2
        i32.store
      end
      local.get 1
      local.get 3
      i32.store
      i32.const 1
      local.set 4
    end
    local.get 4)
  ;; Function 1968
  ;; Public source: icu::BreakIterator::buildInstance(icu::Locale const&, char const*, UErrorCode&) | third_party/externals/icu/source/common/brkiter.cpp | match: likely
  (func $fn_1968 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 592
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 0
    i32.store offset=332
    local.get 4
    i32.const 0
    i32.store offset=328
    local.get 4
    i32.const 40
    i32.store offset=280
    local.get 4
    local.get 4
    i32.const 285
    i32.add
    i32.store offset=276
    local.get 4
    i32.const 0
    i32.store16 offset=284
    block  ;; label = @1
      local.get 2
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 4
      i32.const 160
      i32.add
      local.tee 8
      local.tee 3
      i32.const 0
      i32.const 112
      memory.fill
      local.get 4
      i32.const 48
      i32.add
      local.tee 5
      i32.const 0
      i32.const 112
      memory.fill
      i32.const 38404
      local.get 0
      call $fn_778
      i32.const 1
      local.get 2
      call $fn_779
      local.set 10
      block  ;; label = @2
        local.get 2
        i32.load
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        local.get 10
        i32.const 36441
        local.get 8
        local.get 2
        call $fn_955
        local.tee 3
        local.get 1
        local.get 5
        local.get 2
        call $fn_955
        local.tee 5
        local.get 4
        i32.const 272
        i32.add
        local.get 2
        call $fn_1329
        local.set 8
        local.get 2
        i32.load
        local.set 7
        local.get 4
        i32.load offset=272
        i32.const 256
        i32.ge_u
        if  ;; label = @3
          local.get 4
          i32.const 0
          i32.store offset=272
          local.get 7
          i32.const 0
          i32.gt_s
          br_if 1 (;@2;)
          local.get 2
          i32.const 15
          i32.store
          br 1 (;@2;)
        end
        local.get 7
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        local.get 8
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const 276
        i32.add
        block (result i32)  ;; label = @3
          i32.const 0
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          drop
          local.get 2
          i32.load
          i32.const 0
          i32.le_s
          if (result i32)  ;; label = @4
            local.get 5
            i32.eqz
            if  ;; label = @5
              local.get 2
              i32.const 1
              i32.store
              i32.const 0
              br 2 (;@3;)
            end
            local.get 5
            i32.load offset=4
            i32.load
          else
            i32.const 0
          end
        end
        i32.const -1
        local.get 2
        call $fn_278
        drop
        i32.const 0
        local.set 7
        local.get 8
        i32.const 46
        call $fn_1108
        local.tee 6
        if  ;; label = @3
          local.get 6
          i32.const 2
          i32.add
          local.get 4
          i32.const 332
          i32.add
          i32.const 4
          call $fn_1489
          local.get 8
          local.get 4
          i32.const 336
          i32.add
          local.get 6
          local.get 8
          i32.sub
          i32.const 1
          i32.shr_s
          local.tee 7
          call $fn_1489
        end
        local.get 4
        i32.const 336
        i32.add
        local.get 7
        i32.add
        i32.const 0
        i32.store8
      end
      local.get 3
      call $fn_305
      local.get 5
      call $fn_305
      local.get 4
      i32.const 332
      i32.add
      local.get 4
      i32.const 336
      i32.add
      local.get 2
      call $fn_5024
      local.set 8
      local.get 2
      i32.load
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 10
        call $fn_305
        i32.const 0
        local.set 5
        br 1 (;@1;)
      end
      block  ;; label = @2
        i32.const 304
        call $fn_228
        local.tee 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 59170
        call $via_make_webgl_gr_context_315
        i32.const 0
        i32.ne
        local.set 11
        local.get 5
        local.get 2
        call $fn_4911
        local.set 7
        block  ;; label = @3
          block  ;; label = @4
            i32.const 104
            call $fn_228
            local.tee 1
            if  ;; label = @5
              local.get 7
              block (result i32)  ;; label = @6
                local.get 1
                i32.const 2
                i32.store16 offset=40
                local.get 1
                i64.const 0
                i64.store offset=24 align=4
                local.get 1
                i32.const 0
                i32.store offset=32
                local.get 1
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store align=4
                local.get 1
                i32.const 943520
                i32.store offset=36
                local.get 1
                i32.const 0
                i32.store offset=16
                local.get 1
                i32.const 0
                i32.atomic.store offset=28
                local.get 1
                i32.const 1
                i32.store8 offset=100
                local.get 2
                i32.load
                i32.const 0
                i32.le_s
                if  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 8
                      i32.load offset=4
                      local.tee 3
                      i32.load16_u
                      local.tee 6
                      i32.const 20
                      i32.lt_u
                      br_if 0 (;@9;)
                      local.get 3
                      i32.load8_u offset=8
                      br_if 0 (;@9;)
                      local.get 3
                      i32.load8_u offset=9
                      br_if 0 (;@9;)
                      local.get 3
                      i32.load8_u offset=12
                      i32.const 66
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 3
                      i32.load8_u offset=13
                      i32.const 114
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 3
                      i32.load8_u offset=14
                      i32.const 107
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 3
                      i32.load8_u offset=15
                      i32.const 32
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 3
                      i32.load8_u offset=16
                      i32.const 6
                      i32.eq
                      br_if 1 (;@8;)
                    end
                    local.get 2
                    i32.const 3
                    i32.store
                    local.get 1
                    br 2 (;@6;)
                  end
                  local.get 3
                  local.get 6
                  i32.add
                  local.set 3
                  global.get 0
                  i32.const 80
                  i32.sub
                  local.tee 6
                  global.set 0
                  block  ;; label = @8
                    local.get 2
                    i32.load
                    i32.const 0
                    i32.gt_s
                    br_if 0 (;@8;)
                    local.get 1
                    local.get 3
                    i32.store
                    block  ;; label = @9
                      local.get 3
                      i32.load
                      i32.const 45472
                      i32.eq
                      if  ;; label = @10
                        local.get 3
                        i32.load8_u offset=4
                        i32.const 6
                        i32.eq
                        br_if 1 (;@9;)
                      end
                      local.get 2
                      i32.const 3
                      i32.store
                      br 1 (;@8;)
                    end
                    local.get 1
                    i32.const 0
                    i32.store8 offset=100
                    local.get 3
                    i32.load offset=20
                    if  ;; label = @9
                      local.get 1
                      local.get 3
                      local.get 3
                      i32.load offset=16
                      i32.add
                      i32.store offset=4
                    end
                    local.get 3
                    i32.load offset=28
                    if  ;; label = @9
                      local.get 1
                      local.get 3
                      local.get 3
                      i32.load offset=24
                      i32.add
                      i32.store offset=8
                    end
                    local.get 1
                    i32.const 0
                    i32.const -1
                    local.get 3
                    local.get 3
                    i32.load offset=32
                    i32.add
                    local.get 3
                    i32.load offset=36
                    local.get 2
                    call $fn_1718
                    local.tee 9
                    i32.store offset=24
                    local.get 2
                    i32.load
                    i32.const 0
                    i32.gt_s
                    br_if 0 (;@8;)
                    local.get 9
                    i32.load8_s offset=23
                    i32.const -3
                    i32.and
                    if  ;; label = @9
                      local.get 2
                      i32.const 3
                      i32.store
                      br 1 (;@8;)
                    end
                    local.get 1
                    local.get 3
                    local.get 1
                    i32.load
                    local.tee 9
                    i32.load offset=40
                    i32.add
                    local.tee 12
                    i32.store offset=12
                    local.get 6
                    local.get 9
                    i32.load offset=44
                    i32.store offset=12
                    local.get 6
                    local.get 12
                    i32.store offset=8
                    local.get 6
                    local.get 6
                    i64.load offset=8 align=4
                    i64.store
                    local.get 6
                    i32.const 16
                    i32.add
                    local.tee 9
                    local.get 6
                    call $fn_2453
                    local.get 1
                    i32.const 36
                    i32.add
                    local.get 9
                    call $fn_2452
                    local.get 9
                    call $fn_268
                    drop
                    local.get 1
                    local.get 3
                    local.get 1
                    i32.load
                    i32.load offset=48
                    i32.add
                    i32.store offset=16
                    local.get 1
                    local.get 3
                    i32.load offset=52
                    i32.const 2
                    i32.shr_u
                    i32.store offset=20
                    local.get 1
                    i32.const 1
                    i32.atomic.store offset=28
                  end
                  local.get 6
                  i32.const 80
                  i32.add
                  global.set 0
                  local.get 1
                  local.get 8
                  i32.store offset=32
                end
                local.get 1
              end
              local.tee 1
              i32.store offset=224
              local.get 2
              i32.load
              i32.const 0
              i32.gt_s
              br_if 2 (;@3;)
              local.get 1
              i32.load offset=4
              i32.load offset=12
              local.tee 1
              i32.eqz
              br_if 2 (;@3;)
              local.get 7
              local.get 1
              i32.const 2
              i32.shl
              call $fn_228
              local.tee 1
              i32.store offset=292
              local.get 1
              br_if 2 (;@3;)
              br 1 (;@4;)
            end
            local.get 7
            i32.const 0
            i32.store offset=224
            local.get 2
            i32.load
            i32.const 0
            i32.gt_s
            br_if 1 (;@3;)
          end
          local.get 2
          i32.const 7
          i32.store
        end
        local.get 7
        local.get 11
        i32.store8 offset=296
        local.get 7
        local.set 1
        local.get 2
        i32.load
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        local.get 1
        i32.const 4
        i32.add
        local.get 4
        i32.const 12
        i32.add
        local.tee 3
        local.get 4
        i32.load offset=276
        i32.const 0
        call $fn_482
        local.tee 6
        call $fn_3218
        local.get 6
        call $fn_539
        drop
        local.get 1
        i32.const 40
        i32.add
        local.get 3
        block (result i32)  ;; label = @3
          i32.const 0
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          drop
          local.get 2
          i32.load
          i32.const 0
          i32.le_s
          if  ;; label = @4
            local.get 10
            i32.eqz
            if  ;; label = @5
              local.get 2
              i32.const 1
              i32.store
              i32.const 0
              br 2 (;@3;)
            end
            local.get 10
            i32.load offset=12
            i32.load
            br 1 (;@3;)
          end
          i32.const 0
        end
        i32.const 0
        call $fn_482
        local.tee 3
        call $fn_3218
        local.get 3
        call $fn_539
        drop
        local.get 1
        i32.const 76
        i32.add
        local.get 0
        call $fn_1328
      end
      local.get 10
      call $fn_305
      block  ;; label = @2
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 5
        local.get 5
        i32.load
        i32.load offset=4
        call_indirect (type 0)
        i32.const 0
        local.set 5
        br 1 (;@1;)
      end
      local.get 5
      br_if 0 (;@1;)
      local.get 8
      call $fn_507
      i32.const 0
      local.set 5
      local.get 2
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 7
      i32.store
    end
    local.get 4
    i32.load8_u offset=284
    if  ;; label = @1
      local.get 4
      i32.load offset=276
      call $fn_214
    end
    local.get 4
    i32.const 592
    i32.add
    global.set 0
    local.get 5)
  ;; Function 1969
  ;; Public source: SkPreMultiplyColor(unsigned int) | src/core/SkColor.cpp | match: close
  (func $fn_1969 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 255
    i32.and
    local.set 2
    local.get 0
    i32.const 8
    i32.shr_u
    i32.const 255
    i32.and
    local.set 1
    local.get 0
    i32.const 16
    i32.shr_u
    i32.const 255
    i32.and
    local.set 3
    local.get 0
    i32.const 24
    i32.shr_u
    local.tee 0
    i32.const 255
    i32.eq
    if  ;; label = @1
      local.get 1
      i32.const 8
      i32.shl
      local.get 2
      i32.const 16
      i32.shl
      i32.or
      local.get 3
      i32.or
      i32.const -16777216
      i32.or
      return
    end
    local.get 0
    local.get 1
    i32.mul
    i32.const 128
    i32.add
    local.tee 1
    i32.const 8
    i32.shr_u
    local.get 1
    i32.add
    i32.const 261888
    i32.and
    local.get 0
    local.get 2
    i32.mul
    i32.const 257
    i32.mul
    i32.const 32896
    i32.add
    i32.const 33488896
    i32.and
    local.get 0
    i32.const 24
    i32.shl
    local.get 0
    local.get 3
    i32.mul
    i32.const 128
    i32.add
    local.tee 0
    i32.const 8
    i32.shr_u
    local.get 0
    i32.add
    i32.const 8
    i32.shr_u
    i32.or
    i32.or
    i32.or)
  ;; Function 1970
  ;; Public source: SkUTF::CountUTF8(char const*, unsigned long) | src/core/SkUTF.cpp | match: exact
  (func $fn_1970 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      if  ;; label = @2
        i32.const -1
        local.set 2
        local.get 1
        br_if 1 (;@1;)
      end
      i32.const 0
      local.set 2
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.add
      local.set 4
      loop  ;; label = @2
        local.get 2
        i32.const 1
        local.set 1
        local.get 0
        i32.load8_s
        local.tee 3
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          i32.const -1
          local.set 2
          local.get 3
          i32.const -64
          i32.lt_u
          br_if 2 (;@1;)
          local.get 3
          i32.const -12
          i32.gt_u
          br_if 2 (;@1;)
          local.get 3
          i32.const 255
          i32.and
          local.tee 1
          i32.const 254
          i32.and
          i32.const 192
          i32.eq
          br_if 2 (;@1;)
          i32.const -452984832
          local.get 1
          i32.const 3
          i32.shr_u
          i32.const 30
          i32.and
          i32.shr_s
          i32.const 3
          i32.and
          i32.const 1
          i32.add
          local.set 1
        end
        i32.const -1
        local.set 2
        local.get 0
        local.get 1
        i32.add
        local.tee 3
        local.get 4
        i32.gt_u
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 1
          i32.const 2
          i32.lt_s
          br_if 0 (;@3;)
          local.get 0
          i32.load8_s offset=1
          i32.const -65
          i32.gt_s
          br_if 2 (;@1;)
          local.get 1
          i32.const 2
          i32.eq
          br_if 0 (;@3;)
          local.get 0
          i32.load8_s offset=2
          i32.const -65
          i32.gt_s
          br_if 2 (;@1;)
          local.get 1
          i32.const 4
          i32.lt_s
          br_if 0 (;@3;)
          local.get 0
          i32.load8_s offset=3
          i32.const -65
          i32.gt_s
          br_if 2 (;@1;)
          local.get 1
          i32.const 4
          i32.ne
          br_if 2 (;@1;)
        end
        i32.const 1
        i32.add
        local.set 2
        local.get 3
        local.tee 0
        local.get 4
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 2)
  ;; Function 1971
  ;; Public source: icu::UCharsTrieBuilder::write(char16_t const*, int) | third_party/externals/icu/source/common/ucharstriebuilder.cpp | match: exact
  (func $fn_1971 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=84
    local.tee 5
    if  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=92
        local.get 2
        i32.add
        local.tee 6
        local.get 0
        i32.load offset=88
        local.tee 4
        i32.gt_s
        if  ;; label = @3
          loop  ;; label = @4
            local.get 4
            local.tee 3
            i32.const 1
            i32.shl
            local.tee 4
            local.get 6
            i32.le_s
            br_if 0 (;@4;)
          end
          local.get 3
          i32.const 2
          i32.shl
          call $fn_228
          local.tee 5
          i32.eqz
          br_if 1 (;@2;)
          local.get 5
          local.get 4
          local.get 0
          i32.load offset=92
          local.tee 3
          i32.sub
          i32.const 1
          i32.shl
          i32.add
          local.set 7
          local.get 0
          i32.load offset=84
          local.get 0
          i32.load offset=88
          local.get 3
          i32.sub
          i32.const 1
          i32.shl
          i32.add
          local.set 8
          block  ;; label = @4
            local.get 3
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 3
            i32.const 1
            i32.shl
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 7
            local.get 8
            local.get 3
            memory.copy
          end
          local.get 0
          i32.load offset=84
          call $fn_214
          local.get 0
          local.get 4
          i32.store offset=88
          local.get 0
          local.get 5
          i32.store offset=84
        end
        local.get 0
        local.get 6
        i32.store offset=92
        local.get 5
        local.get 4
        local.get 6
        i32.sub
        i32.const 1
        i32.shl
        i32.add
        local.set 3
        block  ;; label = @3
          local.get 2
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 2
          i32.const 1
          i32.shl
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          local.get 1
          local.get 2
          memory.copy
        end
        local.get 0
        i32.load offset=92
        return
      end
      local.get 0
      i32.load offset=84
      call $fn_214
      local.get 0
      i64.const 0
      i64.store offset=84 align=4
    end
    local.get 0
    i32.load offset=92)
  ;; Function 1972
  ;; Public source: SkArenaAllocWithReset::reset() | src/core/SkArenaAlloc.cpp | match: close
  (func $fn_1972 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.load offset=24
    local.set 5
    local.get 0
    i32.load offset=20
    local.set 2
    local.get 0
    i32.load offset=16
    local.set 3
    local.get 0
    i32.load
    local.tee 1
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        i32.const 1
        i32.sub
        i32.load8_u
        local.set 6
        local.get 1
        local.get 1
        i32.const 5
        i32.sub
        i32.load align=1
        call_indirect (type 1)
        local.tee 7
        local.get 6
        i32.sub
        local.set 1
        local.get 7
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 3
    i32.store offset=4
    local.get 0
    local.get 3
    i32.store
    local.get 0
    local.get 2
    local.get 3
    i32.add
    i32.store offset=8
    local.get 0
    local.get 5
    local.get 2
    i32.const 1024
    local.get 2
    select
    local.get 5
    select
    local.tee 6
    i32.const 6
    i32.shl
    local.tee 1
    i32.store offset=12
    local.get 6
    i32.const 67108863
    i32.and
    if (result i32)  ;; label = @1
      local.get 1
    else
      call $fn_1974
      local.get 0
      i32.load offset=12
    end
    i32.const -64
    i32.ge_u
    if  ;; label = @1
      call $fn_1973
    end
    block  ;; label = @1
      local.get 2
      i32.const 4
      i32.le_u
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store offset=8
        local.get 0
        i64.const 0
        i64.store align=4
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=4
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 179
      i32.store align=1
      local.get 0
      local.get 0
      i32.load offset=4
      local.tee 1
      i32.const 4
      i32.add
      i32.store offset=4
      local.get 1
      i32.const 0
      i32.store8 offset=4
      local.get 0
      local.get 0
      i32.load offset=4
      i32.const 1
      i32.add
      local.tee 1
      i32.store
      local.get 0
      local.get 1
      i32.store offset=4
    end
    local.get 0
    local.get 5
    i32.store offset=24
    local.get 0
    local.get 2
    i32.store offset=20
    local.get 0
    local.get 3
    i32.store offset=16
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1973
  ;; Public source: SkFibBlockSizes<4294967295u>::SkFibBlockSizes(unsigned int, unsigned int)::'lambda0'()::operator()() const | src/core/SkArenaAlloc.cpp | match: likely
  (func $fn_1973 (type 25)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 46
    i32.store offset=4
    local.get 0
    i32.const 110503
    i32.store offset=8
    local.get 0
    i32.const 56995
    i32.store
    i32.const 125774
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 1974
  ;; Public source: SkFibBlockSizes<4294967295u>::SkFibBlockSizes(unsigned int, unsigned int)::'lambda'()::operator()() const | src/core/SkArenaAlloc.cpp | match: likely
  (func $fn_1974 (type 25)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 45
    i32.store offset=4
    local.get 0
    i32.const 58122
    i32.store offset=8
    local.get 0
    i32.const 56995
    i32.store
    i32.const 125774
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 1975
  ;; Public source: icu::LocaleKeyFactory::~LocaleKeyFactory() | third_party/externals/icu/source/common/servlkf.cpp | match: exact
  ;; Initial table slot: 4226
  (func $fn_1975 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 1822172
    i32.store
    local.get 0
    i32.const 4
    i32.add
    call $fn_268
    drop
    local.get 0)
  ;; Function 1976
  ;; Public source: icu::LocaleUtility::initLocaleFromName(icu::UnicodeString const&, icu::Locale&) | third_party/externals/icu/source/common/locutil.cpp | match: close
  (func $fn_1976 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=4
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 1
        call $fn_1477
        br 1 (;@1;)
      end
      local.get 2
      i32.const 0
      i32.store offset=124
      local.get 2
      i32.const 40
      i32.store offset=76
      local.get 2
      i32.const 0
      i32.store16 offset=80
      local.get 2
      local.get 2
      i32.const 81
      i32.add
      i32.store offset=72
      local.get 2
      i32.const 0
      i32.store offset=68
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            loop  ;; label = @5
              local.get 0
              i32.const 64
              local.get 4
              local.get 0
              i32.load offset=8
              local.get 0
              i32.load16_s offset=4
              local.tee 3
              i32.const 5
              i32.shr_s
              local.get 3
              i32.const 0
              i32.lt_s
              select
              local.tee 3
              local.get 3
              local.get 4
              i32.gt_s
              select
              local.tee 5
              local.get 3
              local.get 5
              i32.sub
              call $fn_1107
              local.tee 3
              i32.const 0
              i32.ge_s
              if  ;; label = @6
                local.get 2
                i32.const 4
                i32.add
                local.tee 5
                local.get 0
                local.get 4
                local.get 3
                local.get 4
                i32.sub
                call $fn_1199
                local.get 2
                i32.const 72
                i32.add
                local.tee 4
                local.get 5
                local.get 2
                i32.const 68
                i32.add
                local.tee 6
                call $fn_1337
                drop
                local.get 5
                call $fn_268
                drop
                local.get 4
                i32.const 64
                local.get 6
                call $fn_376
                drop
                local.get 3
                i32.const 1
                i32.add
                local.set 4
                local.get 2
                i32.load offset=68
                i32.const 0
                i32.le_s
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
            end
            local.get 2
            i32.const 4
            i32.add
            local.tee 3
            local.get 0
            local.get 4
            i32.const 2147483647
            call $fn_1199
            local.get 2
            i32.const 72
            i32.add
            local.get 3
            local.get 2
            i32.const 68
            i32.add
            call $fn_1337
            drop
            local.get 3
            call $fn_268
            drop
            local.get 2
            i32.load offset=68
            i32.const 0
            i32.le_s
            br_if 1 (;@3;)
          end
          local.get 1
          call $fn_1477
          br 1 (;@2;)
        end
        local.get 2
        i32.const 4
        i32.add
        local.tee 0
        local.get 2
        i32.load offset=72
        call $fn_5000
        local.get 1
        local.get 0
        call $fn_3218
        local.get 0
        call $fn_539
        drop
      end
      local.get 2
      i32.load8_u offset=80
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=72
      call $fn_214
    end
    local.get 2
    i32.const 128
    i32.add
    global.set 0
    local.get 1)
  ;; Function 1977
  ;; Public source: icu::UnicodeSet::applyIntPropertyValue(UProperty, int, UErrorCode&) | third_party/externals/icu/source/common/uniset_props.cpp | match: likely
  (func $fn_1977 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 12
    global.set 0
    block  ;; label = @1
      local.get 3
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=24
      local.get 0
      i32.load offset=48
      i32.or
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.const 28672
            i32.sub
            br_table 2 (;@2;) 1 (;@3;) 0 (;@4;)
          end
          local.get 1
          i32.const 8192
          i32.eq
          if  ;; label = @4
            i32.const 8192
            local.get 3
            call $fn_1473
            local.set 6
            local.get 3
            i32.load
            i32.const 0
            i32.gt_s
            br_if 3 (;@1;)
            local.get 0
            call $fn_1474
            block  ;; label = @5
              local.get 6
              i32.load offset=16
              i32.const 2
              i32.div_s
              local.tee 9
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              i32.const -1
              local.set 5
              loop  ;; label = @6
                local.get 6
                i32.load offset=8
                local.get 8
                i32.const 3
                i32.shl
                i32.add
                local.tee 4
                i32.load
                local.tee 1
                local.get 4
                i32.load offset=4
                i32.const 1
                i32.sub
                local.tee 10
                i32.le_s
                if  ;; label = @7
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      local.get 1
                      local.tee 4
                      call $fn_1717
                      i32.shr_u
                      i32.const 1
                      i32.and
                      if  ;; label = @10
                        local.get 4
                        local.get 5
                        local.get 5
                        i32.const 0
                        i32.lt_s
                        select
                        local.set 5
                        br 1 (;@9;)
                      end
                      local.get 5
                      i32.const 0
                      i32.lt_s
                      br_if 0 (;@9;)
                      local.get 0
                      local.get 5
                      local.get 4
                      i32.const 1
                      i32.sub
                      call $fn_538
                      drop
                      i32.const -1
                      local.set 5
                    end
                    local.get 4
                    i32.const 1
                    i32.add
                    local.set 1
                    local.get 4
                    local.get 10
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 8
                i32.const 1
                i32.add
                local.tee 8
                local.get 9
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 5
              i32.const 0
              i32.lt_s
              br_if 0 (;@5;)
              local.get 0
              local.get 5
              i32.const 1114111
              call $fn_538
              drop
            end
            local.get 0
            i32.load8_u offset=20
            i32.const 1
            i32.and
            i32.eqz
            br_if 3 (;@1;)
            local.get 3
            i32.load
            i32.const 0
            i32.gt_s
            br_if 3 (;@1;)
            local.get 3
            i32.const 7
            i32.store
            br 3 (;@1;)
          end
          local.get 1
          i32.const 75
          i32.le_u
          if  ;; label = @4
            local.get 2
            i32.const 1
            i32.le_u
            if  ;; label = @5
              local.get 1
              local.set 8
              global.get 0
              i32.const 32
              i32.sub
              local.tee 9
              global.set 0
              block  ;; label = @6
                local.get 3
                local.tee 5
                i32.load
                i32.const 0
                i32.gt_s
                br_if 0 (;@6;)
                local.get 1
                i32.const 76
                i32.ge_u
                if  ;; label = @7
                  local.get 3
                  i32.const 1
                  i32.store
                  br 1 (;@6;)
                end
                i32.const 1858044
                call $fn_409
                local.get 8
                i32.const 2
                i32.shl
                i32.const 1857632
                i32.add
                local.tee 11
                i32.load
                local.tee 4
                i32.eqz
                if  ;; label = @7
                  i32.const 0
                  local.set 4
                  block  ;; label = @8
                    local.get 5
                    i32.load
                    i32.const 0
                    i32.gt_s
                    br_if 0 (;@8;)
                    i32.const 152
                    call $fn_228
                    local.tee 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 5
                      i32.const 7
                      i32.store
                      br 1 (;@8;)
                    end
                    local.get 1
                    call $fn_527
                    local.set 1
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 8
                          i32.const 65
                          i32.sub
                          i32.const 6
                          i32.gt_u
                          if  ;; label = @12
                            local.get 1
                            local.set 4
                            br 1 (;@11;)
                          end
                          local.get 5
                          call $fn_3202
                          local.set 3
                          local.get 5
                          i32.load
                          i32.const 0
                          i32.gt_s
                          if  ;; label = @12
                            local.get 1
                            local.set 3
                            br 3 (;@9;)
                          end
                          local.get 9
                          local.get 1
                          i32.store offset=8
                          local.get 9
                          i32.const 4074
                          i32.store offset=12
                          local.get 9
                          v128.const i32x4 0x00000feb 0x00000fec 0x00000000 0x00000000
                          v128.store offset=16 align=4
                          global.get 0
                          i32.const 112
                          i32.sub
                          local.tee 4
                          global.set 0
                          block  ;; label = @12
                            local.get 8
                            i32.const 72
                            i32.sub
                            i32.const -7
                            i32.lt_u
                            br_if 0 (;@12;)
                            local.get 5
                            i32.load
                            i32.const 0
                            i32.gt_s
                            br_if 0 (;@12;)
                            i32.const 65
                            local.get 8
                            local.get 8
                            i32.const 71
                            i32.eq
                            local.tee 7
                            select
                            local.tee 6
                            i32.const 70
                            local.get 8
                            local.get 7
                            select
                            local.tee 13
                            i32.gt_u
                            br_if 0 (;@12;)
                            local.get 3
                            i32.const 8
                            i32.add
                            local.set 14
                            local.get 4
                            i32.const 42
                            i32.add
                            local.set 15
                            loop  ;; label = @13
                              local.get 6
                              i32.const 2
                              i32.shl
                              local.get 14
                              i32.add
                              i32.const 260
                              i32.sub
                              i32.load
                              local.tee 3
                              if  ;; label = @14
                                local.get 4
                                local.get 3
                                i32.store offset=8
                                local.get 4
                                i32.load offset=8
                                local.set 7
                                local.get 4
                                i32.const 12
                                i32.add
                                local.tee 3
                                i64.const 0
                                i64.store offset=92 align=4
                                local.get 3
                                i32.const 0
                                i32.store offset=88
                                local.get 3
                                i32.const 2
                                i32.store16 offset=28
                                local.get 3
                                i32.const 943520
                                i32.store offset=24
                                local.get 3
                                i32.const 0
                                i32.store8 offset=20
                                local.get 3
                                i64.const -1
                                i64.store offset=12 align=4
                                local.get 3
                                local.get 7
                                i32.store offset=8
                                local.get 3
                                local.get 7
                                i32.store offset=4
                                local.get 3
                                local.get 7
                                i32.store
                                local.get 5
                                i32.load
                                i32.const 0
                                i32.le_s
                                if  ;; label = @15
                                  block  ;; label = @16
                                    i32.const 20
                                    call $fn_228
                                    local.tee 7
                                    if  ;; label = @17
                                      local.get 3
                                      local.get 7
                                      local.get 5
                                      call $fn_1326
                                      i32.store offset=96
                                      br 1 (;@16;)
                                    end
                                    local.get 3
                                    i32.const 0
                                    i32.store offset=96
                                    local.get 5
                                    i32.const 7
                                    i32.store
                                  end
                                end
                                local.get 4
                                local.get 4
                                i32.load offset=8
                                i32.store offset=4
                                local.get 3
                                local.get 5
                                call $fn_4956
                                if  ;; label = @15
                                  loop  ;; label = @16
                                    local.get 9
                                    i32.load offset=8
                                    i32.const 0
                                    local.get 15
                                    local.get 4
                                    i32.load offset=52
                                    local.get 4
                                    i32.load16_s offset=40
                                    local.tee 7
                                    i32.const 2
                                    i32.and
                                    select
                                    local.get 7
                                    i32.const 17
                                    i32.and
                                    select
                                    local.get 4
                                    i32.load offset=44
                                    local.get 7
                                    i32.const 5
                                    i32.shr_s
                                    local.get 7
                                    i32.const 0
                                    i32.lt_s
                                    select
                                    local.get 9
                                    i32.load offset=20
                                    call_indirect (type 4)
                                    local.get 3
                                    local.get 5
                                    call $fn_4956
                                    br_if 0 (;@16;)
                                  end
                                end
                                local.get 3
                                i32.load offset=96
                                local.tee 7
                                if  ;; label = @15
                                  local.get 7
                                  local.get 7
                                  i32.load
                                  i32.load offset=4
                                  call_indirect (type 0)
                                end
                                local.get 3
                                i32.const 24
                                i32.add
                                call $fn_268
                                drop
                              end
                              local.get 6
                              local.get 13
                              i32.ne
                              local.get 6
                              i32.const 1
                              i32.add
                              local.set 6
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 4
                          i32.const 112
                          i32.add
                          global.set 0
                          local.get 1
                          local.set 4
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 8
                              i32.const 65
                              i32.sub
                              local.tee 3
                              br_table 1 (;@12;) 0 (;@13;) 0 (;@13;) 0 (;@13;) 0 (;@13;) 0 (;@13;) 1 (;@12;) 0 (;@13;)
                            end
                            local.get 1
                            call $fn_2424
                            i32.const 0
                            local.set 4
                          end
                          local.get 3
                          br_table 0 (;@11;) 1 (;@10;) 1 (;@10;) 1 (;@10;) 1 (;@10;) 1 (;@10;) 0 (;@11;) 1 (;@10;)
                        end
                        local.get 8
                        local.get 5
                        call $fn_1473
                        local.set 7
                        i32.const 0
                        local.set 1
                        local.get 5
                        i32.load
                        i32.const 0
                        i32.gt_s
                        br_if 0 (;@10;)
                        block  ;; label = @11
                          local.get 7
                          i32.load offset=16
                          i32.const 2
                          i32.div_s
                          local.tee 13
                          i32.const 0
                          i32.le_s
                          br_if 0 (;@11;)
                          i32.const -1
                          local.set 1
                          loop  ;; label = @12
                            local.get 7
                            i32.load offset=8
                            local.get 10
                            i32.const 3
                            i32.shl
                            i32.add
                            local.tee 6
                            i32.load
                            local.tee 3
                            local.get 6
                            i32.load offset=4
                            i32.const 1
                            i32.sub
                            local.tee 14
                            i32.le_s
                            if  ;; label = @13
                              loop  ;; label = @14
                                local.get 3
                                local.set 6
                                block  ;; label = @15
                                  local.get 8
                                  i32.const 75
                                  i32.le_u
                                  if (result i32)  ;; label = @16
                                    local.get 8
                                    i32.const 12
                                    i32.mul
                                    i32.const 1819248
                                    i32.add
                                    local.tee 3
                                    local.get 6
                                    local.get 8
                                    local.get 3
                                    i32.load offset=8
                                    call_indirect (type 5)
                                  else
                                    i32.const 0
                                  end
                                  if  ;; label = @16
                                    local.get 6
                                    local.get 1
                                    local.get 1
                                    i32.const 0
                                    i32.lt_s
                                    select
                                    local.set 1
                                    br 1 (;@15;)
                                  end
                                  local.get 1
                                  i32.const 0
                                  i32.lt_s
                                  br_if 0 (;@15;)
                                  local.get 4
                                  local.get 1
                                  local.get 6
                                  i32.const 1
                                  i32.sub
                                  call $fn_538
                                  drop
                                  i32.const -1
                                  local.set 1
                                end
                                local.get 6
                                i32.const 1
                                i32.add
                                local.set 3
                                local.get 6
                                local.get 14
                                i32.ne
                                br_if 0 (;@14;)
                              end
                            end
                            local.get 10
                            i32.const 1
                            i32.add
                            local.tee 10
                            local.get 13
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          local.get 1
                          i32.const 0
                          i32.lt_s
                          br_if 0 (;@11;)
                          local.get 4
                          local.get 1
                          i32.const 1114111
                          call $fn_538
                          drop
                        end
                        local.get 4
                        call $fn_2424
                        br 2 (;@8;)
                      end
                      local.get 4
                      local.set 3
                      local.get 1
                      local.set 4
                      local.get 3
                      i32.eqz
                      br_if 1 (;@8;)
                    end
                    local.get 3
                    call $fn_336
                    call $fn_222
                  end
                  local.get 11
                  local.get 4
                  i32.store
                end
                i32.const 1858068
                i32.atomic.load
                drop
              end
              local.get 9
              i32.const 32
              i32.add
              global.set 0
              local.get 4
              i32.const 0
              local.get 5
              i32.load
              local.tee 1
              i32.const 0
              i32.le_s
              select
              local.set 3
              local.get 1
              i32.const 0
              i32.gt_s
              br_if 4 (;@1;)
              local.get 0
              local.get 3
              i32.const 1
              call $fn_2430
              drop
              local.get 2
              br_if 4 (;@1;)
              local.get 0
              call $fn_2426
              call $fn_2427
              br 4 (;@1;)
            end
            local.get 0
            call $fn_1474
            br 3 (;@1;)
          end
          local.get 1
          i32.const 4096
          i32.sub
          i32.const 26
          i32.le_u
          if  ;; label = @4
            local.get 1
            local.get 3
            call $fn_1473
            local.set 4
            local.get 12
            local.get 2
            i32.store offset=12
            local.get 12
            local.get 1
            i32.store offset=8
            local.get 0
            i32.const 4079
            local.get 12
            i32.const 8
            i32.add
            local.get 4
            local.get 3
            call $fn_3190
            br 3 (;@1;)
          end
          local.get 3
          i32.const 1
          i32.store
          br 2 (;@1;)
        end
        i32.const 28673
        local.get 3
        call $fn_1473
        local.set 6
        local.get 3
        i32.load
        i32.const 0
        i32.gt_s
        br_if 1 (;@1;)
        local.get 0
        call $fn_1474
        block  ;; label = @3
          local.get 6
          i32.load offset=16
          i32.const 2
          i32.div_s
          local.tee 9
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          i32.const -1
          local.set 5
          loop  ;; label = @4
            local.get 6
            i32.load offset=8
            local.get 8
            i32.const 3
            i32.shl
            i32.add
            local.tee 4
            i32.load
            local.tee 1
            local.get 4
            i32.load offset=4
            i32.const 1
            i32.sub
            local.tee 10
            i32.le_s
            if  ;; label = @5
              loop  ;; label = @6
                block  ;; label = @7
                  block (result i32)  ;; label = @8
                    local.get 1
                    local.set 4
                    local.get 2
                    i32.const 11
                    i32.le_u
                    if (result i32)  ;; label = @9
                      local.get 4
                      i32.const 2
                      call $fn_2003
                      local.tee 1
                      i32.const 26
                      i32.shr_u
                      local.tee 7
                      local.get 2
                      i32.const 699768
                      i32.add
                      i32.load8_u
                      local.tee 11
                      i32.and
                      i32.const 0
                      i32.ne
                      local.get 1
                      i32.const -1073741824
                      i32.lt_u
                      i32.and
                      local.get 2
                      i32.const 10
                      i32.sub
                      i32.const -6
                      i32.ge_u
                      br_if 1 (;@8;)
                      drop
                      local.get 7
                      local.get 11
                      i32.eq
                    else
                      i32.const 0
                    end
                  end
                  if  ;; label = @8
                    local.get 4
                    local.get 5
                    local.get 5
                    i32.const 0
                    i32.lt_s
                    select
                    local.set 5
                    br 1 (;@7;)
                  end
                  local.get 5
                  i32.const 0
                  i32.lt_s
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 5
                  local.get 4
                  i32.const 1
                  i32.sub
                  call $fn_538
                  drop
                  i32.const -1
                  local.set 5
                end
                local.get 4
                i32.const 1
                i32.add
                local.set 1
                local.get 4
                local.get 10
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 8
            i32.const 1
            i32.add
            local.tee 8
            local.get 9
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 5
          i32.const 0
          i32.lt_s
          br_if 0 (;@3;)
          local.get 0
          local.get 5
          i32.const 1114111
          call $fn_538
          drop
        end
        local.get 0
        i32.load8_u offset=20
        i32.const 1
        i32.and
        i32.eqz
        br_if 1 (;@1;)
        local.get 3
        i32.load
        i32.const 0
        i32.gt_s
        br_if 1 (;@1;)
        local.get 3
        i32.const 7
        i32.store
        br 1 (;@1;)
      end
      i32.const 28672
      local.get 3
      call $fn_1473
      local.set 6
      local.get 3
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      call $fn_1474
      block  ;; label = @2
        local.get 6
        i32.load offset=16
        i32.const 2
        i32.div_s
        local.tee 10
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        i32.const -1
        local.set 5
        loop  ;; label = @3
          local.get 6
          i32.load offset=8
          local.get 8
          i32.const 3
          i32.shl
          i32.add
          local.tee 4
          i32.load
          local.tee 1
          local.get 4
          i32.load offset=4
          i32.const 1
          i32.sub
          local.tee 7
          i32.le_s
          if  ;; label = @4
            loop  ;; label = @5
              block  ;; label = @6
                block (result i32)  ;; label = @7
                  block (result i32)  ;; label = @8
                    local.get 1
                    local.tee 4
                    i32.const 55295
                    i32.le_u
                    if  ;; label = @9
                      local.get 4
                      i32.const 31
                      i32.and
                      local.get 4
                      i32.const 4
                      i32.shr_u
                      i32.const 268435454
                      i32.and
                      i32.const 440928
                      i32.add
                      i32.load16_u
                      i32.const 2
                      i32.shl
                      i32.add
                      br 1 (;@8;)
                    end
                    local.get 4
                    i32.const 65535
                    i32.le_u
                    if  ;; label = @9
                      local.get 4
                      i32.const 31
                      i32.and
                      local.get 4
                      i32.const 4
                      i32.shr_u
                      i32.const 268435454
                      i32.and
                      i32.const 441568
                      i32.const 440928
                      local.get 4
                      i32.const 56320
                      i32.lt_u
                      select
                      i32.add
                      i32.load16_u
                      i32.const 2
                      i32.shl
                      i32.add
                      br 1 (;@8;)
                    end
                    i32.const 6052
                    local.get 4
                    i32.const 1114111
                    i32.gt_u
                    br_if 0 (;@8;)
                    drop
                    local.get 4
                    i32.const 31
                    i32.and
                    local.get 4
                    i32.const 4
                    i32.shr_u
                    i32.const 126
                    i32.and
                    i32.const 440928
                    i32.add
                    local.get 4
                    i32.const 10
                    i32.shr_u
                    i32.const 4194302
                    i32.and
                    i32.const 440928
                    i32.add
                    i32.load16_u offset=4160
                    i32.const 1
                    i32.shl
                    i32.add
                    i32.load16_u
                    i32.const 2
                    i32.shl
                    i32.add
                  end
                  i32.const 1
                  i32.shl
                  i32.const 440928
                  i32.add
                  i32.load16_u
                  i32.const 2
                  i32.shl
                  i32.const 364304
                  i32.add
                  i32.load
                  local.tee 1
                  i32.const 1023
                  i32.and
                  local.tee 9
                  local.get 2
                  i32.eq
                  local.get 1
                  i32.const 4095
                  i32.and
                  local.tee 11
                  i32.const 1023
                  i32.le_u
                  br_if 0 (;@7;)
                  drop
                  local.get 9
                  i32.const 1
                  i32.shl
                  i32.const 391568
                  i32.add
                  local.set 1
                  local.get 11
                  i32.const 3072
                  i32.ge_u
                  if  ;; label = @8
                    local.get 1
                    i32.load16_u offset=2
                    i32.const 1
                    i32.shl
                    i32.const 391568
                    i32.add
                    local.set 1
                  end
                  local.get 2
                  i32.const 32767
                  i32.le_u
                  if (result i32)  ;; label = @8
                    loop  ;; label = @9
                      local.get 1
                      i32.load16_u
                      local.set 9
                      local.get 1
                      i32.const 2
                      i32.add
                      local.set 1
                      local.get 2
                      local.get 9
                      i32.gt_u
                      br_if 0 (;@9;)
                    end
                    local.get 2
                    local.get 9
                    i32.const 32767
                    i32.and
                    i32.eq
                  else
                    i32.const 0
                  end
                end
                if  ;; label = @7
                  local.get 4
                  local.get 5
                  local.get 5
                  i32.const 0
                  i32.lt_s
                  select
                  local.set 5
                  br 1 (;@6;)
                end
                local.get 5
                i32.const 0
                i32.lt_s
                br_if 0 (;@6;)
                local.get 0
                local.get 5
                local.get 4
                i32.const 1
                i32.sub
                call $fn_538
                drop
                i32.const -1
                local.set 5
              end
              local.get 4
              i32.const 1
              i32.add
              local.set 1
              local.get 4
              local.get 7
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 8
          i32.const 1
          i32.add
          local.tee 8
          local.get 10
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 5
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        local.get 0
        local.get 5
        i32.const 1114111
        call $fn_538
        drop
      end
      local.get 0
      i32.load8_u offset=20
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 3
      i32.const 7
      i32.store
    end
    local.get 12
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 1978
  (func $fn_1978 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i64.const 0
    i64.store offset=24 align=4
    local.get 0
    i32.const 0
    i32.store8 offset=20
    local.get 0
    i64.const 4294967321
    i64.store offset=12 align=4
    local.get 0
    local.get 0
    i32.const 52
    i32.add
    i32.store offset=8
    local.get 0
    i32.const 1818476
    i32.store offset=4
    local.get 0
    i32.const 1818420
    i32.store
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=32 align=4
    local.get 0
    i32.const 0
    i32.store offset=48
    local.get 3
    i64.const -4294967296
    i64.store offset=8 align=4
    local.get 3
    i32.const 1818520
    i32.store offset=4
    local.get 0
    local.get 1
    local.get 3
    i32.const 4
    i32.add
    local.get 2
    call $fn_4922
    block  ;; label = @1
      local.get 2
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 3
      i32.load offset=8
      i32.store
      local.get 1
      local.get 3
      i32.const 1
      call $fn_2448
      drop
      local.get 3
      i32.load
      local.get 1
      i32.load offset=8
      local.get 1
      i32.load16_s offset=4
      local.tee 1
      i32.const 5
      i32.shr_s
      local.get 1
      i32.const 0
      i32.lt_s
      select
      i32.eq
      br_if 0 (;@1;)
      local.get 2
      i32.const 1
      i32.store
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 1979
  (func $fn_1979 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load
    i32.const 0
    i32.le_s
    if (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          i32.const 1857032
          i32.atomic.load
          i32.const 2
          i32.eq
          br_if 0 (;@3;)
          i32.const 1857032
          call $fn_467
          i32.eqz
          br_if 0 (;@3;)
          i32.const 1857040
          i32.const 0
          i32.const 27540
          i32.const 28572
          i32.const 4026
          i32.const 0
          local.get 0
          call $fn_2000
          local.tee 2
          i32.store
          block  ;; label = @4
            local.get 0
            i32.load
            local.tee 1
            i32.const 0
            i32.gt_s
            br_if 0 (;@4;)
            local.get 2
            call $fn_1712
            local.tee 1
            i32.load
            local.tee 3
            i32.const 11
            i32.le_s
            if  ;; label = @5
              i32.const 3
              local.set 1
              local.get 0
              i32.const 3
              i32.store
              br 1 (;@4;)
            end
            local.get 1
            i32.load offset=4
            local.tee 2
            local.get 3
            i32.const 2
            i32.shl
            local.tee 3
            i32.sub
            local.tee 4
            i32.const 16
            i32.ge_s
            if  ;; label = @5
              i32.const 1857008
              i32.const -1
              i32.const -1
              local.get 1
              local.get 3
              i32.add
              local.get 4
              local.get 0
              call $fn_1718
              i32.store
            end
            local.get 1
            i32.load offset=8
            local.tee 3
            local.get 2
            i32.sub
            local.tee 4
            i32.const 16
            i32.ge_s
            if  ;; label = @5
              i32.const 1857012
              i32.const -1
              i32.const -1
              local.get 1
              local.get 2
              i32.add
              local.get 4
              local.get 0
              call $fn_1718
              i32.store
            end
            local.get 1
            i32.load offset=12
            local.get 3
            i32.sub
            local.tee 2
            i32.const 16
            i32.ge_s
            if  ;; label = @5
              i32.const 1857016
              i32.const -1
              i32.const -1
              local.get 1
              local.get 3
              i32.add
              local.get 2
              local.get 0
              call $fn_1718
              i32.store
            end
            i32.const 1857020
            local.get 1
            i32.load offset=36
            local.tee 1
            i32.const 24
            i32.shr_u
            i32.store
            i32.const 1857024
            local.get 1
            i32.const 16
            i32.shr_u
            i32.const 255
            i32.and
            i32.store
            i32.const 1857028
            local.get 1
            i32.const 8
            i32.shr_u
            i32.const 255
            i32.and
            i32.store
            i32.const 19
            i32.const 4027
            call $fn_490
            local.get 0
            i32.load
            local.set 1
          end
          i32.const 1857036
          local.get 1
          i32.store
          i32.const 1856424
          i32.load
          drop
          i32.const 1857032
          i32.const 2
          i32.atomic.store
          i32.const 1856432
          i32.load
          drop
          br 1 (;@2;)
        end
        i32.const 1857036
        i32.load
        local.tee 1
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.store
      end
      local.get 0
      i32.load
      i32.const 0
      i32.le_s
    else
      i32.const 0
    end)
  ;; Function 1980
  (func $fn_1980 (type 1) (param i32) (result i32)
    block (result i32)  ;; label = @1
      local.get 0
      i32.const 55295
      i32.le_u
      if  ;; label = @2
        local.get 0
        i32.const 31
        i32.and
        local.get 0
        i32.const 4
        i32.shr_u
        i32.const 268435454
        i32.and
        i32.const 672992
        i32.add
        i32.load16_u
        i32.const 2
        i32.shl
        i32.add
        br 1 (;@1;)
      end
      local.get 0
      i32.const 65535
      i32.le_u
      if  ;; label = @2
        local.get 0
        i32.const 31
        i32.and
        local.get 0
        i32.const 4
        i32.shr_u
        i32.const 268435454
        i32.and
        i32.const 673632
        i32.const 672992
        local.get 0
        i32.const 56320
        i32.lt_u
        select
        i32.add
        i32.load16_u
        i32.const 2
        i32.shl
        i32.add
        br 1 (;@1;)
      end
      i32.const 3796
      local.get 0
      i32.const 1114111
      i32.gt_u
      br_if 0 (;@1;)
      drop
      local.get 0
      i32.const 31
      i32.and
      local.get 0
      i32.const 4
      i32.shr_u
      i32.const 126
      i32.and
      i32.const 672992
      i32.add
      local.get 0
      i32.const 10
      i32.shr_u
      i32.const 4194302
      i32.and
      i32.const 672992
      i32.add
      i32.load16_u offset=4160
      i32.const 1
      i32.shl
      i32.add
      i32.load16_u
      i32.const 2
      i32.shl
      i32.add
    end
    i32.const 1
    i32.shl
    i32.const 672992
    i32.add
    i32.load16_u
    i32.const 31
    i32.and)
  ;; Function 1981
  ;; Public source: icu::initSingletons(char const*, UErrorCode&) | third_party/externals/icu/source/common/loadednormalizer2impl.cpp | match: close
  (func $fn_1981 (type 2) (param i32 i32)
    (local i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.const 68824
        call $fn_235
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 0
          block  ;; label = @4
            local.get 1
            i32.load
            i32.const 0
            i32.gt_s
            br_if 0 (;@4;)
            i32.const 64
            call $fn_228
            local.tee 2
            i32.eqz
            if  ;; label = @5
              local.get 1
              i32.const 7
              i32.store
              br 1 (;@4;)
            end
            local.get 2
            i64.const 0
            i64.store offset=44 align=4
            local.get 2
            i32.const 0
            i32.store offset=32
            local.get 2
            i64.const 0
            i64.store offset=56 align=4
            local.get 2
            i32.const 0
            i32.store offset=52
            local.get 2
            i32.const 1819064
            i32.store
            local.get 2
            i32.const 68824
            local.get 1
            call $fn_3194
            local.get 2
            local.get 1
            call $fn_3195
            local.set 0
          end
          i32.const 1856968
          local.get 0
          i32.store
          br 1 (;@2;)
        end
        local.get 0
        i32.const 57929
        call $fn_235
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 0
          block  ;; label = @4
            local.get 1
            i32.load
            i32.const 0
            i32.gt_s
            br_if 0 (;@4;)
            i32.const 64
            call $fn_228
            local.tee 2
            i32.eqz
            if  ;; label = @5
              local.get 1
              i32.const 7
              i32.store
              br 1 (;@4;)
            end
            local.get 2
            i64.const 0
            i64.store offset=44 align=4
            local.get 2
            i32.const 0
            i32.store offset=32
            local.get 2
            i64.const 0
            i64.store offset=56 align=4
            local.get 2
            i32.const 0
            i32.store offset=52
            local.get 2
            i32.const 1819064
            i32.store
            local.get 2
            i32.const 57929
            local.get 1
            call $fn_3194
            local.get 2
            local.get 1
            call $fn_3195
            local.set 0
          end
          i32.const 1856972
          local.get 0
          i32.store
          br 1 (;@2;)
        end
        local.get 0
        i32.const 57920
        call $fn_235
        br_if 1 (;@1;)
        i32.const 0
        local.set 0
        block  ;; label = @3
          local.get 1
          i32.load
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
          i32.const 64
          call $fn_228
          local.tee 2
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.const 7
            i32.store
            br 1 (;@3;)
          end
          local.get 2
          i64.const 0
          i64.store offset=44 align=4
          local.get 2
          i32.const 0
          i32.store offset=32
          local.get 2
          i64.const 0
          i64.store offset=56 align=4
          local.get 2
          i32.const 0
          i32.store offset=52
          local.get 2
          i32.const 1819064
          i32.store
          local.get 2
          i32.const 57920
          local.get 1
          call $fn_3194
          local.get 2
          local.get 1
          call $fn_3195
          local.set 0
        end
        i32.const 1856976
        local.get 0
        i32.store
      end
      i32.const 14
      i32.const 4019
      call $fn_490
      return
    end
    call $fn_225
    unreachable)
  ;; Function 1982
  (func $fn_1982 (type 1) (param i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          i32.const 1856960
          i32.atomic.load
          i32.const 2
          i32.eq
          br_if 0 (;@3;)
          i32.const 1856960
          call $fn_467
          i32.eqz
          br_if 0 (;@3;)
          i32.const 1856948
          local.get 0
          call $fn_2413
          i32.store
          i32.const 15
          i32.const 3958
          call $fn_490
          i32.const 1856964
          local.get 0
          i32.load
          i32.store
          i32.const 1856424
          i32.load
          drop
          i32.const 1856960
          i32.const 2
          i32.atomic.store
          i32.const 1856432
          i32.load
          drop
          br 1 (;@2;)
        end
        i32.const 1856964
        i32.load
        local.tee 1
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.store
      end
      i32.const 1856948
      i32.load
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.set 2
    end
    local.get 2)
  ;; Function 1983
  ;; Public source: icu::Normalizer2Impl::compose(char16_t const*, char16_t const*, signed char, signed char, icu::ReorderingBuffer&, UErrorCode&) const | third_party/externals/icu/source/common/normalizer2impl.cpp | match: likely
  (func $fn_1983 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load16_u offset=6
    local.set 17
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            br_if 0 (;@4;)
            local.get 1
            local.set 7
            loop  ;; label = @5
              local.get 7
              local.tee 8
              i32.load16_u
              local.tee 2
              if  ;; label = @6
                local.get 8
                i32.const 2
                i32.add
                local.set 7
                local.get 2
                local.get 17
                i32.lt_u
                br_if 1 (;@5;)
              end
            end
            block  ;; label = @5
              local.get 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              local.get 8
              i32.eq
              br_if 0 (;@5;)
              local.get 5
              local.get 1
              local.get 8
              local.get 6
              call $fn_682
              drop
            end
            i32.const 0
            local.set 7
            local.get 6
            i32.load
            i32.const 0
            i32.gt_s
            br_if 1 (;@3;)
            local.get 8
            i32.const 0
            call $fn_1108
            local.set 2
            local.get 1
            local.get 8
            i32.eq
            br_if 0 (;@4;)
            local.get 8
            i32.const 2
            i32.sub
            local.tee 1
            i32.load16_u
            local.tee 11
            i32.const 64512
            i32.and
            i32.const 55296
            i32.eq
            if  ;; label = @5
              local.get 8
              local.set 1
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 0
              i32.load offset=32
              local.tee 9
              i32.load offset=4
              local.get 11
              i32.const 63
              i32.and
              i32.const 1
              i32.shl
              i32.add
              local.get 9
              i32.load
              local.get 11
              i32.const 5
              i32.shr_u
              i32.const 2046
              i32.and
              i32.add
              i32.load16_u
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u
              local.tee 9
              i32.const 1
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.eqz
              if  ;; label = @6
                local.get 8
                local.set 1
                br 2 (;@4;)
              end
              local.get 9
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 8
                local.set 1
                br 2 (;@4;)
              end
              block  ;; label = @6
                local.get 0
                i32.load16_u offset=22
                local.get 9
                i32.gt_u
                br_if 0 (;@6;)
                local.get 9
                local.get 0
                i32.load16_u offset=26
                i32.ge_u
                br_if 0 (;@6;)
                local.get 9
                i32.const 6
                i32.and
                i32.const 3
                i32.ge_u
                br_if 1 (;@5;)
                local.get 8
                local.set 1
                br 2 (;@4;)
              end
              local.get 0
              i32.load offset=36
              local.get 9
              i32.const 65534
              i32.and
              i32.add
              i32.load16_u
              i32.const 512
              i32.ge_u
              br_if 0 (;@5;)
              local.get 8
              local.set 1
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 5
              i32.load offset=16
              local.tee 9
              local.get 5
              i32.load offset=8
              local.tee 8
              i32.sub
              i32.const 3
              i32.ge_s
              if  ;; label = @6
                local.get 5
                local.get 9
                i32.const 2
                i32.sub
                local.tee 8
                i32.store offset=16
                local.get 5
                local.get 5
                i32.load offset=20
                i32.const 1
                i32.add
                i32.store offset=20
                br 1 (;@5;)
              end
              local.get 5
              local.get 8
              i32.store offset=16
              local.get 5
              i32.const 29
              local.get 5
              i32.load offset=4
              local.tee 9
              i32.load offset=12
              local.get 9
              i32.load16_u offset=4
              i32.const 2
              i32.and
              select
              i32.store offset=20
            end
            local.get 5
            local.get 8
            i32.store offset=12
            local.get 5
            i32.const 0
            i32.store8 offset=24
          end
          block  ;; label = @4
            local.get 1
            local.get 2
            i32.eq
            if  ;; label = @5
              local.get 1
              local.set 8
              br 1 (;@4;)
            end
            local.get 1
            local.set 8
            loop  ;; label = @5
              local.get 8
              local.set 9
              local.get 1
              local.set 8
              block  ;; label = @6
                loop  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 17
                      local.get 8
                      local.tee 11
                      i32.load16_u
                      local.tee 7
                      i32.le_u
                      if  ;; label = @10
                        local.get 0
                        i32.load offset=32
                        local.tee 14
                        i32.load offset=4
                        local.tee 10
                        local.get 7
                        i32.const 63
                        i32.and
                        i32.const 1
                        i32.shl
                        i32.add
                        local.get 14
                        i32.load
                        local.get 7
                        i32.const 5
                        i32.shr_u
                        i32.const 2046
                        i32.and
                        i32.add
                        i32.load16_u
                        i32.const 1
                        i32.shl
                        i32.add
                        i32.load16_u
                        local.tee 13
                        local.get 0
                        i32.load16_u offset=14
                        local.tee 12
                        i32.ge_u
                        br_if 1 (;@9;)
                      end
                      local.get 11
                      i32.const 2
                      i32.add
                      local.set 8
                      br 1 (;@8;)
                    end
                    local.get 11
                    i32.const 2
                    i32.add
                    local.set 8
                    local.get 7
                    i32.const 64512
                    i32.and
                    i32.const 55296
                    i32.ne
                    br_if 2 (;@6;)
                    local.get 2
                    local.get 8
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 8
                    i32.load16_u
                    local.tee 1
                    i32.const 64512
                    i32.and
                    i32.const 56320
                    i32.ne
                    br_if 0 (;@8;)
                    block  ;; label = @9
                      local.get 7
                      i32.const 10
                      i32.shl
                      local.get 1
                      i32.add
                      i32.const 56613888
                      i32.sub
                      local.tee 7
                      local.get 14
                      i32.load offset=16
                      i32.ge_s
                      if  ;; label = @10
                        local.get 14
                        i32.load offset=12
                        i32.const 2
                        i32.sub
                        local.set 1
                        br 1 (;@9;)
                      end
                      local.get 14
                      local.get 7
                      call $fn_359
                      local.set 1
                      local.get 0
                      i32.load16_u offset=14
                      local.set 12
                    end
                    local.get 11
                    i32.const 4
                    i32.add
                    local.set 8
                    local.get 10
                    local.get 1
                    i32.const 1
                    i32.shl
                    i32.add
                    i32.load16_u
                    local.tee 13
                    local.get 12
                    i32.const 65535
                    i32.and
                    i32.ge_u
                    br_if 2 (;@6;)
                  end
                  local.get 2
                  local.get 8
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 9
                local.set 8
                br 2 (;@4;)
              end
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
                                      local.get 0
                                      i32.load16_u offset=26
                                      local.get 13
                                      i32.gt_u
                                      if  ;; label = @18
                                        local.get 4
                                        i32.eqz
                                        if  ;; label = @19
                                          i32.const 0
                                          return
                                        end
                                        local.get 13
                                        local.get 0
                                        i32.load16_u offset=22
                                        i32.ge_u
                                        if  ;; label = @19
                                          block  ;; label = @20
                                            local.get 13
                                            i32.const 1
                                            i32.and
                                            if  ;; label = @21
                                              local.get 3
                                              i32.eqz
                                              br_if 12 (;@9;)
                                              local.get 13
                                              i32.const 1
                                              i32.eq
                                              br_if 12 (;@9;)
                                              local.get 13
                                              i32.const 6
                                              i32.and
                                              i32.const 3
                                              i32.lt_u
                                              br_if 12 (;@9;)
                                              local.get 2
                                              local.get 8
                                              i32.ne
                                              br_if 1 (;@20;)
                                              br 12 (;@9;)
                                            end
                                            local.get 2
                                            local.get 8
                                            i32.eq
                                            br_if 11 (;@9;)
                                          end
                                          local.get 8
                                          i32.load16_u
                                          local.tee 10
                                          local.get 0
                                          i32.load16_u offset=6
                                          i32.lt_u
                                          br_if 10 (;@9;)
                                          local.get 10
                                          i32.const 63488
                                          i32.and
                                          i32.const 55296
                                          i32.ne
                                          if  ;; label = @20
                                            local.get 0
                                            i32.load offset=32
                                            local.tee 12
                                            i32.load
                                            local.get 10
                                            i32.const 5
                                            i32.shr_u
                                            i32.const 2046
                                            i32.and
                                            i32.add
                                            i32.load16_u
                                            local.get 10
                                            i32.const 63
                                            i32.and
                                            i32.add
                                            local.set 1
                                            br 10 (;@10;)
                                          end
                                          local.get 10
                                          i32.const 1024
                                          i32.and
                                          i32.eqz
                                          local.get 8
                                          i32.const 2
                                          i32.add
                                          local.get 2
                                          i32.ne
                                          i32.and
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 0
                                            i32.load offset=32
                                            local.set 12
                                            br 9 (;@11;)
                                          end
                                          local.get 0
                                          i32.load offset=32
                                          local.set 12
                                          local.get 8
                                          i32.load16_u offset=2
                                          local.tee 1
                                          i32.const 64512
                                          i32.and
                                          i32.const 56320
                                          i32.ne
                                          br_if 8 (;@11;)
                                          local.get 10
                                          i32.const 10
                                          i32.shl
                                          local.get 1
                                          i32.add
                                          i32.const 56613888
                                          i32.sub
                                          local.tee 1
                                          local.get 12
                                          i32.load offset=16
                                          i32.ge_s
                                          if  ;; label = @20
                                            local.get 12
                                            i32.load offset=12
                                            i32.const 2
                                            i32.sub
                                            local.set 1
                                            br 10 (;@10;)
                                          end
                                          local.get 12
                                          local.get 1
                                          call $fn_359
                                          local.set 1
                                          local.get 0
                                          i32.load offset=32
                                          local.set 12
                                          br 9 (;@10;)
                                        end
                                        local.get 0
                                        i32.load16_u offset=16
                                        local.get 13
                                        i32.gt_u
                                        if  ;; label = @19
                                          block  ;; label = @20
                                            local.get 13
                                            i32.const 1
                                            i32.and
                                            if  ;; label = @21
                                              local.get 3
                                              i32.eqz
                                              br_if 9 (;@12;)
                                              local.get 13
                                              i32.const 1
                                              i32.eq
                                              br_if 9 (;@12;)
                                              local.get 0
                                              i32.load offset=36
                                              local.get 13
                                              i32.const 65534
                                              i32.and
                                              i32.add
                                              i32.load16_u
                                              i32.const 512
                                              i32.lt_u
                                              br_if 9 (;@12;)
                                              local.get 2
                                              local.get 8
                                              i32.ne
                                              br_if 1 (;@20;)
                                              br 9 (;@12;)
                                            end
                                            local.get 2
                                            local.get 8
                                            i32.eq
                                            br_if 8 (;@12;)
                                          end
                                          local.get 8
                                          i32.load16_u
                                          local.tee 10
                                          local.get 0
                                          i32.load16_u offset=6
                                          i32.lt_u
                                          br_if 7 (;@12;)
                                          local.get 10
                                          i32.const 63488
                                          i32.and
                                          i32.const 55296
                                          i32.ne
                                          if  ;; label = @20
                                            local.get 0
                                            i32.load offset=32
                                            local.tee 1
                                            i32.load
                                            local.get 10
                                            i32.const 5
                                            i32.shr_u
                                            i32.const 2046
                                            i32.and
                                            i32.add
                                            i32.load16_u
                                            local.get 10
                                            i32.const 63
                                            i32.and
                                            i32.add
                                            local.set 7
                                            br 7 (;@13;)
                                          end
                                          local.get 10
                                          i32.const 1024
                                          i32.and
                                          i32.eqz
                                          local.get 8
                                          i32.const 2
                                          i32.add
                                          local.get 2
                                          i32.ne
                                          i32.and
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 0
                                            i32.load offset=32
                                            local.set 1
                                            br 6 (;@14;)
                                          end
                                          local.get 0
                                          i32.load offset=32
                                          local.set 1
                                          local.get 8
                                          i32.load16_u offset=2
                                          local.tee 7
                                          i32.const 64512
                                          i32.and
                                          i32.const 56320
                                          i32.ne
                                          br_if 5 (;@14;)
                                          local.get 10
                                          i32.const 10
                                          i32.shl
                                          local.get 7
                                          i32.add
                                          i32.const 56613888
                                          i32.sub
                                          local.tee 7
                                          local.get 1
                                          i32.load offset=16
                                          i32.ge_s
                                          if  ;; label = @20
                                            local.get 1
                                            i32.load offset=12
                                            i32.const 2
                                            i32.sub
                                            local.set 7
                                            br 7 (;@13;)
                                          end
                                          local.get 1
                                          local.get 7
                                          call $fn_359
                                          local.set 7
                                          local.get 0
                                          i32.load offset=32
                                          local.set 1
                                          br 6 (;@13;)
                                        end
                                        local.get 13
                                        local.get 0
                                        i32.load16_u offset=20
                                        i32.lt_u
                                        br_if 10 (;@8;)
                                        local.get 2
                                        local.get 8
                                        i32.eq
                                        br_if 3 (;@15;)
                                        local.get 8
                                        i32.load16_u
                                        local.tee 10
                                        local.get 0
                                        i32.load16_u offset=6
                                        i32.lt_u
                                        br_if 3 (;@15;)
                                        local.get 10
                                        i32.const 63488
                                        i32.and
                                        i32.const 55296
                                        i32.ne
                                        if  ;; label = @19
                                          local.get 0
                                          i32.load offset=32
                                          local.tee 1
                                          i32.load
                                          local.get 10
                                          i32.const 5
                                          i32.shr_u
                                          i32.const 2046
                                          i32.and
                                          i32.add
                                          i32.load16_u
                                          local.get 10
                                          i32.const 63
                                          i32.and
                                          i32.add
                                          local.set 7
                                          br 3 (;@16;)
                                        end
                                        local.get 10
                                        i32.const 1024
                                        i32.and
                                        i32.eqz
                                        local.get 8
                                        i32.const 2
                                        i32.add
                                        local.get 2
                                        i32.ne
                                        i32.and
                                        i32.eqz
                                        if  ;; label = @19
                                          local.get 0
                                          i32.load offset=32
                                          local.set 1
                                          br 2 (;@17;)
                                        end
                                        local.get 0
                                        i32.load offset=32
                                        local.set 1
                                        local.get 8
                                        i32.load16_u offset=2
                                        local.tee 7
                                        i32.const 64512
                                        i32.and
                                        i32.const 56320
                                        i32.ne
                                        br_if 1 (;@17;)
                                        local.get 10
                                        i32.const 10
                                        i32.shl
                                        local.get 7
                                        i32.add
                                        i32.const 56613888
                                        i32.sub
                                        local.tee 7
                                        local.get 1
                                        i32.load offset=16
                                        i32.ge_s
                                        if  ;; label = @19
                                          local.get 1
                                          i32.load offset=12
                                          i32.const 2
                                          i32.sub
                                          local.set 7
                                          br 3 (;@16;)
                                        end
                                        local.get 1
                                        local.get 7
                                        call $fn_359
                                        local.set 7
                                        local.get 0
                                        i32.load offset=32
                                        local.set 1
                                        br 2 (;@16;)
                                      end
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              local.get 13
                                              i32.const 65024
                                              i32.ne
                                              br_if 0 (;@21;)
                                              local.get 9
                                              local.get 11
                                              i32.eq
                                              br_if 0 (;@21;)
                                              local.get 11
                                              i32.const 2
                                              i32.sub
                                              local.tee 15
                                              i32.load16_u
                                              local.set 14
                                              local.get 7
                                              i32.const 4518
                                              i32.le_u
                                              if  ;; label = @22
                                                local.get 14
                                                i32.const 4352
                                                i32.sub
                                                local.tee 14
                                                i32.const 65535
                                                i32.and
                                                i32.const 18
                                                i32.gt_u
                                                br_if 14 (;@8;)
                                                local.get 4
                                                i32.eqz
                                                if  ;; label = @23
                                                  i32.const 0
                                                  return
                                                end
                                                i32.const 0
                                                local.set 16
                                                local.get 2
                                                local.get 8
                                                i32.eq
                                                br_if 4 (;@18;)
                                                local.get 8
                                                i32.load16_u
                                                local.tee 12
                                                i32.const 4520
                                                i32.sub
                                                i32.const 65535
                                                i32.and
                                                i32.const 26
                                                i32.le_u
                                                if  ;; label = @23
                                                  local.get 8
                                                  i32.const 2
                                                  i32.add
                                                  local.set 8
                                                  local.get 12
                                                  i32.const 4519
                                                  i32.sub
                                                  local.set 16
                                                  br 5 (;@18;)
                                                end
                                                local.get 12
                                                local.get 0
                                                i32.load16_u offset=6
                                                i32.lt_u
                                                br_if 4 (;@18;)
                                                local.get 12
                                                i32.const 63488
                                                i32.and
                                                i32.const 55296
                                                i32.ne
                                                if  ;; label = @23
                                                  local.get 0
                                                  i32.load offset=32
                                                  local.tee 1
                                                  i32.load
                                                  local.get 12
                                                  i32.const 5
                                                  i32.shr_u
                                                  i32.const 2046
                                                  i32.and
                                                  i32.add
                                                  i32.load16_u
                                                  local.get 12
                                                  i32.const 63
                                                  i32.and
                                                  i32.add
                                                  local.set 12
                                                  br 4 (;@19;)
                                                end
                                                local.get 12
                                                i32.const 1024
                                                i32.and
                                                i32.eqz
                                                local.get 8
                                                i32.const 2
                                                i32.add
                                                local.get 2
                                                i32.ne
                                                i32.and
                                                i32.eqz
                                                if  ;; label = @23
                                                  local.get 0
                                                  i32.load offset=32
                                                  local.set 1
                                                  br 3 (;@20;)
                                                end
                                                local.get 0
                                                i32.load offset=32
                                                local.set 1
                                                local.get 8
                                                i32.load16_u offset=2
                                                local.tee 10
                                                i32.const 64512
                                                i32.and
                                                i32.const 56320
                                                i32.ne
                                                br_if 2 (;@20;)
                                                local.get 12
                                                i32.const 10
                                                i32.shl
                                                local.get 10
                                                i32.add
                                                i32.const 56613888
                                                i32.sub
                                                local.tee 10
                                                local.get 1
                                                i32.load offset=16
                                                i32.ge_s
                                                if  ;; label = @23
                                                  local.get 1
                                                  i32.load offset=12
                                                  i32.const 2
                                                  i32.sub
                                                  local.set 12
                                                  br 4 (;@19;)
                                                end
                                                local.get 1
                                                local.get 10
                                                call $fn_359
                                                local.set 12
                                                local.get 0
                                                i32.load offset=32
                                                local.set 1
                                                br 3 (;@19;)
                                              end
                                              local.get 14
                                              i32.const 44032
                                              i32.sub
                                              local.tee 10
                                              i32.const 65535
                                              i32.and
                                              i32.const 28
                                              i32.rem_u
                                              local.get 10
                                              i32.const 11171
                                              i32.gt_u
                                              br_if 13 (;@8;)
                                              br_if 13 (;@8;)
                                              local.get 4
                                              i32.eqz
                                              if  ;; label = @22
                                                i32.const 0
                                                return
                                              end
                                              local.get 9
                                              local.get 15
                                              i32.ne
                                              if  ;; label = @22
                                                local.get 5
                                                local.get 9
                                                local.get 15
                                                local.get 6
                                                call $fn_682
                                                i32.eqz
                                                br_if 21 (;@1;)
                                              end
                                              local.get 8
                                              local.set 1
                                              local.get 5
                                              local.get 7
                                              local.get 14
                                              i32.add
                                              i32.const 4519
                                              i32.sub
                                              i32.const 65535
                                              i32.and
                                              i32.const 0
                                              local.get 6
                                              call $fn_1102
                                              i32.eqz
                                              br_if 20 (;@1;)
                                              br 15 (;@6;)
                                            end
                                            local.get 13
                                            i32.const 65025
                                            i32.lt_u
                                            br_if 12 (;@8;)
                                            local.get 13
                                            i32.const 1
                                            i32.shr_u
                                            local.set 16
                                            block  ;; label = @21
                                              local.get 3
                                              i32.eqz
                                              br_if 0 (;@21;)
                                              local.get 9
                                              local.get 11
                                              i32.eq
                                              br_if 0 (;@21;)
                                              local.get 11
                                              i32.const 2
                                              i32.sub
                                              i32.load16_u
                                              local.set 7
                                              block  ;; label = @22
                                                local.get 11
                                                local.get 9
                                                i32.sub
                                                i32.const 3
                                                i32.lt_s
                                                br_if 0 (;@22;)
                                                local.get 7
                                                i32.const 64512
                                                i32.and
                                                i32.const 56320
                                                i32.ne
                                                br_if 0 (;@22;)
                                                local.get 11
                                                i32.const 4
                                                i32.sub
                                                i32.load16_u
                                                local.tee 1
                                                i32.const 64512
                                                i32.and
                                                i32.const 55296
                                                i32.ne
                                                br_if 0 (;@22;)
                                                local.get 7
                                                local.get 1
                                                i32.const 10
                                                i32.shl
                                                i32.add
                                                i32.const 56613888
                                                i32.sub
                                                local.set 7
                                              end
                                              local.get 7
                                              local.get 0
                                              i32.load16_u offset=4
                                              i32.lt_u
                                              br_if 0 (;@21;)
                                              local.get 7
                                              i32.const 65535
                                              i32.le_u
                                              if  ;; label = @22
                                                local.get 0
                                                i32.load offset=40
                                                local.get 7
                                                i32.const 8
                                                i32.shr_u
                                                i32.add
                                                i32.load8_u
                                                local.tee 1
                                                i32.eqz
                                                br_if 1 (;@21;)
                                                i32.const 1
                                                local.get 7
                                                i32.const 5
                                                i32.shr_u
                                                i32.const 7
                                                i32.and
                                                i32.shl
                                                local.get 1
                                                i32.and
                                                i32.eqz
                                                br_if 1 (;@21;)
                                              end
                                              local.get 0
                                              local.get 7
                                              call $fn_1101
                                              i32.const 255
                                              i32.and
                                              local.get 16
                                              i32.const 255
                                              i32.and
                                              i32.le_u
                                              br_if 0 (;@21;)
                                              local.get 4
                                              br_if 13 (;@8;)
                                              i32.const 0
                                              return
                                            end
                                            block  ;; label = @21
                                              loop  ;; label = @22
                                                local.get 2
                                                local.get 8
                                                local.tee 7
                                                i32.eq
                                                if  ;; label = @23
                                                  local.get 9
                                                  local.set 8
                                                  local.get 4
                                                  i32.eqz
                                                  br_if 22 (;@1;)
                                                  br 21 (;@2;)
                                                end
                                                local.get 7
                                                i32.const 2
                                                i32.add
                                                local.set 8
                                                block  ;; label = @23
                                                  local.get 7
                                                  i32.load16_u
                                                  local.tee 14
                                                  i32.const 63488
                                                  i32.and
                                                  i32.const 55296
                                                  i32.ne
                                                  if  ;; label = @24
                                                    local.get 0
                                                    i32.load offset=32
                                                    local.tee 1
                                                    i32.load
                                                    local.get 14
                                                    i32.const 5
                                                    i32.shr_u
                                                    i32.const 2046
                                                    i32.and
                                                    i32.add
                                                    i32.load16_u
                                                    local.get 14
                                                    i32.const 63
                                                    i32.and
                                                    i32.add
                                                    local.set 12
                                                    br 1 (;@23;)
                                                  end
                                                  block  ;; label = @24
                                                    local.get 14
                                                    i32.const 1024
                                                    i32.and
                                                    i32.eqz
                                                    local.get 2
                                                    local.get 8
                                                    i32.ne
                                                    i32.and
                                                    i32.eqz
                                                    if  ;; label = @25
                                                      local.get 0
                                                      i32.load offset=32
                                                      local.set 1
                                                      br 1 (;@24;)
                                                    end
                                                    local.get 0
                                                    i32.load offset=32
                                                    local.set 1
                                                    local.get 8
                                                    i32.load16_u
                                                    local.tee 10
                                                    i32.const 64512
                                                    i32.and
                                                    i32.const 56320
                                                    i32.ne
                                                    br_if 0 (;@24;)
                                                    local.get 7
                                                    i32.const 4
                                                    i32.add
                                                    local.set 8
                                                    local.get 14
                                                    i32.const 10
                                                    i32.shl
                                                    local.get 10
                                                    i32.add
                                                    i32.const 56613888
                                                    i32.sub
                                                    local.tee 10
                                                    local.get 1
                                                    i32.load offset=16
                                                    i32.ge_s
                                                    if  ;; label = @25
                                                      local.get 1
                                                      i32.load offset=12
                                                      i32.const 2
                                                      i32.sub
                                                      local.set 12
                                                      br 2 (;@23;)
                                                    end
                                                    local.get 1
                                                    local.get 10
                                                    call $fn_359
                                                    local.set 12
                                                    local.get 0
                                                    i32.load offset=32
                                                    local.set 1
                                                    br 1 (;@23;)
                                                  end
                                                  local.get 1
                                                  i32.load offset=12
                                                  i32.const 1
                                                  i32.sub
                                                  local.set 12
                                                end
                                                local.get 1
                                                i32.load offset=4
                                                local.get 12
                                                i32.const 1
                                                i32.shl
                                                i32.add
                                                i32.load16_u
                                                local.tee 1
                                                i32.const 65026
                                                i32.lt_u
                                                br_if 1 (;@21;)
                                                local.get 16
                                                i32.const 255
                                                i32.and
                                                local.get 1
                                                i32.const 1
                                                i32.shr_u
                                                local.tee 16
                                                i32.const 255
                                                i32.and
                                                i32.le_u
                                                br_if 0 (;@22;)
                                              end
                                              local.get 4
                                              br_if 0 (;@21;)
                                              i32.const 0
                                              return
                                            end
                                            block  ;; label = @21
                                              local.get 1
                                              local.get 0
                                              i32.load16_u offset=18
                                              i32.lt_u
                                              br_if 0 (;@21;)
                                              local.get 1
                                              local.get 0
                                              i32.load16_u offset=22
                                              i32.ge_u
                                              if  ;; label = @22
                                                local.get 1
                                                local.get 0
                                                i32.load16_u offset=26
                                                i32.lt_u
                                                br_if 1 (;@21;)
                                              end
                                              local.get 7
                                              local.set 8
                                              br 13 (;@8;)
                                            end
                                            local.get 8
                                            local.get 7
                                            local.get 1
                                            local.get 0
                                            i32.load16_u offset=14
                                            i32.lt_u
                                            select
                                            local.set 1
                                            local.get 9
                                            local.set 8
                                            br 14 (;@6;)
                                          end
                                          local.get 1
                                          i32.load offset=12
                                          i32.const 1
                                          i32.sub
                                          local.set 12
                                        end
                                        local.get 1
                                        i32.load offset=4
                                        local.get 12
                                        i32.const 1
                                        i32.shl
                                        i32.add
                                        i32.load16_u
                                        local.tee 1
                                        local.get 0
                                        i32.load16_u offset=18
                                        i32.lt_u
                                        br_if 0 (;@18;)
                                        local.get 0
                                        i32.load16_u offset=22
                                        local.get 1
                                        i32.gt_u
                                        local.get 1
                                        local.get 0
                                        i32.load16_u offset=26
                                        i32.ge_u
                                        i32.or
                                        br_if 10 (;@8;)
                                      end
                                      local.get 9
                                      local.get 15
                                      i32.ne
                                      if  ;; label = @18
                                        local.get 5
                                        local.get 9
                                        local.get 15
                                        local.get 6
                                        call $fn_682
                                        i32.eqz
                                        br_if 17 (;@1;)
                                      end
                                      local.get 8
                                      local.set 1
                                      local.get 5
                                      local.get 7
                                      local.get 14
                                      i32.const 21
                                      i32.mul
                                      i32.const 65535
                                      i32.and
                                      i32.add
                                      i32.const 28
                                      i32.mul
                                      local.get 16
                                      i32.add
                                      i32.const 1754468
                                      i32.add
                                      i32.const 65535
                                      i32.and
                                      i32.const 0
                                      local.get 6
                                      call $fn_1102
                                      i32.eqz
                                      br_if 16 (;@1;)
                                      br 11 (;@6;)
                                    end
                                    local.get 1
                                    i32.load offset=12
                                    i32.const 1
                                    i32.sub
                                    local.set 7
                                  end
                                  local.get 1
                                  i32.load offset=4
                                  local.get 7
                                  i32.const 1
                                  i32.shl
                                  i32.add
                                  i32.load16_u
                                  local.tee 1
                                  local.get 0
                                  i32.load16_u offset=18
                                  i32.lt_u
                                  br_if 0 (;@15;)
                                  local.get 1
                                  local.get 0
                                  i32.load16_u offset=22
                                  i32.ge_u
                                  if  ;; label = @16
                                    local.get 1
                                    local.get 0
                                    i32.load16_u offset=26
                                    i32.lt_u
                                    br_if 1 (;@15;)
                                  end
                                  block (result i32)  ;; label = @16
                                    i32.const 1
                                    local.get 9
                                    local.get 11
                                    i32.eq
                                    br_if 0 (;@16;)
                                    drop
                                    block  ;; label = @17
                                      local.get 11
                                      i32.const 2
                                      i32.sub
                                      local.tee 1
                                      i32.load16_u
                                      local.tee 7
                                      i32.const 63488
                                      i32.and
                                      i32.const 55296
                                      i32.ne
                                      if  ;; label = @18
                                        local.get 0
                                        i32.load offset=32
                                        local.tee 10
                                        i32.load
                                        local.get 7
                                        i32.const 5
                                        i32.shr_u
                                        i32.const 2046
                                        i32.and
                                        i32.add
                                        i32.load16_u
                                        local.get 7
                                        i32.const 63
                                        i32.and
                                        i32.add
                                        local.set 1
                                        br 1 (;@17;)
                                      end
                                      block  ;; label = @18
                                        local.get 1
                                        local.get 9
                                        i32.eq
                                        br_if 0 (;@18;)
                                        local.get 7
                                        i32.const 1024
                                        i32.and
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        local.get 11
                                        i32.const 4
                                        i32.sub
                                        i32.load16_u
                                        local.tee 1
                                        i32.const 64512
                                        i32.and
                                        i32.const 55296
                                        i32.ne
                                        br_if 0 (;@18;)
                                        local.get 7
                                        local.get 1
                                        i32.const 10
                                        i32.shl
                                        i32.add
                                        i32.const 56613888
                                        i32.sub
                                        local.tee 1
                                        local.get 0
                                        i32.load offset=32
                                        local.tee 10
                                        i32.load offset=16
                                        i32.ge_s
                                        if  ;; label = @19
                                          local.get 10
                                          i32.load offset=12
                                          i32.const 2
                                          i32.sub
                                          local.set 1
                                          br 2 (;@17;)
                                        end
                                        local.get 10
                                        local.get 1
                                        call $fn_359
                                        local.set 1
                                        local.get 0
                                        i32.load offset=32
                                        local.set 10
                                        br 1 (;@17;)
                                      end
                                      local.get 0
                                      i32.load offset=32
                                      local.tee 10
                                      i32.load offset=12
                                      i32.const 1
                                      i32.sub
                                      local.set 1
                                    end
                                    block (result i32)  ;; label = @17
                                      i32.const 0
                                      local.get 10
                                      i32.load offset=4
                                      local.get 1
                                      i32.const 1
                                      i32.shl
                                      i32.add
                                      i32.load16_u
                                      local.tee 1
                                      i32.const 1
                                      i32.and
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      drop
                                      i32.const 1
                                      local.get 3
                                      i32.eqz
                                      br_if 1 (;@16;)
                                      drop
                                      i32.const 1
                                      local.get 1
                                      i32.const 1
                                      i32.eq
                                      br_if 0 (;@17;)
                                      drop
                                      block  ;; label = @18
                                        local.get 0
                                        i32.load16_u offset=22
                                        local.get 1
                                        i32.gt_u
                                        br_if 0 (;@18;)
                                        local.get 1
                                        local.get 0
                                        i32.load16_u offset=26
                                        i32.ge_u
                                        br_if 0 (;@18;)
                                        local.get 1
                                        i32.const 6
                                        i32.and
                                        i32.const 3
                                        i32.lt_u
                                        br 2 (;@16;)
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
                                    end
                                  end
                                  i32.eqz
                                  br_if 7 (;@8;)
                                end
                                local.get 9
                                local.get 11
                                i32.eq
                                br_if 7 (;@7;)
                                local.get 8
                                local.set 1
                                local.get 5
                                local.get 9
                                local.get 11
                                local.get 6
                                call $fn_682
                                i32.eqz
                                br_if 13 (;@1;)
                                br 8 (;@6;)
                              end
                              local.get 1
                              i32.load offset=12
                              i32.const 1
                              i32.sub
                              local.set 7
                            end
                            local.get 1
                            i32.load offset=4
                            local.get 7
                            i32.const 1
                            i32.shl
                            i32.add
                            i32.load16_u
                            local.tee 1
                            local.get 0
                            i32.load16_u offset=18
                            i32.lt_u
                            br_if 0 (;@12;)
                            local.get 0
                            i32.load16_u offset=22
                            local.get 1
                            i32.gt_u
                            br_if 4 (;@8;)
                            local.get 1
                            local.get 0
                            i32.load16_u offset=26
                            i32.ge_u
                            br_if 4 (;@8;)
                          end
                          local.get 9
                          local.get 11
                          i32.ne
                          if  ;; label = @12
                            local.get 5
                            local.get 9
                            local.get 11
                            local.get 6
                            call $fn_682
                            i32.eqz
                            br_if 11 (;@1;)
                          end
                          i32.const 1
                          local.set 7
                          local.get 8
                          local.set 1
                          local.get 5
                          local.get 0
                          i32.load offset=36
                          local.get 13
                          i32.const 65534
                          i32.and
                          i32.add
                          local.tee 11
                          i32.const 2
                          i32.add
                          local.tee 9
                          local.get 9
                          local.get 11
                          i32.load16_u
                          i32.const 31
                          i32.and
                          i32.const 1
                          i32.shl
                          i32.add
                          local.get 6
                          call $fn_682
                          br_if 5 (;@6;)
                          br 8 (;@3;)
                        end
                        local.get 12
                        i32.load offset=12
                        i32.const 1
                        i32.sub
                        local.set 1
                      end
                      local.get 12
                      i32.load offset=4
                      local.get 1
                      i32.const 1
                      i32.shl
                      i32.add
                      i32.load16_u
                      local.tee 1
                      local.get 0
                      i32.load16_u offset=18
                      i32.lt_u
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load16_u offset=22
                      local.get 1
                      i32.gt_u
                      br_if 1 (;@8;)
                      local.get 1
                      local.get 0
                      i32.load16_u offset=26
                      i32.ge_u
                      br_if 1 (;@8;)
                    end
                    local.get 9
                    local.get 11
                    i32.ne
                    if  ;; label = @9
                      local.get 5
                      local.get 9
                      local.get 11
                      local.get 6
                      call $fn_682
                      i32.eqz
                      br_if 8 (;@1;)
                    end
                    local.get 8
                    local.set 1
                    block (result i32)  ;; label = @9
                      local.get 7
                      local.get 13
                      i32.const 3
                      i32.shr_u
                      i32.add
                      local.get 0
                      i32.load16_u offset=24
                      i32.sub
                      local.tee 9
                      i32.const 65535
                      i32.le_s
                      if  ;; label = @10
                        local.get 5
                        local.get 9
                        i32.const 65535
                        i32.and
                        i32.const 0
                        local.get 6
                        call $fn_1102
                        br 1 (;@9;)
                      end
                      local.get 5
                      local.get 9
                      i32.const 0
                      local.get 6
                      call $fn_1704
                    end
                    i32.eqz
                    br_if 7 (;@1;)
                    br 2 (;@6;)
                  end
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 9
                      local.get 11
                      i32.eq
                      br_if 0 (;@9;)
                      local.get 13
                      local.get 0
                      i32.load16_u offset=18
                      i32.lt_u
                      br_if 0 (;@9;)
                      local.get 13
                      local.get 0
                      i32.load16_u offset=22
                      i32.ge_u
                      if  ;; label = @10
                        local.get 13
                        local.get 0
                        i32.load16_u offset=26
                        i32.lt_u
                        br_if 1 (;@9;)
                      end
                      block  ;; label = @10
                        local.get 11
                        i32.const 2
                        i32.sub
                        local.tee 1
                        i32.load16_u
                        local.tee 15
                        i32.const 63488
                        i32.and
                        i32.const 55296
                        i32.ne
                        if  ;; label = @11
                          local.get 0
                          i32.load offset=32
                          local.tee 7
                          i32.load
                          local.get 15
                          i32.const 5
                          i32.shr_u
                          i32.const 2046
                          i32.and
                          i32.add
                          i32.load16_u
                          local.get 15
                          i32.const 63
                          i32.and
                          i32.add
                          local.set 13
                          br 1 (;@10;)
                        end
                        block  ;; label = @11
                          local.get 1
                          local.get 9
                          i32.ne
                          i32.const 0
                          local.get 15
                          i32.const 1024
                          i32.and
                          select
                          i32.eqz
                          if  ;; label = @12
                            local.get 0
                            i32.load offset=32
                            local.set 7
                            br 1 (;@11;)
                          end
                          local.get 0
                          i32.load offset=32
                          local.set 7
                          local.get 11
                          i32.const 4
                          i32.sub
                          local.tee 10
                          i32.load16_u
                          local.tee 14
                          i32.const 64512
                          i32.and
                          i32.const 55296
                          i32.ne
                          br_if 0 (;@11;)
                          block  ;; label = @12
                            local.get 15
                            local.get 14
                            i32.const 10
                            i32.shl
                            i32.add
                            i32.const 56613888
                            i32.sub
                            local.tee 1
                            local.get 7
                            i32.load offset=16
                            i32.ge_s
                            if  ;; label = @13
                              local.get 7
                              i32.load offset=12
                              i32.const 2
                              i32.sub
                              local.set 13
                              br 1 (;@12;)
                            end
                            local.get 7
                            local.get 1
                            call $fn_359
                            local.set 13
                            local.get 0
                            i32.load offset=32
                            local.set 7
                          end
                          local.get 10
                          local.set 1
                          br 1 (;@10;)
                        end
                        local.get 7
                        i32.load offset=12
                        i32.const 1
                        i32.sub
                        local.set 13
                      end
                      local.get 7
                      i32.load offset=4
                      local.get 13
                      i32.const 1
                      i32.shl
                      i32.add
                      i32.load16_u
                      local.tee 7
                      i32.const 1
                      i32.and
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 3
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 7
                      i32.const 1
                      i32.eq
                      br_if 0 (;@9;)
                      block  ;; label = @10
                        local.get 0
                        i32.load16_u offset=22
                        local.get 7
                        i32.gt_u
                        br_if 0 (;@10;)
                        local.get 7
                        local.get 0
                        i32.load16_u offset=26
                        i32.ge_u
                        br_if 0 (;@10;)
                        local.get 7
                        i32.const 6
                        i32.and
                        i32.const 3
                        i32.lt_u
                        br_if 1 (;@9;)
                        br 2 (;@8;)
                      end
                      local.get 0
                      i32.load offset=36
                      local.get 7
                      i32.const 65534
                      i32.and
                      i32.add
                      i32.load16_u
                      i32.const 511
                      i32.gt_u
                      br_if 1 (;@8;)
                    end
                    local.get 11
                    local.set 1
                  end
                  block  ;; label = @8
                    local.get 4
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 1
                    local.get 9
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 5
                    local.get 9
                    local.get 1
                    local.get 6
                    call $fn_682
                    i32.eqz
                    br_if 7 (;@1;)
                  end
                  local.get 5
                  i32.load offset=8
                  local.set 11
                  local.get 5
                  i32.load offset=16
                  local.set 9
                  local.get 0
                  local.get 1
                  local.get 8
                  i32.const 0
                  local.get 3
                  local.get 5
                  local.get 6
                  call $fn_3196
                  drop
                  i32.const 1
                  local.set 7
                  local.get 0
                  local.get 8
                  local.get 2
                  i32.const 1
                  local.get 3
                  local.get 5
                  local.get 6
                  call $fn_3196
                  local.set 8
                  local.get 6
                  i32.load
                  i32.const 0
                  i32.gt_s
                  br_if 4 (;@3;)
                  local.get 0
                  local.get 5
                  local.get 9
                  local.get 11
                  i32.sub
                  i32.const 1
                  i32.shr_s
                  local.get 3
                  call $fn_4947
                  local.get 4
                  br_if 0 (;@7;)
                  i32.const 0
                  local.set 7
                  local.get 5
                  i32.load offset=16
                  local.get 5
                  i32.load offset=8
                  local.tee 11
                  i32.sub
                  local.tee 9
                  local.get 8
                  local.get 1
                  i32.sub
                  i32.ne
                  br_if 4 (;@3;)
                  local.get 11
                  local.get 1
                  local.get 9
                  i32.const 1
                  i32.shr_s
                  call $fn_5065
                  br_if 4 (;@3;)
                  local.get 5
                  local.get 5
                  i32.load offset=8
                  local.tee 1
                  i32.store offset=16
                  local.get 5
                  local.get 1
                  i32.store offset=12
                  local.get 5
                  i32.load offset=4
                  local.tee 1
                  i32.load offset=12
                  local.set 9
                  local.get 1
                  i32.load16_u offset=4
                  local.set 1
                  local.get 5
                  i32.const 0
                  i32.store8 offset=24
                  local.get 5
                  i32.const 29
                  local.get 9
                  local.get 1
                  i32.const 2
                  i32.and
                  select
                  i32.store offset=20
                end
                local.get 8
                local.set 1
              end
              local.get 1
              local.get 2
              i32.ne
              br_if 0 (;@5;)
            end
          end
          i32.const 1
          local.set 7
          local.get 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 8
          i32.ne
          br_if 1 (;@2;)
        end
        local.get 7
        return
      end
      local.get 5
      local.get 8
      local.get 2
      local.get 6
      call $fn_682
      drop
    end
    i32.const 1)
  ;; Function 1984
  ;; Public source: icu::ReorderingBuffer::previousCC() | third_party/externals/icu/source/common/normalizer2impl.cpp | match: likely
  (func $fn_1984 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    local.get 0
    i32.load offset=28
    local.tee 2
    i32.store offset=32
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      local.get 2
      i32.ge_u
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      i32.const 2
      i32.sub
      local.tee 3
      i32.store offset=28
      block  ;; label = @2
        local.get 3
        i32.load16_u
        local.tee 1
        i32.const 64512
        i32.and
        i32.const 56320
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=8
        local.get 3
        i32.ge_u
        br_if 0 (;@2;)
        local.get 2
        i32.const 4
        i32.sub
        local.tee 2
        i32.load16_u
        local.tee 3
        i32.const 64512
        i32.and
        i32.const 55296
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        i32.store offset=28
        local.get 1
        local.get 3
        i32.const 10
        i32.shl
        i32.add
        i32.const 56613888
        i32.sub
        local.set 1
      end
      local.get 1
      i32.const -1024
      i32.and
      i32.const 55296
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load
      local.tee 0
      i32.load16_u offset=6
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=32
      local.tee 0
      i32.load offset=4
      block (result i32)  ;; label = @2
        local.get 1
        i32.const 65535
        i32.le_u
        if  ;; label = @3
          local.get 0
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
          br 1 (;@2;)
        end
        local.get 1
        i32.const 1114111
        i32.le_u
        if  ;; label = @3
          local.get 0
          i32.load offset=16
          local.get 1
          i32.le_s
          if  ;; label = @4
            local.get 0
            i32.load offset=12
            i32.const 2
            i32.sub
            br 2 (;@2;)
          end
          local.get 0
          local.get 1
          call $fn_359
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=12
        i32.const 1
        i32.sub
      end
      i32.const 1
      i32.shl
      i32.add
      i32.load16_u
      local.tee 0
      i32.const 1
      i32.shr_u
      i32.const 0
      local.get 0
      i32.const 64511
      i32.gt_u
      select
      local.set 4
    end
    local.get 4
    i32.const 255
    i32.and)
  ;; Function 1985
  (func $fn_1985 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 336
    i32.sub
    local.tee 10
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 0
          i32.load offset=24
          local.tee 5
          i32.eqz
          br_if 1 (;@2;)
          local.get 1
          local.set 7
          local.get 2
          local.set 4
          global.get 0
          i32.const 16
          i32.sub
          local.tee 8
          global.set 0
          local.get 5
          i32.const 264
          i32.add
          local.set 14
          local.get 5
          i32.const 776
          i32.add
          local.set 15
          local.get 5
          i32.const 520
          i32.add
          local.set 16
          local.get 5
          i32.const 4
          i32.add
          local.set 13
          local.get 3
          i32.const 0
          i32.ne
          local.set 9
          loop  ;; label = @4
            block  ;; label = @5
              local.get 8
              local.get 4
              i32.const 1
              i32.sub
              local.tee 0
              i32.store offset=12
              block  ;; label = @6
                local.get 0
                local.get 7
                i32.add
                i32.load8_s
                local.tee 2
                i32.const 0
                i32.lt_s
                if  ;; label = @7
                  local.get 4
                  local.set 1
                  br 1 (;@6;)
                end
                local.get 3
                if  ;; label = @7
                  loop  ;; label = @8
                    local.get 0
                    local.set 1
                    local.get 13
                    local.get 2
                    i32.const 255
                    i32.and
                    i32.add
                    i32.load8_u
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.const 1
                      i32.add
                      local.set 1
                      br 4 (;@5;)
                    end
                    local.get 1
                    i32.eqz
                    if  ;; label = @9
                      i32.const 0
                      local.set 1
                      br 4 (;@5;)
                    end
                    local.get 8
                    local.get 1
                    i32.const 1
                    i32.sub
                    local.tee 0
                    i32.store offset=12
                    local.get 0
                    local.get 7
                    i32.add
                    i32.load8_s
                    local.tee 2
                    i32.const 0
                    i32.ge_s
                    br_if 0 (;@8;)
                    br 2 (;@6;)
                  end
                  unreachable
                end
                loop  ;; label = @7
                  local.get 0
                  local.set 1
                  local.get 13
                  local.get 2
                  i32.const 255
                  i32.and
                  i32.add
                  i32.load8_u
                  if  ;; label = @8
                    local.get 0
                    i32.const 1
                    i32.add
                    local.set 1
                    br 3 (;@5;)
                  end
                  local.get 1
                  i32.eqz
                  if  ;; label = @8
                    i32.const 0
                    local.set 1
                    br 3 (;@5;)
                  end
                  local.get 8
                  local.get 1
                  i32.const 1
                  i32.sub
                  local.tee 0
                  i32.store offset=12
                  local.get 0
                  local.get 7
                  i32.add
                  i32.load8_s
                  local.tee 2
                  i32.const 0
                  i32.ge_s
                  br_if 0 (;@7;)
                end
              end
              block  ;; label = @6
                local.get 7
                local.get 8
                i32.const 12
                i32.add
                local.get 2
                i32.const 255
                i32.and
                i32.const -3
                call $fn_1338
                local.tee 6
                i32.const 2047
                i32.le_s
                if  ;; label = @7
                  local.get 9
                  local.get 14
                  local.get 6
                  i32.const 63
                  i32.and
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.get 6
                  i32.const 6
                  i32.shr_s
                  i32.shr_u
                  i32.xor
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 1 (;@6;)
                  br 2 (;@5;)
                end
                local.get 6
                i32.const 65535
                i32.le_u
                if  ;; label = @7
                  local.get 16
                  local.get 6
                  i32.const 4
                  i32.shr_u
                  i32.const 252
                  i32.and
                  i32.add
                  i32.load
                  local.get 6
                  i32.const 12
                  i32.shr_u
                  local.tee 0
                  i32.shr_u
                  i32.const 65537
                  i32.and
                  local.tee 2
                  i32.const 1
                  i32.le_u
                  if  ;; label = @8
                    local.get 2
                    local.get 9
                    i32.eq
                    br_if 2 (;@6;)
                    br 3 (;@5;)
                  end
                  block  ;; label = @8
                    local.get 5
                    i32.load offset=848
                    local.tee 11
                    local.get 15
                    local.get 0
                    i32.const 2
                    i32.shl
                    i32.add
                    local.tee 0
                    i32.load
                    local.tee 2
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    local.get 6
                    i32.gt_s
                    if  ;; label = @9
                      local.get 2
                      local.set 0
                      br 1 (;@8;)
                    end
                    local.get 2
                    local.get 0
                    i32.load offset=4
                    local.tee 0
                    i32.ge_s
                    br_if 0 (;@8;)
                    local.get 6
                    local.get 11
                    local.get 0
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.const 4
                    i32.sub
                    i32.load
                    i32.ge_s
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 2
                    i32.add
                    i32.const 1
                    i32.shr_s
                    local.tee 4
                    local.get 2
                    i32.eq
                    br_if 0 (;@8;)
                    loop  ;; label = @9
                      local.get 2
                      local.get 4
                      local.get 6
                      local.get 11
                      local.get 4
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      i32.lt_s
                      local.tee 12
                      select
                      local.tee 2
                      local.get 2
                      local.get 4
                      local.get 0
                      local.get 12
                      select
                      local.tee 0
                      i32.add
                      i32.const 1
                      i32.shr_s
                      local.tee 4
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 0
                  local.get 9
                  i32.xor
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 1 (;@6;)
                  br 2 (;@5;)
                end
                block  ;; label = @7
                  local.get 5
                  i32.load offset=848
                  local.tee 11
                  local.get 5
                  i32.load offset=840
                  local.tee 2
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.get 6
                  i32.gt_s
                  if  ;; label = @8
                    local.get 2
                    local.set 0
                    br 1 (;@7;)
                  end
                  local.get 2
                  local.get 5
                  i32.load offset=844
                  local.tee 0
                  i32.ge_s
                  br_if 0 (;@7;)
                  local.get 6
                  local.get 11
                  local.get 0
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.const 4
                  i32.sub
                  i32.load
                  i32.ge_s
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 2
                  i32.add
                  i32.const 1
                  i32.shr_s
                  local.tee 4
                  local.get 2
                  i32.eq
                  br_if 0 (;@7;)
                  loop  ;; label = @8
                    local.get 2
                    local.get 4
                    local.get 6
                    local.get 11
                    local.get 4
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    i32.lt_s
                    local.tee 12
                    select
                    local.tee 2
                    local.get 2
                    local.get 4
                    local.get 0
                    local.get 12
                    select
                    local.tee 0
                    i32.add
                    i32.const 1
                    i32.shr_s
                    local.tee 4
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 0
                local.get 9
                i32.xor
                i32.const 1
                i32.and
                br_if 1 (;@5;)
              end
              i32.const 0
              local.set 1
              local.get 8
              i32.load offset=12
              local.tee 4
              i32.const 0
              i32.gt_s
              br_if 1 (;@4;)
            end
          end
          local.get 8
          i32.const 16
          i32.add
          global.set 0
          local.get 1
          local.set 4
          br 2 (;@1;)
        end
        local.get 2
        i32.const 0
        i32.ge_s
        br_if 1 (;@1;)
        local.get 1
        call $fn_218
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=48
      local.tee 4
      if  ;; label = @2
        local.get 4
        local.get 1
        local.get 2
        local.get 3
        call $fn_4973
        local.set 4
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=44
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.load offset=4
          i32.eqz
          br_if 0 (;@3;)
          local.get 10
          i32.const 12
          i32.add
          local.get 0
          local.get 4
          i32.const 22
          i32.const 21
          local.get 3
          select
          call $fn_1989
          local.tee 5
          i32.load offset=184
          br_if 1 (;@2;)
          local.get 5
          call $fn_1103
          drop
        end
        local.get 3
        i32.const 0
        i32.ne
        local.set 8
        local.get 2
        local.set 4
        loop  ;; label = @3
          local.get 10
          local.get 4
          i32.const 1
          i32.sub
          local.tee 2
          i32.store offset=332
          local.get 1
          local.get 2
          i32.add
          i32.load8_s
          local.tee 2
          i32.const 255
          i32.and
          local.set 5
          local.get 2
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 1
            local.get 10
            i32.const 332
            i32.add
            local.get 5
            i32.const -3
            call $fn_1338
            local.set 5
          end
          block (result i32)  ;; label = @4
            block  ;; label = @5
              local.get 0
              local.tee 3
              i32.load offset=24
              local.tee 2
              i32.eqz
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 3
                  i32.load offset=48
                  local.tee 2
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 2
                  i32.const 4
                  i32.add
                  local.set 3
                  local.get 2
                  i32.load offset=28
                  local.tee 2
                  i32.eqz
                  br_if 0 (;@7;)
                end
              end
              local.get 2
              local.get 5
              local.get 2
              i32.load
              i32.load offset=8
              call_indirect (type 3)
              br 1 (;@4;)
            end
            i32.const 0
            local.get 5
            i32.const 1114111
            i32.gt_s
            br_if 0 (;@4;)
            drop
            i32.const 0
            local.set 7
            block  ;; label = @5
              local.get 5
              local.get 3
              i32.load offset=8
              local.tee 6
              i32.load
              i32.lt_s
              br_if 0 (;@5;)
              local.get 3
              i32.load offset=16
              local.tee 2
              i32.const 1
              i32.sub
              local.set 7
              local.get 2
              i32.const 2
              i32.lt_s
              br_if 0 (;@5;)
              local.get 2
              i32.const 2
              i32.eq
              br_if 0 (;@5;)
              local.get 5
              local.get 6
              local.get 2
              i32.const 2
              i32.shl
              i32.add
              i32.const 8
              i32.sub
              i32.load
              i32.ge_s
              br_if 0 (;@5;)
              local.get 7
              i32.const 1
              i32.shr_u
              local.set 2
              i32.const 0
              local.set 3
              loop  ;; label = @6
                local.get 3
                local.get 2
                local.get 5
                local.get 6
                local.get 2
                i32.const 2
                i32.shl
                i32.add
                i32.load
                i32.lt_s
                local.tee 9
                select
                local.tee 3
                local.get 3
                local.get 2
                local.get 7
                local.get 9
                select
                local.tee 7
                i32.add
                i32.const 1
                i32.shr_u
                local.tee 2
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 7
            i32.const 1
            i32.and
          end
          local.get 8
          i32.ne
          br_if 2 (;@1;)
          local.get 10
          i32.load offset=332
          local.tee 4
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 5
      local.get 1
      local.get 2
      local.get 3
      call $fn_4973
      local.set 4
      local.get 5
      call $fn_1103
      drop
    end
    local.get 10
    i32.const 336
    i32.add
    global.set 0
    local.get 4)
  ;; Function 1986
  (func $fn_1986 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 320
    i32.sub
    local.tee 14
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 0
          i32.load offset=24
          local.tee 4
          i32.eqz
          br_if 1 (;@2;)
          block (result i32)  ;; label = @4
            local.get 4
            local.set 7
            local.get 3
            local.set 9
            local.get 1
            local.tee 0
            local.get 2
            local.tee 4
            i32.add
            local.set 2
            local.get 0
            i32.load8_s
            local.tee 5
            i32.const 0
            i32.ge_s
            if  ;; label = @5
              local.get 7
              i32.const 4
              i32.add
              local.set 3
              block  ;; label = @6
                local.get 9
                i32.eqz
                if  ;; label = @7
                  loop  ;; label = @8
                    local.get 0
                    local.get 3
                    local.get 5
                    i32.const 255
                    i32.and
                    i32.add
                    i32.load8_u
                    br_if 4 (;@4;)
                    drop
                    local.get 2
                    local.get 2
                    local.get 0
                    i32.const 1
                    i32.add
                    local.tee 0
                    i32.eq
                    br_if 4 (;@4;)
                    drop
                    local.get 0
                    i32.load8_s
                    local.tee 5
                    i32.const 0
                    i32.ge_s
                    br_if 0 (;@8;)
                    br 2 (;@6;)
                  end
                  unreachable
                end
                loop  ;; label = @7
                  local.get 0
                  local.get 3
                  local.get 5
                  i32.const 255
                  i32.and
                  i32.add
                  i32.load8_u
                  i32.eqz
                  br_if 3 (;@4;)
                  drop
                  local.get 2
                  local.get 2
                  local.get 0
                  i32.const 1
                  i32.add
                  local.tee 0
                  i32.eq
                  br_if 3 (;@4;)
                  drop
                  local.get 0
                  i32.load8_s
                  local.tee 5
                  i32.const 0
                  i32.ge_s
                  br_if 0 (;@7;)
                end
              end
              local.get 2
              local.get 0
              i32.sub
              local.set 4
            end
            local.get 9
            i32.const 0
            i32.ne
            local.set 10
            block  ;; label = @5
              local.get 2
              i32.const 1
              i32.sub
              local.tee 3
              i32.load8_s
              local.tee 5
              i32.const 0
              i32.ge_s
              if  ;; label = @6
                local.get 2
                local.set 3
                br 1 (;@5;)
              end
              local.get 5
              i32.const -65
              i32.le_u
              if  ;; label = @6
                local.get 4
                i32.const 2
                i32.lt_s
                if  ;; label = @7
                  local.get 2
                  local.set 3
                  br 2 (;@5;)
                end
                local.get 2
                i32.const 2
                i32.sub
                local.tee 3
                i32.load8_u
                local.tee 5
                i32.const 224
                i32.ge_u
                if  ;; label = @7
                  local.get 2
                  local.get 3
                  local.get 7
                  i32.load8_s offset=260
                  local.get 10
                  i32.eq
                  select
                  local.set 2
                  br 2 (;@5;)
                end
                local.get 5
                i32.extend8_s
                i32.const -65
                i32.gt_s
                if  ;; label = @7
                  local.get 2
                  local.set 3
                  br 2 (;@5;)
                end
                local.get 4
                i32.const 2
                i32.eq
                if  ;; label = @7
                  local.get 2
                  local.set 3
                  br 2 (;@5;)
                end
                local.get 2
                i32.const 3
                i32.sub
                local.tee 3
                i32.load8_u
                i32.const 240
                i32.lt_u
                if  ;; label = @7
                  local.get 2
                  local.set 3
                  br 2 (;@5;)
                end
                local.get 2
                local.get 3
                local.get 7
                i32.load8_s offset=260
                local.get 10
                i32.eq
                select
                local.set 2
                br 1 (;@5;)
              end
              local.get 2
              local.get 3
              local.get 7
              i32.load8_s offset=260
              local.get 10
              i32.eq
              select
              local.set 2
            end
            local.get 2
            local.get 0
            local.get 3
            i32.ge_u
            br_if 0 (;@4;)
            drop
            local.get 7
            i32.const 776
            i32.add
            local.set 15
            local.get 7
            i32.const 520
            i32.add
            local.set 16
            local.get 7
            i32.const 264
            i32.add
            local.set 17
            local.get 7
            i32.const 4
            i32.add
            local.set 13
            loop  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    i32.load8_s
                    local.tee 4
                    i32.const 0
                    i32.lt_s
                    if  ;; label = @9
                      local.get 0
                      local.set 5
                      br 1 (;@8;)
                    end
                    local.get 0
                    local.set 5
                    local.get 9
                    if  ;; label = @9
                      loop  ;; label = @10
                        local.get 13
                        local.get 4
                        i32.const 255
                        i32.and
                        i32.add
                        i32.load8_u
                        i32.eqz
                        br_if 3 (;@7;)
                        local.get 2
                        local.get 3
                        local.get 5
                        i32.const 1
                        i32.add
                        local.tee 5
                        i32.eq
                        br_if 6 (;@4;)
                        drop
                        local.get 5
                        i32.load8_s
                        local.tee 4
                        i32.const 0
                        i32.ge_s
                        br_if 0 (;@10;)
                        br 2 (;@8;)
                      end
                      unreachable
                    end
                    loop  ;; label = @9
                      local.get 13
                      local.get 4
                      i32.const 255
                      i32.and
                      i32.add
                      i32.load8_u
                      br_if 2 (;@7;)
                      local.get 2
                      local.get 3
                      local.get 5
                      i32.const 1
                      i32.add
                      local.tee 5
                      i32.eq
                      br_if 5 (;@4;)
                      drop
                      local.get 5
                      i32.load8_s
                      local.tee 4
                      i32.const 0
                      i32.ge_s
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 4
                  i32.const 255
                  i32.and
                  local.set 8
                  local.get 5
                  i32.const 1
                  i32.add
                  local.set 0
                  block  ;; label = @8
                    local.get 4
                    i32.const -32
                    i32.ge_u
                    if  ;; label = @9
                      local.get 0
                      i32.load8_u
                      i32.const 128
                      i32.xor
                      local.set 6
                      local.get 4
                      i32.const -17
                      i32.le_u
                      if  ;; label = @10
                        local.get 6
                        i32.const 63
                        i32.gt_u
                        br_if 2 (;@8;)
                        local.get 5
                        i32.load8_u offset=2
                        i32.const 128
                        i32.xor
                        local.tee 8
                        i32.const 63
                        i32.gt_u
                        br_if 2 (;@8;)
                        block  ;; label = @11
                          local.get 16
                          local.get 6
                          i32.const 2
                          i32.shl
                          i32.add
                          i32.load
                          local.get 4
                          i32.const 15
                          i32.and
                          local.tee 0
                          i32.shr_u
                          i32.const 65537
                          i32.and
                          local.tee 4
                          i32.const 1
                          i32.le_u
                          if  ;; label = @12
                            local.get 4
                            local.get 10
                            i32.eq
                            br_if 1 (;@11;)
                            br 5 (;@7;)
                          end
                          block  ;; label = @12
                            local.get 6
                            i32.const 6
                            i32.shl
                            local.get 0
                            i32.const 12
                            i32.shl
                            i32.or
                            local.get 8
                            i32.or
                            local.tee 8
                            local.get 7
                            i32.load offset=848
                            local.tee 11
                            local.get 15
                            local.get 0
                            i32.const 2
                            i32.shl
                            i32.add
                            local.tee 4
                            i32.load
                            local.tee 0
                            i32.const 2
                            i32.shl
                            i32.add
                            i32.load
                            i32.lt_s
                            if  ;; label = @13
                              local.get 0
                              local.set 6
                              br 1 (;@12;)
                            end
                            local.get 0
                            local.get 4
                            i32.load offset=4
                            local.tee 6
                            i32.ge_s
                            br_if 0 (;@12;)
                            local.get 8
                            local.get 11
                            local.get 6
                            i32.const 2
                            i32.shl
                            i32.add
                            i32.const 4
                            i32.sub
                            i32.load
                            i32.ge_s
                            br_if 0 (;@12;)
                            local.get 0
                            local.get 6
                            i32.add
                            i32.const 1
                            i32.shr_s
                            local.tee 4
                            local.get 0
                            i32.eq
                            br_if 0 (;@12;)
                            loop  ;; label = @13
                              local.get 0
                              local.get 4
                              local.get 8
                              local.get 11
                              local.get 4
                              i32.const 2
                              i32.shl
                              i32.add
                              i32.load
                              i32.lt_s
                              local.tee 12
                              select
                              local.tee 0
                              local.get 0
                              local.get 4
                              local.get 6
                              local.get 12
                              select
                              local.tee 6
                              i32.add
                              i32.const 1
                              i32.shr_s
                              local.tee 4
                              i32.ne
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 9
                          i32.const 0
                          i32.ne
                          local.get 6
                          i32.xor
                          i32.const 1
                          i32.and
                          br_if 4 (;@7;)
                        end
                        local.get 5
                        i32.const 3
                        i32.add
                        local.set 0
                        br 4 (;@6;)
                      end
                      local.get 6
                      i32.const 63
                      i32.gt_u
                      br_if 1 (;@8;)
                      local.get 5
                      i32.load8_u offset=2
                      i32.const 128
                      i32.xor
                      local.tee 11
                      i32.const 63
                      i32.gt_u
                      br_if 1 (;@8;)
                      local.get 5
                      i32.load8_u offset=3
                      i32.const -128
                      i32.xor
                      i32.const 255
                      i32.and
                      local.tee 12
                      i32.const 63
                      i32.gt_u
                      br_if 1 (;@8;)
                      block (result i32)  ;; label = @10
                        local.get 8
                        i32.const 18
                        i32.shl
                        local.get 6
                        i32.const 12
                        i32.shl
                        i32.add
                        local.tee 0
                        i32.const 62980096
                        i32.sub
                        i32.const 1048575
                        i32.le_u
                        if  ;; label = @11
                          local.get 7
                          i32.load offset=844
                          local.set 4
                          block  ;; label = @12
                            local.get 0
                            i32.const 62914560
                            i32.sub
                            local.get 11
                            i32.const 6
                            i32.shl
                            local.get 12
                            i32.or
                            i32.or
                            local.tee 8
                            local.get 7
                            i32.load offset=848
                            local.tee 11
                            local.get 7
                            i32.load offset=840
                            local.tee 0
                            i32.const 2
                            i32.shl
                            i32.add
                            i32.load
                            i32.lt_s
                            if  ;; label = @13
                              local.get 0
                              local.set 4
                              br 1 (;@12;)
                            end
                            local.get 0
                            local.get 4
                            i32.ge_s
                            br_if 0 (;@12;)
                            local.get 8
                            local.get 11
                            local.get 4
                            i32.const 2
                            i32.shl
                            i32.add
                            i32.const 4
                            i32.sub
                            i32.load
                            i32.ge_s
                            br_if 0 (;@12;)
                            local.get 0
                            local.get 4
                            i32.add
                            i32.const 1
                            i32.shr_s
                            local.tee 6
                            local.get 0
                            i32.eq
                            br_if 0 (;@12;)
                            loop  ;; label = @13
                              local.get 0
                              local.get 6
                              local.get 8
                              local.get 11
                              local.get 6
                              i32.const 2
                              i32.shl
                              i32.add
                              i32.load
                              i32.lt_s
                              local.tee 12
                              select
                              local.tee 0
                              local.get 0
                              local.get 6
                              local.get 4
                              local.get 12
                              select
                              local.tee 4
                              i32.add
                              i32.const 1
                              i32.shr_s
                              local.tee 6
                              i32.ne
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 4
                          i32.const 1
                          i32.and
                          br 1 (;@10;)
                        end
                        local.get 7
                        i32.load8_u offset=260
                      end
                      i32.extend8_s
                      local.get 10
                      i32.ne
                      br_if 2 (;@7;)
                      local.get 5
                      i32.const 4
                      i32.add
                      local.set 0
                      br 3 (;@6;)
                    end
                    local.get 4
                    i32.const -64
                    i32.lt_u
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load8_u
                    i32.const -128
                    i32.xor
                    i32.const 255
                    i32.and
                    local.tee 4
                    i32.const 63
                    i32.gt_u
                    br_if 0 (;@8;)
                    local.get 17
                    local.get 4
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    local.get 8
                    i32.shr_u
                    local.get 9
                    i32.const 0
                    i32.ne
                    i32.xor
                    i32.const 1
                    i32.and
                    br_if 1 (;@7;)
                    local.get 5
                    i32.const 2
                    i32.add
                    local.set 0
                    br 2 (;@6;)
                  end
                  local.get 7
                  i32.load8_s offset=260
                  local.get 10
                  i32.eq
                  br_if 1 (;@6;)
                end
                local.get 5
                br 2 (;@4;)
              end
              local.get 0
              local.get 3
              i32.lt_u
              br_if 0 (;@5;)
            end
            local.get 2
          end
          local.get 1
          i32.sub
          local.set 7
          br 2 (;@1;)
        end
        local.get 2
        i32.const 0
        i32.ge_s
        br_if 1 (;@1;)
        local.get 1
        call $fn_218
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=48
      local.tee 4
      if  ;; label = @2
        local.get 4
        local.get 1
        local.get 2
        local.get 3
        call $fn_4974
        local.set 7
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=44
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.load offset=4
          i32.eqz
          br_if 0 (;@3;)
          local.get 14
          local.get 0
          local.get 4
          i32.const 38
          i32.const 37
          local.get 3
          select
          call $fn_1989
          local.tee 4
          i32.load offset=184
          br_if 1 (;@2;)
          local.get 4
          call $fn_1103
          drop
        end
        local.get 3
        i32.const 0
        i32.ne
        local.set 13
        loop  ;; label = @3
          local.get 7
          i32.const 1
          i32.add
          local.set 4
          local.get 1
          local.get 7
          i32.add
          i32.load8_s
          local.tee 3
          i32.const 255
          i32.and
          local.set 6
          block  ;; label = @4
            local.get 3
            i32.const 0
            i32.ge_s
            br_if 0 (;@4;)
            block  ;; label = @5
              local.get 2
              local.get 4
              i32.eq
              br_if 0 (;@5;)
              block (result i32)  ;; label = @6
                local.get 3
                i32.const -32
                i32.ge_u
                if  ;; label = @7
                  block  ;; label = @8
                    local.get 3
                    i32.const -17
                    i32.le_u
                    if  ;; label = @9
                      local.get 6
                      i32.const 15
                      i32.and
                      local.tee 5
                      i32.const 106686
                      i32.add
                      i32.load8_u
                      local.get 1
                      local.get 4
                      i32.add
                      i32.load8_u
                      local.tee 3
                      i32.const 5
                      i32.shr_u
                      i32.shr_u
                      i32.const 1
                      i32.and
                      i32.eqz
                      if  ;; label = @10
                        i32.const 65533
                        local.set 6
                        br 6 (;@4;)
                      end
                      local.get 3
                      i32.const 63
                      i32.and
                      local.set 3
                      br 1 (;@8;)
                    end
                    local.get 3
                    i32.const -12
                    i32.gt_u
                    if  ;; label = @9
                      i32.const 65533
                      local.set 6
                      br 5 (;@4;)
                    end
                    local.get 1
                    local.get 4
                    i32.add
                    i32.load8_u
                    local.tee 5
                    i32.const 4
                    i32.shr_u
                    i32.const 600499
                    i32.add
                    i32.load8_s
                    local.get 6
                    i32.const 240
                    i32.sub
                    local.tee 6
                    i32.shr_u
                    i32.const 1
                    i32.and
                    i32.eqz
                    if  ;; label = @9
                      i32.const 65533
                      local.set 6
                      br 5 (;@4;)
                    end
                    local.get 7
                    i32.const 2
                    i32.add
                    local.tee 4
                    local.get 2
                    i32.eq
                    br_if 3 (;@5;)
                    local.get 1
                    local.get 4
                    i32.add
                    i32.load8_u
                    i32.const -128
                    i32.xor
                    local.tee 3
                    i32.const 255
                    i32.and
                    i32.const 63
                    i32.gt_u
                    if  ;; label = @9
                      i32.const 65533
                      local.set 6
                      br 5 (;@4;)
                    end
                    local.get 5
                    i32.const 63
                    i32.and
                    local.get 6
                    i32.const 6
                    i32.shl
                    i32.or
                    local.set 5
                  end
                  local.get 4
                  i32.const 1
                  i32.add
                  local.tee 4
                  local.get 2
                  i32.eq
                  br_if 2 (;@5;)
                  local.get 3
                  i32.const 255
                  i32.and
                  local.get 5
                  i32.const 6
                  i32.shl
                  i32.or
                  br 1 (;@6;)
                end
                local.get 3
                i32.const -62
                i32.lt_u
                if  ;; label = @7
                  i32.const 65533
                  local.set 6
                  br 3 (;@4;)
                end
                local.get 6
                i32.const 31
                i32.and
              end
              local.get 1
              local.get 4
              i32.add
              i32.load8_u
              i32.const -128
              i32.xor
              i32.const 255
              i32.and
              local.tee 5
              i32.const 63
              i32.gt_u
              if  ;; label = @6
                i32.const 65533
                local.set 6
                br 2 (;@4;)
              end
              i32.const 6
              i32.shl
              local.get 5
              i32.or
              local.set 6
              local.get 4
              i32.const 1
              i32.add
              local.set 4
              br 1 (;@4;)
            end
            i32.const 65533
            local.set 6
            local.get 2
            local.set 4
          end
          block (result i32)  ;; label = @4
            block  ;; label = @5
              local.get 0
              local.tee 5
              i32.load offset=24
              local.tee 3
              i32.eqz
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 5
                  i32.load offset=48
                  local.tee 3
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 3
                  i32.const 4
                  i32.add
                  local.set 5
                  local.get 3
                  i32.load offset=28
                  local.tee 3
                  i32.eqz
                  br_if 0 (;@7;)
                end
              end
              local.get 3
              local.get 6
              local.get 3
              i32.load
              i32.load offset=8
              call_indirect (type 3)
              br 1 (;@4;)
            end
            i32.const 0
            local.get 6
            i32.const 1114111
            i32.gt_s
            br_if 0 (;@4;)
            drop
            i32.const 0
            local.set 9
            block  ;; label = @5
              local.get 6
              local.get 5
              i32.load offset=8
              local.tee 10
              i32.load
              i32.lt_s
              br_if 0 (;@5;)
              local.get 5
              i32.load offset=16
              local.tee 3
              i32.const 1
              i32.sub
              local.set 9
              local.get 3
              i32.const 2
              i32.lt_s
              br_if 0 (;@5;)
              local.get 3
              i32.const 2
              i32.eq
              br_if 0 (;@5;)
              local.get 6
              local.get 10
              local.get 3
              i32.const 2
              i32.shl
              i32.add
              i32.const 8
              i32.sub
              i32.load
              i32.ge_s
              br_if 0 (;@5;)
              local.get 9
              i32.const 1
              i32.shr_u
              local.set 3
              i32.const 0
              local.set 5
              loop  ;; label = @6
                local.get 5
                local.get 3
                local.get 6
                local.get 10
                local.get 3
                i32.const 2
                i32.shl
                i32.add
                i32.load
                i32.lt_s
                local.tee 8
                select
                local.tee 5
                local.get 5
                local.get 3
                local.get 9
                local.get 8
                select
                local.tee 9
                i32.add
                i32.const 1
                i32.shr_u
                local.tee 3
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 9
            i32.const 1
            i32.and
          end
          local.get 13
          i32.ne
          br_if 2 (;@1;)
          local.get 4
          local.tee 7
          local.get 2
          i32.lt_s
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 4
      local.get 1
      local.get 2
      local.get 3
      call $fn_4974
      local.set 7
      local.get 4
      call $fn_1103
      drop
    end
    local.get 14
    i32.const 320
    i32.add
    global.set 0
    local.get 7)
  ;; Function 1987
  (func $fn_1987 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 320
    i32.sub
    local.tee 16
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 0
          i32.load offset=24
          local.tee 5
          i32.eqz
          br_if 1 (;@2;)
          local.get 1
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          local.set 0
          local.get 5
          i32.load offset=848
          local.tee 9
          i32.const 4
          i32.sub
          local.tee 15
          local.get 5
          i32.load offset=832
          local.tee 7
          i32.const 2
          i32.shl
          i32.add
          local.set 17
          local.get 15
          local.get 5
          i32.load offset=844
          local.tee 10
          i32.const 2
          i32.shl
          i32.add
          local.set 18
          local.get 5
          i32.const 4
          i32.add
          local.set 19
          local.get 5
          i32.const 264
          i32.add
          local.set 20
          local.get 5
          i32.const 776
          i32.add
          local.set 21
          local.get 5
          i32.const 520
          i32.add
          local.set 22
          local.get 7
          local.get 5
          i32.load offset=828
          local.tee 11
          i32.add
          i32.const 1
          i32.shr_s
          local.set 14
          local.get 9
          local.get 11
          i32.const 2
          i32.shl
          i32.add
          local.set 23
          local.get 10
          local.get 5
          i32.load offset=840
          local.tee 12
          i32.add
          i32.const 1
          i32.shr_s
          local.set 13
          local.get 9
          local.get 12
          i32.const 2
          i32.shl
          i32.add
          local.set 24
          block  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.eqz
              if  ;; label = @6
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    local.tee 5
                    i32.const 2
                    i32.sub
                    local.tee 0
                    i32.load16_u
                    local.tee 4
                    i32.const 255
                    i32.le_u
                    if  ;; label = @9
                      local.get 4
                      local.get 19
                      i32.add
                      i32.load8_u
                      i32.eqz
                      br_if 1 (;@8;)
                      br 5 (;@4;)
                    end
                    local.get 4
                    i32.const 2047
                    i32.le_u
                    if  ;; label = @9
                      local.get 20
                      local.get 4
                      i32.const 63
                      i32.and
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      local.get 4
                      i32.const 6
                      i32.shr_u
                      i32.shr_u
                      i32.const 1
                      i32.and
                      i32.eqz
                      br_if 1 (;@8;)
                      br 5 (;@4;)
                    end
                    local.get 4
                    i32.const -8192
                    i32.sub
                    i32.const 65535
                    i32.and
                    i32.const 63487
                    i32.le_u
                    if  ;; label = @9
                      local.get 22
                      local.get 4
                      i32.const 4
                      i32.shr_u
                      i32.const 252
                      i32.and
                      i32.add
                      i32.load
                      local.get 4
                      i32.const 12
                      i32.shr_u
                      local.tee 3
                      i32.shr_u
                      i32.const 65537
                      i32.and
                      local.tee 2
                      i32.const 1
                      i32.le_u
                      if  ;; label = @10
                        local.get 2
                        i32.eqz
                        br_if 2 (;@8;)
                        br 6 (;@4;)
                      end
                      block  ;; label = @10
                        local.get 4
                        local.get 9
                        local.get 21
                        local.get 3
                        i32.const 2
                        i32.shl
                        i32.add
                        local.tee 2
                        i32.load
                        local.tee 3
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load
                        i32.lt_s
                        if  ;; label = @11
                          local.get 3
                          local.set 2
                          br 1 (;@10;)
                        end
                        local.get 3
                        local.get 2
                        i32.load offset=4
                        local.tee 2
                        i32.ge_s
                        br_if 0 (;@10;)
                        local.get 15
                        local.get 2
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load
                        local.get 4
                        i32.le_s
                        br_if 0 (;@10;)
                        local.get 2
                        local.get 3
                        i32.add
                        i32.const 1
                        i32.shr_s
                        local.tee 6
                        local.get 3
                        i32.eq
                        br_if 0 (;@10;)
                        loop  ;; label = @11
                          local.get 3
                          local.get 6
                          local.get 9
                          local.get 6
                          i32.const 2
                          i32.shl
                          i32.add
                          i32.load
                          local.get 4
                          i32.gt_s
                          local.tee 8
                          select
                          local.tee 3
                          local.get 3
                          local.get 6
                          local.get 2
                          local.get 8
                          select
                          local.tee 2
                          i32.add
                          i32.const 1
                          i32.shr_s
                          local.tee 6
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 2
                      i32.const 1
                      i32.and
                      i32.eqz
                      br_if 1 (;@8;)
                      br 5 (;@4;)
                    end
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 4
                        i32.const 56320
                        i32.lt_u
                        br_if 0 (;@10;)
                        local.get 0
                        local.get 1
                        i32.eq
                        br_if 0 (;@10;)
                        local.get 5
                        i32.const 4
                        i32.sub
                        local.tee 6
                        i32.load16_u
                        local.tee 2
                        i32.const 9216
                        i32.add
                        i32.const 65535
                        i32.and
                        i32.const 64511
                        i32.gt_u
                        br_if 1 (;@9;)
                      end
                      local.get 11
                      local.get 7
                      local.get 23
                      i32.load
                      local.get 4
                      i32.gt_s
                      local.tee 3
                      select
                      local.set 2
                      block  ;; label = @10
                        local.get 3
                        br_if 0 (;@10;)
                        local.get 7
                        local.get 11
                        i32.le_s
                        br_if 0 (;@10;)
                        local.get 7
                        local.set 2
                        local.get 17
                        i32.load
                        local.get 4
                        i32.le_s
                        br_if 0 (;@10;)
                        local.get 11
                        local.tee 6
                        local.get 14
                        local.tee 3
                        i32.eq
                        br_if 0 (;@10;)
                        loop  ;; label = @11
                          local.get 6
                          local.get 3
                          local.get 9
                          local.get 3
                          i32.const 2
                          i32.shl
                          i32.add
                          i32.load
                          local.get 4
                          i32.gt_s
                          local.tee 8
                          select
                          local.tee 6
                          local.get 6
                          local.get 3
                          local.get 2
                          local.get 8
                          select
                          local.tee 2
                          i32.add
                          i32.const 1
                          i32.shr_s
                          local.tee 3
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 2
                      i32.const 1
                      i32.and
                      i32.eqz
                      br_if 1 (;@8;)
                      br 5 (;@4;)
                    end
                    local.get 12
                    local.get 10
                    local.get 4
                    local.get 2
                    i32.const 10
                    i32.shl
                    i32.add
                    i32.const 56613888
                    i32.sub
                    local.tee 4
                    local.get 24
                    i32.load
                    i32.lt_s
                    local.tee 0
                    select
                    local.set 3
                    block  ;; label = @9
                      local.get 0
                      br_if 0 (;@9;)
                      local.get 10
                      local.get 12
                      i32.le_s
                      br_if 0 (;@9;)
                      local.get 10
                      local.set 3
                      local.get 4
                      local.get 18
                      i32.load
                      i32.ge_s
                      br_if 0 (;@9;)
                      local.get 12
                      local.tee 2
                      local.get 13
                      local.tee 0
                      i32.eq
                      br_if 0 (;@9;)
                      loop  ;; label = @10
                        local.get 2
                        local.get 0
                        local.get 4
                        local.get 9
                        local.get 0
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load
                        i32.lt_s
                        local.tee 8
                        select
                        local.tee 2
                        local.get 2
                        local.get 0
                        local.get 3
                        local.get 8
                        select
                        local.tee 3
                        i32.add
                        i32.const 1
                        i32.shr_s
                        local.tee 0
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 6
                    local.set 0
                    local.get 3
                    i32.const 1
                    i32.and
                    br_if 4 (;@4;)
                  end
                  local.get 0
                  local.get 1
                  i32.ne
                  br_if 0 (;@7;)
                  br 2 (;@5;)
                end
                unreachable
              end
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  local.tee 5
                  i32.const 2
                  i32.sub
                  local.tee 0
                  i32.load16_u
                  local.tee 4
                  i32.const 255
                  i32.le_u
                  if  ;; label = @8
                    local.get 4
                    local.get 19
                    i32.add
                    i32.load8_u
                    br_if 1 (;@7;)
                    br 4 (;@4;)
                  end
                  local.get 4
                  i32.const 2047
                  i32.le_u
                  if  ;; label = @8
                    local.get 20
                    local.get 4
                    i32.const 63
                    i32.and
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    local.get 4
                    i32.const 6
                    i32.shr_u
                    i32.shr_u
                    i32.const 1
                    i32.and
                    br_if 1 (;@7;)
                    br 4 (;@4;)
                  end
                  local.get 4
                  i32.const -8192
                  i32.sub
                  i32.const 65535
                  i32.and
                  i32.const 63487
                  i32.le_u
                  if  ;; label = @8
                    local.get 22
                    local.get 4
                    i32.const 4
                    i32.shr_u
                    i32.const 252
                    i32.and
                    i32.add
                    i32.load
                    local.get 4
                    i32.const 12
                    i32.shr_u
                    local.tee 3
                    i32.shr_u
                    i32.const 65537
                    i32.and
                    local.tee 2
                    i32.const 1
                    i32.le_u
                    if  ;; label = @9
                      local.get 2
                      br_if 2 (;@7;)
                      br 5 (;@4;)
                    end
                    block  ;; label = @9
                      local.get 4
                      local.get 9
                      local.get 21
                      local.get 3
                      i32.const 2
                      i32.shl
                      i32.add
                      local.tee 2
                      i32.load
                      local.tee 3
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      i32.lt_s
                      if  ;; label = @10
                        local.get 3
                        local.set 2
                        br 1 (;@9;)
                      end
                      local.get 3
                      local.get 2
                      i32.load offset=4
                      local.tee 2
                      i32.ge_s
                      br_if 0 (;@9;)
                      local.get 15
                      local.get 2
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      local.get 4
                      i32.le_s
                      br_if 0 (;@9;)
                      local.get 2
                      local.get 3
                      i32.add
                      i32.const 1
                      i32.shr_s
                      local.tee 6
                      local.get 3
                      i32.eq
                      br_if 0 (;@9;)
                      loop  ;; label = @10
                        local.get 3
                        local.get 6
                        local.get 9
                        local.get 6
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load
                        local.get 4
                        i32.gt_s
                        local.tee 8
                        select
                        local.tee 3
                        local.get 3
                        local.get 6
                        local.get 2
                        local.get 8
                        select
                        local.tee 2
                        i32.add
                        i32.const 1
                        i32.shr_s
                        local.tee 6
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 2
                    i32.const 1
                    i32.and
                    br_if 1 (;@7;)
                    br 4 (;@4;)
                  end
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 4
                      i32.const 56320
                      i32.lt_u
                      br_if 0 (;@9;)
                      local.get 0
                      local.get 1
                      i32.eq
                      br_if 0 (;@9;)
                      local.get 5
                      i32.const 4
                      i32.sub
                      local.tee 6
                      i32.load16_u
                      local.tee 2
                      i32.const 9216
                      i32.add
                      i32.const 65535
                      i32.and
                      i32.const 64511
                      i32.gt_u
                      br_if 1 (;@8;)
                    end
                    local.get 11
                    local.get 7
                    local.get 23
                    i32.load
                    local.get 4
                    i32.gt_s
                    local.tee 3
                    select
                    local.set 2
                    block  ;; label = @9
                      local.get 3
                      br_if 0 (;@9;)
                      local.get 7
                      local.get 11
                      i32.le_s
                      br_if 0 (;@9;)
                      local.get 7
                      local.set 2
                      local.get 17
                      i32.load
                      local.get 4
                      i32.le_s
                      br_if 0 (;@9;)
                      local.get 11
                      local.tee 6
                      local.get 14
                      local.tee 3
                      i32.eq
                      br_if 0 (;@9;)
                      loop  ;; label = @10
                        local.get 6
                        local.get 3
                        local.get 9
                        local.get 3
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load
                        local.get 4
                        i32.gt_s
                        local.tee 8
                        select
                        local.tee 6
                        local.get 6
                        local.get 3
                        local.get 2
                        local.get 8
                        select
                        local.tee 2
                        i32.add
                        i32.const 1
                        i32.shr_s
                        local.tee 3
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 2
                    i32.const 1
                    i32.and
                    br_if 1 (;@7;)
                    br 4 (;@4;)
                  end
                  local.get 12
                  local.get 10
                  local.get 4
                  local.get 2
                  i32.const 10
                  i32.shl
                  i32.add
                  i32.const 56613888
                  i32.sub
                  local.tee 4
                  local.get 24
                  i32.load
                  i32.lt_s
                  local.tee 0
                  select
                  local.set 3
                  block  ;; label = @8
                    local.get 0
                    br_if 0 (;@8;)
                    local.get 10
                    local.get 12
                    i32.le_s
                    br_if 0 (;@8;)
                    local.get 10
                    local.set 3
                    local.get 4
                    local.get 18
                    i32.load
                    i32.ge_s
                    br_if 0 (;@8;)
                    local.get 12
                    local.tee 2
                    local.get 13
                    local.tee 0
                    i32.eq
                    br_if 0 (;@8;)
                    loop  ;; label = @9
                      local.get 2
                      local.get 0
                      local.get 4
                      local.get 9
                      local.get 0
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      i32.lt_s
                      local.tee 8
                      select
                      local.tee 2
                      local.get 2
                      local.get 0
                      local.get 3
                      local.get 8
                      select
                      local.tee 3
                      i32.add
                      i32.const 1
                      i32.shr_s
                      local.tee 0
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 6
                  local.set 0
                  local.get 3
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 3 (;@4;)
                end
                local.get 0
                local.get 1
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 1
            local.set 5
          end
          local.get 5
          local.get 1
          i32.sub
          i32.const 1
          i32.shr_s
          local.set 5
          br 2 (;@1;)
        end
        local.get 2
        i32.const 0
        i32.ge_s
        br_if 1 (;@1;)
        local.get 1
        call $fn_577
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=48
      local.tee 5
      if  ;; label = @2
        local.get 5
        local.get 1
        local.get 2
        local.get 3
        call $fn_4975
        local.set 5
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=44
          local.tee 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.load offset=4
          i32.eqz
          br_if 0 (;@3;)
          local.get 16
          local.get 0
          local.get 5
          i32.const 26
          i32.const 25
          local.get 3
          select
          call $fn_1989
          local.tee 13
          i32.load offset=180
          br_if 1 (;@2;)
          local.get 13
          call $fn_1103
          drop
        end
        local.get 1
        i32.const 4
        i32.sub
        local.set 11
        local.get 3
        i32.const 0
        i32.ne
        local.set 12
        local.get 2
        local.set 5
        loop  ;; label = @3
          local.get 1
          local.get 5
          i32.const 1
          i32.sub
          local.tee 13
          i32.const 1
          i32.shl
          i32.add
          i32.load16_u
          local.set 6
          block  ;; label = @4
            local.get 5
            i32.const 2
            i32.lt_s
            br_if 0 (;@4;)
            local.get 6
            i32.const 64512
            i32.and
            i32.const 56320
            i32.ne
            br_if 0 (;@4;)
            local.get 11
            local.get 5
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            local.tee 2
            i32.const 64512
            i32.and
            i32.const 55296
            i32.ne
            br_if 0 (;@4;)
            local.get 5
            i32.const 2
            i32.sub
            local.set 13
            local.get 6
            local.get 2
            i32.const 10
            i32.shl
            i32.add
            i32.const 56613888
            i32.sub
            local.set 6
          end
          block (result i32)  ;; label = @4
            block  ;; label = @5
              local.get 0
              local.tee 3
              i32.load offset=24
              local.tee 2
              i32.eqz
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 3
                  i32.load offset=48
                  local.tee 2
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 2
                  i32.const 4
                  i32.add
                  local.set 3
                  local.get 2
                  i32.load offset=28
                  local.tee 2
                  i32.eqz
                  br_if 0 (;@7;)
                end
              end
              local.get 2
              local.get 6
              local.get 2
              i32.load
              i32.load offset=8
              call_indirect (type 3)
              br 1 (;@4;)
            end
            i32.const 0
            local.get 6
            i32.const 1114111
            i32.gt_s
            br_if 0 (;@4;)
            drop
            i32.const 0
            local.set 7
            block  ;; label = @5
              local.get 6
              local.get 3
              i32.load offset=8
              local.tee 10
              i32.load
              i32.lt_s
              br_if 0 (;@5;)
              local.get 3
              i32.load offset=16
              local.tee 2
              i32.const 1
              i32.sub
              local.set 7
              local.get 2
              i32.const 2
              i32.lt_s
              br_if 0 (;@5;)
              local.get 2
              i32.const 2
              i32.eq
              br_if 0 (;@5;)
              local.get 6
              local.get 10
              local.get 2
              i32.const 2
              i32.shl
              i32.add
              i32.const 8
              i32.sub
              i32.load
              i32.ge_s
              br_if 0 (;@5;)
              local.get 7
              i32.const 1
              i32.shr_u
              local.set 2
              i32.const 0
              local.set 3
              loop  ;; label = @6
                local.get 3
                local.get 2
                local.get 6
                local.get 10
                local.get 2
                i32.const 2
                i32.shl
                i32.add
                i32.load
                i32.lt_s
                local.tee 14
                select
                local.tee 3
                local.get 3
                local.get 2
                local.get 7
                local.get 14
                select
                local.tee 7
                i32.add
                i32.const 1
                i32.shr_u
                local.tee 2
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 7
            i32.const 1
            i32.and
          end
          local.get 12
          i32.ne
          br_if 2 (;@1;)
          local.get 13
          local.tee 5
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 13
      local.get 1
      local.get 2
      local.get 3
      call $fn_4975
      local.set 5
      local.get 13
      call $fn_1103
      drop
    end
    local.get 16
    i32.const 320
    i32.add
    global.set 0
    local.get 5)
  ;; Function 1988
  (func $fn_1988 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    i32.const 0
    call $fn_2430
    drop)
  ;; Function 1989
  (func $fn_1989 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 0
    i32.const 4
    i32.add
    i32.const 1114111
    call $fn_4971
    local.set 7
    local.get 0
    i64.const 0
    i64.store offset=164 align=4
    local.get 0
    local.get 2
    i32.store offset=160
    local.get 0
    i32.const 0
    i32.store offset=156
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=172 align=4
    local.get 0
    local.get 3
    i32.const 63
    i32.eq
    i32.store8 offset=188
    local.get 7
    local.get 1
    call $fn_4962
    local.get 3
    i32.const 1
    i32.and
    local.tee 18
    if  ;; label = @1
      local.get 0
      local.get 7
      i32.store offset=156
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=160
        i32.load offset=4
        local.tee 9
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 3
          i32.const 8
          i32.and
          local.set 8
          block  ;; label = @4
            local.get 3
            i32.const 4
            i32.and
            if  ;; label = @5
              local.get 3
              i32.const 2
              i32.and
              local.set 10
              i32.const 0
              local.set 1
              loop  ;; label = @6
                local.get 0
                i32.load offset=160
                local.set 2
                i32.const 0
                local.set 4
                block  ;; label = @7
                  local.get 1
                  i32.const 0
                  i32.lt_s
                  br_if 0 (;@7;)
                  local.get 1
                  local.get 2
                  i32.load offset=4
                  i32.ge_s
                  br_if 0 (;@7;)
                  local.get 2
                  i32.load offset=12
                  local.get 1
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.set 4
                end
                local.get 4
                local.tee 2
                i32.load16_u offset=4
                local.tee 11
                i32.extend16_s
                local.set 4
                block (result i32)  ;; label = @7
                  i32.const 0
                  local.get 11
                  i32.const 17
                  i32.and
                  br_if 0 (;@7;)
                  drop
                  local.get 2
                  i32.const 6
                  i32.add
                  local.get 4
                  i32.const 2
                  i32.and
                  br_if 0 (;@7;)
                  drop
                  local.get 2
                  i32.load offset=16
                end
                local.set 11
                block  ;; label = @7
                  local.get 2
                  i32.load offset=8
                  local.get 4
                  i32.const 5
                  i32.shr_s
                  local.get 4
                  i32.const 0
                  i32.lt_s
                  select
                  local.tee 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 7
                  local.get 11
                  local.get 2
                  i32.const 1
                  call $fn_1325
                  local.get 2
                  i32.ge_s
                  local.set 4
                  block  ;; label = @8
                    local.get 8
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 2
                    local.get 0
                    i32.load offset=180
                    i32.le_s
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 2
                    i32.store offset=180
                  end
                  local.get 5
                  i32.const 1
                  local.get 4
                  select
                  local.set 5
                  local.get 10
                  i32.const 1
                  local.get 4
                  select
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 6
                  i32.const 0
                  i32.store offset=12
                  local.get 6
                  i32.const 0
                  i32.store offset=8
                  i32.const 0
                  i32.const 0
                  local.get 6
                  i32.const 8
                  i32.add
                  local.get 11
                  local.get 2
                  i32.const -1
                  local.get 6
                  i32.const 12
                  i32.add
                  call $fn_2009
                  local.get 0
                  local.get 6
                  i32.load offset=8
                  local.tee 2
                  local.get 2
                  i32.const 0
                  local.get 6
                  i32.load offset=12
                  local.tee 2
                  i32.const 15
                  i32.eq
                  select
                  local.get 2
                  i32.const 0
                  i32.le_s
                  select
                  local.tee 2
                  local.get 0
                  i32.load offset=176
                  i32.add
                  i32.store offset=176
                  local.get 2
                  local.get 0
                  i32.load offset=184
                  i32.le_s
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 2
                  i32.store offset=184
                end
                local.get 1
                i32.const 1
                i32.add
                local.tee 1
                local.get 9
                i32.ne
                br_if 0 (;@6;)
              end
              br 1 (;@4;)
            end
            i32.const 0
            local.set 2
            local.get 8
            if  ;; label = @5
              loop  ;; label = @6
                local.get 0
                i32.load offset=160
                local.set 1
                i32.const 0
                local.set 4
                block  ;; label = @7
                  local.get 2
                  i32.const 0
                  i32.lt_s
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 1
                  i32.load offset=4
                  i32.ge_s
                  br_if 0 (;@7;)
                  local.get 1
                  i32.load offset=12
                  local.get 2
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.set 4
                end
                local.get 4
                local.tee 1
                i32.load16_u offset=4
                local.tee 8
                i32.extend16_s
                local.set 4
                block (result i32)  ;; label = @7
                  i32.const 0
                  local.get 8
                  i32.const 17
                  i32.and
                  br_if 0 (;@7;)
                  drop
                  local.get 1
                  i32.const 6
                  i32.add
                  local.get 4
                  i32.const 2
                  i32.and
                  br_if 0 (;@7;)
                  drop
                  local.get 1
                  i32.load offset=16
                end
                local.set 8
                block  ;; label = @7
                  local.get 1
                  i32.load offset=8
                  local.get 4
                  i32.const 5
                  i32.shr_s
                  local.get 4
                  i32.const 0
                  i32.lt_s
                  select
                  local.tee 1
                  i32.eqz
                  br_if 0 (;@7;)
                  i32.const 1
                  local.get 5
                  local.get 7
                  local.get 8
                  local.get 1
                  i32.const 1
                  call $fn_1325
                  local.get 1
                  i32.lt_s
                  select
                  local.set 5
                  local.get 1
                  local.get 0
                  i32.load offset=180
                  i32.le_s
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 1
                  i32.store offset=180
                end
                local.get 2
                i32.const 1
                i32.add
                local.tee 2
                local.get 9
                i32.ne
                br_if 0 (;@6;)
              end
              br 1 (;@4;)
            end
            loop  ;; label = @5
              local.get 0
              i32.load offset=160
              local.set 1
              i32.const 0
              local.set 4
              block  ;; label = @6
                local.get 2
                i32.const 0
                i32.lt_s
                br_if 0 (;@6;)
                local.get 2
                local.get 1
                i32.load offset=4
                i32.ge_s
                br_if 0 (;@6;)
                local.get 1
                i32.load offset=12
                local.get 2
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.set 4
              end
              local.get 4
              local.tee 1
              i32.load16_u offset=4
              local.tee 8
              i32.extend16_s
              local.set 4
              block (result i32)  ;; label = @6
                i32.const 0
                local.get 8
                i32.const 17
                i32.and
                br_if 0 (;@6;)
                drop
                local.get 1
                i32.const 6
                i32.add
                local.get 4
                i32.const 2
                i32.and
                br_if 0 (;@6;)
                drop
                local.get 1
                i32.load offset=16
              end
              local.set 8
              local.get 1
              i32.load offset=8
              local.get 4
              i32.const 5
              i32.shr_s
              local.get 4
              i32.const 0
              i32.lt_s
              select
              local.tee 1
              if  ;; label = @6
                i32.const 1
                local.get 5
                local.get 7
                local.get 8
                local.get 1
                i32.const 1
                call $fn_1325
                local.get 1
                i32.lt_s
                select
                local.set 5
              end
              local.get 2
              i32.const 1
              i32.add
              local.tee 2
              local.get 9
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 5
          i32.const 255
          i32.and
          br_if 1 (;@2;)
        end
        local.get 0
        i64.const 0
        i64.store offset=180 align=4
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          block (result i32)  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load8_u offset=188
              i32.eqz
              br_if 0 (;@5;)
              local.get 7
              call $fn_2424
              local.get 0
              i32.load8_u offset=188
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=176
              local.get 9
              i32.const 3
              i32.shl
              i32.add
              br 1 (;@4;)
            end
            i32.const 0
            local.set 1
            local.get 9
            local.get 3
            i32.const 4
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            drop
            local.get 0
            i32.load offset=176
            local.get 9
            i32.const 5
            i32.mul
            i32.add
          end
          local.tee 2
          i32.const 128
          i32.le_s
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.const 192
            i32.add
            local.tee 4
            i32.store offset=164
            br 1 (;@3;)
          end
          local.get 0
          local.get 2
          call $fn_228
          local.tee 4
          i32.store offset=164
          local.get 4
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          i32.load8_u offset=188
          local.set 1
        end
        block  ;; label = @3
          local.get 1
          i32.const 255
          i32.and
          if  ;; label = @4
            local.get 0
            local.get 4
            local.get 9
            i32.const 2
            i32.shl
            i32.add
            local.tee 1
            i32.store offset=168
            local.get 0
            local.get 1
            local.get 9
            i32.add
            local.tee 8
            local.get 9
            i32.add
            local.tee 11
            local.get 9
            i32.add
            local.tee 4
            local.get 9
            i32.add
            i32.store offset=172
            br 1 (;@3;)
          end
          local.get 3
          i32.const 4
          i32.and
          if  ;; label = @4
            local.get 0
            local.get 4
            local.get 9
            i32.const 2
            i32.shl
            i32.add
            local.tee 4
            local.get 9
            i32.add
            i32.store offset=172
          end
          local.get 0
          local.get 4
          i32.store offset=168
          local.get 4
          local.tee 11
          local.set 8
        end
        local.get 3
        i32.const 16
        i32.and
        local.set 13
        local.get 3
        i32.const 32
        i32.and
        local.set 14
        local.get 3
        i32.const 8
        i32.and
        local.set 19
        local.get 3
        i32.const 2
        i32.and
        local.set 15
        local.get 3
        i32.const 4
        i32.and
        local.set 17
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          i32.load offset=160
          local.set 1
          i32.const 0
          local.set 3
          block  ;; label = @4
            local.get 2
            i32.const 0
            i32.lt_s
            br_if 0 (;@4;)
            local.get 2
            local.get 1
            i32.load offset=4
            i32.ge_s
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=12
            local.get 2
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.set 3
          end
          local.get 3
          local.tee 1
          i32.load16_u offset=4
          local.tee 5
          i32.extend16_s
          local.set 3
          block  ;; label = @4
            block  ;; label = @5
              local.get 7
              block (result i32)  ;; label = @6
                i32.const 0
                local.get 5
                i32.const 17
                i32.and
                br_if 0 (;@6;)
                drop
                local.get 1
                i32.const 6
                i32.add
                local.get 3
                i32.const 2
                i32.and
                br_if 0 (;@6;)
                drop
                local.get 1
                i32.load offset=16
              end
              local.tee 5
              local.get 1
              i32.load offset=8
              local.get 3
              i32.const 5
              i32.shr_s
              local.get 3
              i32.const 0
              i32.lt_s
              select
              local.tee 10
              i32.const 1
              call $fn_1325
              local.tee 1
              local.get 10
              i32.ge_s
              br_if 0 (;@5;)
              local.get 10
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              block  ;; label = @6
                local.get 19
                i32.eqz
                br_if 0 (;@6;)
                block (result i32)  ;; label = @7
                  local.get 15
                  if  ;; label = @8
                    local.get 14
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=168
                      local.get 2
                      i32.add
                      i32.const 254
                      local.get 1
                      local.get 1
                      i32.const 254
                      i32.ge_s
                      select
                      i32.store8
                    end
                    local.get 13
                    i32.eqz
                    br_if 2 (;@6;)
                    local.get 8
                    local.set 3
                    i32.const 254
                    local.get 10
                    local.get 7
                    local.get 5
                    local.get 10
                    i32.const 1
                    call $fn_1987
                    i32.sub
                    local.tee 1
                    local.get 1
                    i32.const 254
                    i32.ge_s
                    select
                    br 1 (;@7;)
                  end
                  local.get 2
                  local.get 8
                  i32.add
                  i32.const 0
                  i32.store8
                  local.get 0
                  i32.load offset=168
                  local.set 3
                  i32.const 0
                end
                local.set 1
                local.get 2
                local.get 3
                i32.add
                local.get 1
                i32.store8
              end
              block  ;; label = @6
                local.get 17
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=172
                local.get 0
                i32.load offset=176
                local.set 16
                local.get 6
                i32.const 0
                i32.store offset=12
                local.get 6
                i32.const 0
                i32.store offset=8
                local.get 12
                i32.add
                local.tee 3
                local.get 16
                local.get 12
                i32.sub
                local.get 6
                i32.const 8
                i32.add
                local.get 5
                local.get 10
                i32.const -1
                local.get 6
                i32.const 12
                i32.add
                call $fn_2009
                local.get 0
                i32.load offset=164
                local.get 2
                i32.const 2
                i32.shl
                i32.add
                local.get 6
                i32.load offset=8
                i32.const 0
                local.get 6
                i32.load offset=12
                i32.const 0
                i32.le_s
                select
                local.tee 1
                i32.store
                local.get 1
                local.get 12
                i32.add
                local.set 12
                block (result i32)  ;; label = @7
                  block (result i32)  ;; label = @8
                    local.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 2
                      local.get 4
                      i32.add
                      i32.const 255
                      i32.store8
                      i32.const 255
                      br 1 (;@8;)
                    end
                    local.get 15
                    if  ;; label = @9
                      local.get 14
                      if  ;; label = @10
                        local.get 2
                        local.get 11
                        i32.add
                        i32.const 254
                        local.get 7
                        local.get 3
                        local.get 1
                        i32.const 1
                        call $fn_1986
                        local.tee 16
                        local.get 16
                        i32.const 254
                        i32.ge_s
                        select
                        i32.store8
                      end
                      local.get 13
                      i32.eqz
                      br_if 3 (;@6;)
                      i32.const 254
                      local.get 1
                      local.get 7
                      local.get 3
                      local.get 1
                      i32.const 1
                      call $fn_1985
                      i32.sub
                      local.tee 1
                      local.get 1
                      i32.const 254
                      i32.ge_s
                      select
                      local.set 1
                      local.get 4
                      br 2 (;@7;)
                    end
                    local.get 2
                    local.get 4
                    i32.add
                    i32.const 0
                    i32.store8
                    i32.const 0
                  end
                  local.set 1
                  local.get 11
                end
                local.get 2
                i32.add
                local.get 1
                i32.store8
              end
              local.get 18
              i32.eqz
              br_if 1 (;@4;)
              block  ;; label = @6
                local.get 14
                i32.eqz
                br_if 0 (;@6;)
                local.get 5
                i32.load16_u
                local.set 1
                block  ;; label = @7
                  local.get 10
                  i32.const 1
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const 64512
                  i32.and
                  i32.const 55296
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 5
                  i32.load16_u offset=2
                  local.tee 3
                  i32.const 64512
                  i32.and
                  i32.const 56320
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const 10
                  i32.shl
                  local.get 3
                  i32.add
                  i32.const 56613888
                  i32.sub
                  local.set 1
                end
                local.get 0
                i32.load offset=156
                local.tee 3
                i32.const 0
                local.get 3
                local.get 7
                i32.ne
                select
                i32.eqz
                if  ;; label = @7
                  local.get 7
                  local.get 1
                  call $fn_405
                  br_if 1 (;@6;)
                  local.get 7
                  call $fn_4967
                  local.tee 3
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 0
                  local.get 3
                  i32.store offset=156
                end
                local.get 3
                local.get 1
                call $fn_683
              end
              local.get 13
              i32.eqz
              br_if 1 (;@4;)
              local.get 5
              local.get 10
              i32.const 1
              i32.shl
              i32.add
              local.tee 1
              i32.const 2
              i32.sub
              i32.load16_u
              local.set 5
              block  ;; label = @6
                local.get 10
                i32.const 2
                i32.lt_u
                br_if 0 (;@6;)
                local.get 5
                i32.const 64512
                i32.and
                i32.const 56320
                i32.ne
                br_if 0 (;@6;)
                local.get 1
                i32.const 4
                i32.sub
                i32.load16_u
                local.tee 1
                i32.const 64512
                i32.and
                i32.const 55296
                i32.ne
                br_if 0 (;@6;)
                local.get 5
                local.get 1
                i32.const 10
                i32.shl
                i32.add
                i32.const 56613888
                i32.sub
                local.set 5
              end
              local.get 0
              i32.load offset=156
              local.tee 1
              i32.const 0
              local.get 1
              local.get 7
              i32.ne
              select
              i32.eqz
              if  ;; label = @6
                local.get 7
                local.get 5
                call $fn_405
                br_if 2 (;@4;)
                local.get 7
                call $fn_4967
                local.tee 1
                i32.eqz
                br_if 2 (;@4;)
                local.get 0
                local.get 1
                i32.store offset=156
              end
              local.get 1
              local.get 5
              call $fn_683
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 17
              i32.eqz
              br_if 0 (;@5;)
              local.get 15
              if  ;; label = @6
                local.get 0
                i32.load offset=172
                local.get 0
                i32.load offset=176
                local.set 3
                local.get 6
                i32.const 0
                i32.store offset=12
                local.get 6
                i32.const 0
                i32.store offset=8
                local.get 12
                i32.add
                local.get 3
                local.get 12
                i32.sub
                local.get 6
                i32.const 8
                i32.add
                local.get 5
                local.get 10
                i32.const -1
                local.get 6
                i32.const 12
                i32.add
                call $fn_2009
                local.get 0
                i32.load offset=164
                local.get 2
                i32.const 2
                i32.shl
                i32.add
                local.get 6
                i32.load offset=8
                i32.const 0
                local.get 6
                i32.load offset=12
                i32.const 0
                i32.le_s
                select
                local.tee 1
                i32.store
                local.get 1
                local.get 12
                i32.add
                local.set 12
                br 1 (;@5;)
              end
              local.get 0
              i32.load offset=164
              local.get 2
              i32.const 2
              i32.shl
              i32.add
              i32.const 0
              i32.store
            end
            local.get 0
            i32.load8_u offset=188
            if  ;; label = @5
              local.get 2
              local.get 4
              i32.add
              i32.const 255
              i32.store8
              local.get 2
              local.get 11
              i32.add
              i32.const 255
              i32.store8
              local.get 2
              local.get 8
              i32.add
              i32.const 255
              i32.store8
              local.get 0
              i32.load offset=168
              local.get 2
              i32.add
              i32.const 255
              i32.store8
              br 1 (;@4;)
            end
            local.get 0
            i32.load offset=168
            local.get 2
            i32.add
            i32.const 255
            i32.store8
          end
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          local.get 9
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 0
        i32.load8_u offset=188
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=156
        call $fn_2424
        br 1 (;@1;)
      end
      local.get 0
      i64.const 0
      i64.store offset=180 align=4
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 1990
  (func $fn_1990 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        local.get 0
        i32.const 24
        i32.add
        local.tee 12
        local.get 0
        i32.load offset=8
        local.tee 5
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 7
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=4
            i32.load offset=244
            local.tee 4
            i32.load offset=28
            local.tee 6
            local.get 7
            i32.lt_s
            if  ;; label = @5
              local.get 7
              local.get 4
              i32.load offset=32
              local.tee 2
              i32.le_s
              br_if 1 (;@4;)
            end
            br 1 (;@3;)
          end
          block  ;; label = @4
            local.get 2
            local.get 7
            i32.ne
            if  ;; label = @5
              local.get 4
              i32.load offset=24
              local.set 2
              br 1 (;@4;)
            end
            local.get 4
            local.get 4
            i32.load offset=8
            i32.const 1
            i32.sub
            local.tee 2
            i32.store offset=24
          end
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 2
                i32.const 0
                i32.gt_s
                if  ;; label = @7
                  local.get 2
                  local.get 4
                  i32.load offset=8
                  local.tee 8
                  i32.ge_s
                  br_if 1 (;@6;)
                  local.get 4
                  i32.load offset=20
                  local.tee 1
                  local.get 2
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.get 7
                  i32.ne
                  br_if 1 (;@6;)
                  local.get 4
                  local.get 2
                  i32.const 1
                  i32.sub
                  local.tee 2
                  i32.store offset=24
                  local.get 1
                  local.get 2
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.set 3
                  br 2 (;@5;)
                end
                local.get 2
                i32.eqz
                br_if 2 (;@4;)
                local.get 4
                i32.load offset=8
                local.set 8
              end
              local.get 4
              i32.load offset=20
              local.set 9
              local.get 8
              local.set 2
              loop  ;; label = @6
                local.get 4
                local.get 2
                i32.const 1
                i32.sub
                local.tee 1
                i32.store offset=24
                local.get 2
                i32.const 0
                i32.le_s
                br_if 5 (;@1;)
                i32.const 0
                local.set 3
                local.get 2
                local.get 8
                i32.le_s
                if  ;; label = @7
                  local.get 9
                  local.get 1
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.set 3
                end
                local.get 1
                local.set 2
                local.get 3
                local.get 7
                i32.ge_s
                br_if 0 (;@6;)
              end
            end
            local.get 4
            i32.const 36
            i32.const 40
            local.get 3
            local.get 6
            i32.eq
            select
            i32.add
            i32.load
            local.set 2
            local.get 5
            i32.const 1
            i32.sub
            i32.const 127
            i32.and
            local.tee 1
            local.get 0
            i32.load offset=12
            i32.eq
            if  ;; label = @5
              local.get 0
              local.get 5
              i32.const 126
              i32.add
              i32.const 127
              i32.and
              i32.store offset=12
            end
            local.get 12
            local.get 1
            i32.const 2
            i32.shl
            i32.add
            local.get 3
            i32.store
            local.get 0
            local.get 1
            i32.const 1
            i32.shl
            i32.add
            local.get 2
            i32.store16 offset=536
            local.get 0
            local.get 1
            i32.store offset=20
            local.get 0
            local.get 1
            i32.store offset=8
            local.get 0
            local.get 3
            i32.store offset=16
            return
          end
        end
        local.get 4
        i32.const -1
        i32.store offset=24
        local.get 7
        local.set 2
        loop  ;; label = @3
          i32.const 0
          local.set 3
          block (result i32)  ;; label = @4
            local.get 2
            i32.const 31
            i32.lt_s
            if  ;; label = @5
              i32.const 0
              local.set 2
              i32.const 0
              br 1 (;@4;)
            end
            i32.const 0
            local.get 0
            i32.load offset=4
            local.get 2
            i32.const 30
            i32.sub
            call $fn_4908
            local.tee 2
            i32.const 1
            i32.add
            i32.const 2
            i32.lt_u
            br_if 0 (;@4;)
            drop
            local.get 0
            i32.load offset=4
            local.tee 3
            local.get 2
            i32.store offset=232
            block  ;; label = @5
              local.get 3
              call $fn_954
              local.tee 3
              local.get 2
              i32.const 4
              i32.add
              i32.gt_s
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=4
              i32.const 112
              i32.add
              local.get 3
              i64.extend_i32_s
              call $fn_297
              local.get 0
              i32.load offset=4
              i32.const 112
              i32.add
              call $fn_5058
              local.get 2
              i64.extend_i32_s
              i64.ne
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=4
              call $fn_954
              local.set 3
            end
            local.get 0
            i32.load offset=4
            i32.load offset=236
          end
          local.set 5
          local.get 3
          local.get 7
          i32.ge_s
          br_if 0 (;@3;)
        end
        local.get 0
        i32.const 792
        i32.add
        local.tee 11
        i32.const 0
        i32.store offset=4
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=796
            local.tee 2
            i32.const -1
            i32.ge_s
            if  ;; label = @5
              local.get 0
              i32.load offset=800
              local.get 2
              i32.gt_s
              br_if 1 (;@4;)
            end
            local.get 11
            local.get 2
            i32.const 1
            i32.add
            local.get 1
            call $fn_434
            local.get 0
            i32.load offset=796
            local.set 2
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 0
          i32.load offset=808
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          local.get 3
          i32.store
          local.get 0
          local.get 0
          i32.load offset=796
          i32.const 1
          i32.add
          local.tee 2
          i32.store offset=796
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.const -1
            i32.ge_s
            if  ;; label = @5
              local.get 0
              i32.load offset=800
              local.get 2
              i32.gt_s
              br_if 1 (;@4;)
            end
            local.get 11
            local.get 2
            i32.const 1
            i32.add
            local.get 1
            call $fn_434
            i32.eqz
            br_if 1 (;@3;)
            local.get 0
            i32.load offset=796
            local.set 2
          end
          local.get 0
          i32.load offset=808
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          local.get 5
          i32.store
          local.get 0
          local.get 0
          i32.load offset=796
          i32.const 1
          i32.add
          i32.store offset=796
        end
        loop  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=4
            local.tee 2
            local.get 3
            i32.store offset=232
            local.get 2
            call $fn_954
            local.tee 2
            i32.const -1
            i32.eq
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=4
            local.tee 6
            i32.load offset=236
            local.set 4
            block  ;; label = @5
              block  ;; label = @6
                local.get 6
                i32.load offset=256
                i32.eqz
                br_if 0 (;@6;)
                local.get 6
                i32.load offset=244
                local.get 3
                local.get 2
                local.get 5
                local.get 4
                call $fn_4979
                local.get 0
                i32.load offset=4
                i32.load offset=244
                local.tee 9
                local.tee 5
                i32.const 24
                i32.add
                local.set 8
                block  ;; label = @7
                  local.get 3
                  local.get 9
                  i32.load offset=32
                  i32.ge_s
                  br_if 0 (;@7;)
                  i32.const 1
                  local.set 13
                  local.get 3
                  local.get 9
                  i32.load offset=28
                  i32.lt_s
                  br_if 0 (;@7;)
                  local.get 3
                  local.set 6
                  local.get 4
                  local.set 5
                  local.get 2
                  local.set 3
                  block  ;; label = @8
                    loop  ;; label = @9
                      local.get 9
                      i32.load offset=8
                      local.set 4
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 9
                            i32.load offset=24
                            local.tee 2
                            i32.const 0
                            i32.lt_s
                            br_if 0 (;@12;)
                            local.get 2
                            local.get 4
                            i32.ge_s
                            br_if 0 (;@12;)
                            local.get 6
                            local.get 9
                            i32.load offset=20
                            local.tee 10
                            local.get 2
                            i32.const 2
                            i32.shl
                            i32.add
                            i32.load
                            i32.ne
                            if  ;; label = @13
                              local.get 8
                              i32.const 0
                              i32.store
                              br 2 (;@11;)
                            end
                            local.get 8
                            local.get 2
                            i32.const 1
                            i32.add
                            local.tee 2
                            i32.store
                            local.get 2
                            local.get 4
                            i32.ge_u
                            br_if 4 (;@8;)
                            local.get 10
                            local.get 2
                            i32.const 2
                            i32.shl
                            i32.add
                            i32.load
                            local.set 3
                            br 2 (;@10;)
                          end
                          local.get 8
                          i32.const 0
                          i32.store
                          local.get 4
                          i32.const 0
                          i32.le_s
                          br_if 10 (;@1;)
                          local.get 9
                          i32.load offset=20
                          local.set 10
                        end
                        i32.const 0
                        local.set 2
                        loop  ;; label = @11
                          local.get 10
                          local.get 2
                          i32.const 2
                          i32.shl
                          i32.add
                          i32.load
                          local.tee 3
                          local.get 6
                          i32.gt_s
                          br_if 1 (;@10;)
                          local.get 8
                          local.get 2
                          i32.const 1
                          i32.add
                          local.tee 2
                          i32.store
                          local.get 2
                          local.get 4
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        br 9 (;@1;)
                      end
                      local.get 9
                      i32.load offset=40
                      local.set 5
                      local.get 3
                      local.get 7
                      i32.ge_s
                      br_if 4 (;@5;)
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 0
                          i32.load offset=796
                          local.tee 2
                          i32.const -1
                          i32.ge_s
                          if  ;; label = @12
                            local.get 0
                            i32.load offset=800
                            local.get 2
                            i32.gt_s
                            br_if 1 (;@11;)
                          end
                          local.get 11
                          local.get 2
                          i32.const 1
                          i32.add
                          local.get 1
                          call $fn_434
                          local.get 0
                          i32.load offset=796
                          local.set 2
                          i32.eqz
                          br_if 1 (;@10;)
                        end
                        local.get 0
                        i32.load offset=808
                        local.get 2
                        i32.const 2
                        i32.shl
                        i32.add
                        local.get 3
                        i32.store
                        local.get 0
                        local.get 0
                        i32.load offset=796
                        i32.const 1
                        i32.add
                        local.tee 2
                        i32.store offset=796
                      end
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 2
                          i32.const -1
                          i32.ge_s
                          if  ;; label = @12
                            local.get 0
                            i32.load offset=800
                            local.get 2
                            i32.gt_s
                            br_if 1 (;@11;)
                          end
                          local.get 11
                          local.get 2
                          i32.const 1
                          i32.add
                          local.get 1
                          call $fn_434
                          i32.eqz
                          br_if 1 (;@10;)
                          local.get 0
                          i32.load offset=796
                          local.set 2
                        end
                        local.get 0
                        i32.load offset=808
                        local.get 2
                        i32.const 2
                        i32.shl
                        i32.add
                        local.get 5
                        i32.store
                        local.get 0
                        local.get 0
                        i32.load offset=796
                        i32.const 1
                        i32.add
                        i32.store offset=796
                      end
                      local.get 0
                      i32.load offset=4
                      i32.load offset=244
                      local.tee 9
                      local.tee 2
                      i32.const 24
                      i32.add
                      local.set 8
                      local.get 9
                      i32.load offset=32
                      local.get 3
                      i32.gt_s
                      if  ;; label = @10
                        i32.const 0
                        local.set 13
                        local.get 3
                        local.set 6
                        local.get 3
                        local.get 9
                        i32.load offset=28
                        i32.ge_s
                        br_if 1 (;@9;)
                      end
                    end
                    local.get 2
                    i32.const -1
                    i32.store offset=24
                    br 3 (;@5;)
                  end
                  local.get 8
                  i32.const -1
                  i32.store
                  local.get 3
                  local.set 2
                  local.get 5
                  local.set 4
                  local.get 13
                  i32.eqz
                  br_if 2 (;@5;)
                  br 1 (;@6;)
                end
                local.get 5
                i32.const -1
                i32.store offset=24
              end
              block  ;; label = @6
                local.get 2
                local.get 7
                i32.ge_s
                br_if 0 (;@6;)
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    i32.load offset=796
                    local.tee 3
                    i32.const -1
                    i32.ge_s
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=800
                      local.get 3
                      i32.gt_s
                      br_if 1 (;@8;)
                    end
                    local.get 11
                    local.get 3
                    i32.const 1
                    i32.add
                    local.get 1
                    call $fn_434
                    local.get 0
                    i32.load offset=796
                    local.set 3
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                  local.get 0
                  i32.load offset=808
                  local.get 3
                  i32.const 2
                  i32.shl
                  i32.add
                  local.get 2
                  i32.store
                  local.get 0
                  local.get 0
                  i32.load offset=796
                  i32.const 1
                  i32.add
                  local.tee 3
                  i32.store offset=796
                end
                block  ;; label = @7
                  local.get 3
                  i32.const -1
                  i32.ge_s
                  if  ;; label = @8
                    local.get 0
                    i32.load offset=800
                    local.get 3
                    i32.gt_s
                    br_if 1 (;@7;)
                  end
                  local.get 11
                  local.get 3
                  i32.const 1
                  i32.add
                  local.get 1
                  call $fn_434
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 0
                  i32.load offset=796
                  local.set 3
                end
                local.get 0
                i32.load offset=808
                local.get 3
                i32.const 2
                i32.shl
                i32.add
                local.get 4
                i32.store
                local.get 0
                local.get 0
                i32.load offset=796
                i32.const 1
                i32.add
                i32.store offset=796
              end
              local.get 2
              local.set 3
              local.get 4
              local.set 5
            end
            local.get 3
            local.get 7
            i32.lt_s
            br_if 1 (;@3;)
          end
        end
        local.get 0
        i32.load offset=796
        local.tee 3
        i32.eqz
        if  ;; label = @3
          return
        end
        block (result i32)  ;; label = @3
          local.get 3
          i32.const 0
          i32.le_s
          if  ;; label = @4
            i32.const 0
            local.set 6
            i32.const 0
            br 1 (;@3;)
          end
          local.get 0
          local.get 3
          i32.const 1
          i32.sub
          local.tee 1
          i32.store offset=796
          local.get 0
          i32.load offset=808
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.set 6
          local.get 1
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 3
            i32.const 0
            br 1 (;@3;)
          end
          local.get 0
          local.get 3
          i32.const 2
          i32.sub
          local.tee 3
          i32.store offset=796
          local.get 0
          i32.load offset=808
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          i32.load
        end
        local.set 2
        local.get 0
        i32.load offset=8
        local.tee 4
        i32.const 1
        i32.sub
        i32.const 127
        i32.and
        local.tee 1
        local.get 0
        i32.load offset=12
        i32.eq
        if  ;; label = @3
          local.get 0
          local.get 4
          i32.const 126
          i32.add
          i32.const 127
          i32.and
          i32.store offset=12
        end
        local.get 12
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.get 2
        i32.store
        local.get 0
        local.get 1
        i32.const 1
        i32.shl
        i32.add
        local.get 6
        i32.store16 offset=536
        local.get 0
        local.get 1
        i32.store offset=20
        local.get 0
        local.get 1
        i32.store offset=8
        local.get 0
        local.get 2
        i32.store offset=16
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const 536
        i32.add
        local.set 5
        local.get 0
        i32.load offset=12
        local.set 10
        local.get 0
        i32.load offset=20
        local.set 7
        local.get 0
        i32.load offset=808
        local.set 2
        local.get 0
        i32.load offset=8
        local.set 4
        loop  ;; label = @3
          i32.const 0
          local.set 6
          block (result i32)  ;; label = @4
            i32.const 0
            local.get 3
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            drop
            local.get 0
            local.get 3
            i32.const 1
            i32.sub
            local.tee 1
            i32.store offset=796
            local.get 2
            local.get 1
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.set 6
            local.get 1
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 3
              i32.const 0
              br 1 (;@4;)
            end
            local.get 0
            local.get 3
            i32.const 2
            i32.sub
            local.tee 3
            i32.store offset=796
            local.get 2
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            i32.load
          end
          local.set 8
          local.get 10
          local.get 4
          i32.const 1
          i32.sub
          i32.const 127
          i32.and
          local.tee 1
          i32.eq
          if  ;; label = @4
            local.get 7
            local.get 10
            i32.eq
            if  ;; label = @5
              return
            end
            local.get 0
            local.get 4
            i32.const 126
            i32.add
            i32.const 127
            i32.and
            local.tee 10
            i32.store offset=12
          end
          local.get 12
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          local.get 8
          i32.store
          local.get 5
          local.get 1
          i32.const 1
          i32.shl
          i32.add
          local.get 6
          i32.store16
          local.get 0
          local.get 1
          i32.store offset=8
          local.get 1
          local.set 4
          local.get 3
          br_if 0 (;@3;)
        end
      end
      return
    end
    call $fn_225
    unreachable)
  ;; Function 1991
  ;; Public source: icu::UVector32::setSize(int) | third_party/externals/icu/source/common/uvectr32.cpp | match: exact
  (func $fn_1991 (type 2) (param i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        local.get 0
        i32.load offset=4
        local.tee 2
        i32.le_s
        br_if 0 (;@2;)
        local.get 1
        local.get 0
        i32.load offset=8
        local.tee 3
        i32.gt_s
        if  ;; label = @3
          local.get 3
          i32.const 1073741823
          i32.gt_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=12
          local.tee 2
          i32.const 0
          i32.gt_s
          local.get 1
          local.get 2
          i32.gt_s
          i32.and
          br_if 2 (;@1;)
          local.get 3
          i32.const 1
          i32.shl
          local.tee 3
          local.get 1
          local.get 1
          local.get 3
          i32.lt_s
          select
          local.tee 3
          local.get 2
          local.get 2
          local.get 3
          i32.gt_s
          select
          local.get 3
          local.get 2
          i32.const 0
          i32.gt_s
          select
          local.tee 2
          i32.const 536870911
          i32.gt_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=16
          local.get 2
          i32.const 2
          i32.shl
          call $fn_491
          local.tee 3
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          local.get 2
          i32.store offset=8
          local.get 0
          local.get 3
          i32.store offset=16
          local.get 0
          i32.load offset=4
          local.set 2
        end
        local.get 1
        local.get 2
        i32.le_s
        br_if 0 (;@2;)
        local.get 1
        local.get 2
        i32.sub
        i32.const 2
        i32.shl
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=16
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.const 0
        local.get 3
        memory.fill
      end
      local.get 0
      local.get 1
      i32.store offset=4
    end)
  ;; Function 1992
  ;; Public source: icu::UVector32::UVector32(int, UErrorCode&) | third_party/externals/icu/source/common/uvectr32.cpp | match: exact
  (func $fn_1992 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=4 align=4
    local.get 0
    i32.const 1818276
    i32.store
    i32.const 8
    local.get 1
    local.get 1
    i32.const 0
    i32.le_s
    select
    local.tee 1
    i32.const 536870912
    i32.ge_u
    if  ;; label = @1
      i32.const 0
      local.set 1
    end
    local.get 0
    local.get 1
    i32.const 2
    i32.shl
    call $fn_228
    local.tee 3
    i32.store offset=16
    local.get 3
    i32.eqz
    if  ;; label = @1
      local.get 2
      i32.const 7
      i32.store
      local.get 0
      return
    end
    local.get 0
    local.get 1
    i32.store offset=8
    local.get 0)
  ;; Function 1993
  ;; Public source: icu::(anonymous namespace)::AliasReplacer::replaceLanguage(bool, bool, bool, icu::UVector&, UErrorCode&) | third_party/externals/icu/source/common/locid.cpp | match: exact
  (func $fn_1993 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 10
    global.set 0
    block  ;; label = @1
      local.get 5
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      i32.const 0
      local.get 2
      local.get 0
      i32.load offset=8
      local.tee 17
      select
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 3
        i32.eqz
        if  ;; label = @3
          i32.const 1
          local.set 18
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=20
        local.tee 18
        i32.eqz
        br_if 1 (;@1;)
        local.get 18
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load
      i32.const 64149
      local.get 1
      select
      local.set 20
      local.get 0
      i32.const 16
      i32.add
      local.set 15
      local.get 2
      local.get 17
      i32.const 0
      i32.ne
      i32.and
      local.set 16
      local.get 10
      i32.const 9
      i32.add
      local.set 21
      i32.const 0
      local.set 1
      i32.const 0
      local.set 2
      loop  ;; label = @2
        local.get 3
        if  ;; label = @3
          i32.const 0
          local.set 2
          block  ;; label = @4
            local.get 1
            i32.const 0
            i32.lt_s
            br_if 0 (;@4;)
            local.get 1
            local.get 15
            i32.load offset=4
            i32.ge_s
            br_if 0 (;@4;)
            local.get 15
            i32.load offset=12
            local.get 1
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.set 2
          end
        end
        local.get 2
        if (result i32)  ;; label = @3
          local.get 2
          i32.const 0
          local.get 2
          call $fn_218
          i32.const 4
          i32.ge_u
          select
        else
          i32.const 0
        end
        local.set 2
        local.get 10
        i32.const 0
        i32.store offset=52
        local.get 10
        i32.const 40
        i32.store offset=4
        local.get 10
        local.get 21
        i32.store
        local.get 10
        i32.const 0
        i32.store16 offset=8
        block  ;; label = @3
          local.get 5
          i32.load
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            i32.const 0
            local.set 9
            i32.const 0
            local.set 7
            br 1 (;@3;)
          end
          local.get 10
          local.get 10
          i32.const 72
          i32.add
          local.get 20
          call $fn_283
          i32.load
          local.get 10
          i32.load offset=76
          local.get 5
          call $fn_278
          drop
          block  ;; label = @4
            local.get 16
            i32.eqz
            br_if 0 (;@4;)
            local.get 17
            i32.load8_u
            i32.eqz
            br_if 0 (;@4;)
            local.get 10
            i32.const 95
            local.get 5
            call $fn_376
            local.get 10
            i32.const -64
            i32.sub
            local.get 17
            call $fn_283
            i32.load
            local.get 10
            i32.load offset=68
            local.get 5
            call $fn_278
            drop
          end
          block  ;; label = @4
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.load8_u
            i32.eqz
            br_if 0 (;@4;)
            local.get 10
            i32.const 95
            local.get 5
            call $fn_376
            local.get 10
            i32.const 56
            i32.add
            local.get 2
            call $fn_283
            i32.load
            local.get 10
            i32.load offset=60
            local.get 5
            call $fn_278
            drop
          end
          i32.const 0
          local.set 9
          i32.const 0
          local.set 7
          local.get 5
          i32.load
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=40
          i32.load offset=4
          local.get 10
          i32.load
          call $fn_483
          local.tee 9
          i32.eqz
          if  ;; label = @4
            i32.const 1
            local.set 9
            local.get 19
            local.set 7
            br 1 (;@3;)
          end
          block (result i32)  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 5
                  i32.load
                  i32.const 0
                  i32.gt_s
                  br_if 0 (;@7;)
                  local.get 9
                  i32.const 95
                  call $via_make_webgl_gr_context_353
                  i32.eqz
                  if  ;; label = @8
                    i32.const 0
                    local.set 12
                    i32.const 0
                    local.set 11
                    br 2 (;@6;)
                  end
                  block  ;; label = @8
                    i32.const 56
                    call $fn_228
                    local.tee 6
                    if  ;; label = @9
                      local.get 9
                      call $fn_218
                      local.set 7
                      local.get 6
                      i32.const 0
                      i32.store offset=52
                      local.get 6
                      i32.const 40
                      i32.store offset=4
                      local.get 6
                      local.get 6
                      i32.const 9
                      i32.add
                      i32.store
                      local.get 6
                      i32.const 0
                      i32.store16 offset=8
                      local.get 6
                      local.get 9
                      local.get 7
                      local.get 5
                      call $fn_278
                      drop
                      br 1 (;@8;)
                    end
                    local.get 5
                    i32.load
                    i32.const 0
                    i32.gt_s
                    br_if 0 (;@8;)
                    local.get 5
                    i32.const 7
                    i32.store
                  end
                  local.get 4
                  local.get 6
                  local.get 5
                  call $fn_902
                  local.get 5
                  i32.load
                  i32.const 0
                  i32.gt_s
                  br_if 0 (;@7;)
                  local.get 6
                  i32.load
                  local.tee 9
                  i32.const 95
                  call $via_make_webgl_gr_context_353
                  local.tee 6
                  i32.const 0
                  i32.store8
                  i32.const 0
                  local.set 11
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block (result i32)  ;; label = @11
                          block (result i32)  ;; label = @12
                            local.get 6
                            i32.const 1
                            i32.add
                            local.tee 7
                            i32.const 95
                            call $via_make_webgl_gr_context_353
                            local.tee 6
                            i32.eqz
                            if  ;; label = @13
                              local.get 7
                              call $fn_218
                              br 1 (;@12;)
                            end
                            local.get 6
                            i32.const 0
                            i32.store8
                            local.get 6
                            local.get 7
                            i32.sub
                          end
                          local.tee 13
                          i32.const 4
                          i32.ne
                          if  ;; label = @12
                            local.get 6
                            local.set 8
                            local.get 7
                            local.set 6
                            i32.const 0
                            br 1 (;@11;)
                          end
                          local.get 7
                          i32.load8_s
                          i32.const 223
                          i32.and
                          i32.const 65
                          i32.sub
                          i32.const 255
                          i32.and
                          i32.const 26
                          i32.ge_u
                          if  ;; label = @12
                            i32.const 0
                            local.set 12
                            local.get 6
                            local.set 14
                            br 7 (;@5;)
                          end
                          local.get 6
                          i32.eqz
                          if  ;; label = @12
                            local.get 7
                            local.set 12
                            br 6 (;@6;)
                          end
                          local.get 6
                          i32.const 95
                          call $via_make_webgl_gr_context_353
                          local.tee 8
                          i32.eqz
                          br_if 1 (;@10;)
                          local.get 8
                          i32.const 0
                          i32.store8
                          local.get 8
                          local.get 6
                          i32.sub
                          local.set 13
                          local.get 7
                        end
                        local.set 12
                        local.get 13
                        i32.const -2
                        i32.and
                        i32.const 2
                        i32.eq
                        br_if 1 (;@9;)
                        local.get 8
                        local.set 14
                        br 2 (;@8;)
                      end
                      i32.const 0
                      local.set 14
                      local.get 7
                      local.set 12
                      local.get 6
                      call $fn_218
                      local.tee 13
                      i32.const -2
                      i32.and
                      i32.const 2
                      i32.ne
                      br_if 1 (;@8;)
                      local.get 6
                      local.set 11
                      i32.const 0
                      local.set 7
                      br 4 (;@5;)
                    end
                    local.get 8
                    i32.eqz
                    if  ;; label = @9
                      i32.const 0
                      local.set 7
                      local.get 6
                      local.set 11
                      i32.const 0
                      local.set 14
                      br 4 (;@5;)
                    end
                    block (result i32)  ;; label = @9
                      local.get 8
                      i32.const 95
                      call $via_make_webgl_gr_context_353
                      local.tee 14
                      i32.eqz
                      if  ;; label = @10
                        i32.const 0
                        local.set 14
                        local.get 8
                        call $fn_218
                        br 1 (;@9;)
                      end
                      local.get 14
                      i32.const 0
                      i32.store8
                      local.get 14
                      local.get 8
                      i32.sub
                    end
                    local.set 13
                    local.get 6
                    local.set 11
                    local.get 8
                    local.set 6
                  end
                  local.get 14
                  local.get 6
                  local.get 13
                  i32.const 3
                  i32.gt_u
                  local.tee 7
                  select
                  local.set 14
                  local.get 6
                  i32.const 0
                  local.get 7
                  select
                  local.set 7
                  br 2 (;@5;)
                end
                i32.const 0
                local.set 14
                i32.const 0
                local.set 7
                i32.const 0
                local.set 12
                local.get 0
                i32.load offset=4
                local.tee 6
                local.set 8
                i32.const 0
                local.get 0
                i32.load offset=8
                local.tee 9
                local.get 16
                select
                br 2 (;@4;)
              end
              i32.const 0
              local.set 7
              i32.const 0
              local.set 14
            end
            local.get 9
            i32.const 64149
            call $fn_235
            local.set 13
            local.get 0
            i32.load
            local.set 22
            local.get 0
            i32.load offset=4
            local.tee 8
            local.set 6
            local.get 12
            if  ;; label = @5
              local.get 8
              local.get 12
              local.get 8
              select
              local.get 8
              local.get 12
              i32.load8_u
              select
              local.set 6
            end
            local.get 9
            local.get 22
            local.get 13
            select
            local.set 12
            i32.const 0
            local.get 0
            i32.load offset=8
            local.tee 9
            local.get 16
            select
            local.get 11
            i32.eqz
            br_if 0 (;@4;)
            drop
            local.get 9
            local.get 11
            local.get 9
            select
            i32.const 0
            local.get 9
            local.get 16
            select
            local.get 11
            i32.load8_u
            select
          end
          local.set 13
          local.get 7
          if (result i32)  ;; label = @4
            local.get 2
            local.get 7
            local.get 2
            select
            i32.const 0
            local.get 7
            i32.load8_u
            select
          else
            i32.const 0
          end
          local.set 11
          block  ;; label = @4
            local.get 12
            local.get 0
            i32.load
            local.tee 7
            i32.or
            if  ;; label = @5
              local.get 12
              i32.eqz
              local.get 7
              i32.eqz
              i32.xor
              br_if 1 (;@4;)
              local.get 7
              local.get 12
              call $fn_235
              br_if 1 (;@4;)
            end
            local.get 6
            local.get 8
            i32.or
            if  ;; label = @5
              local.get 6
              i32.eqz
              local.get 8
              i32.eqz
              i32.xor
              br_if 1 (;@4;)
              local.get 8
              local.get 6
              call $fn_235
              br_if 1 (;@4;)
            end
            local.get 9
            local.get 13
            i32.or
            if  ;; label = @5
              local.get 9
              i32.eqz
              local.get 13
              i32.eqz
              i32.xor
              br_if 1 (;@4;)
              local.get 9
              local.get 13
              call $fn_235
              br_if 1 (;@4;)
            end
            i32.const 1
            local.set 9
            i32.const 1
            local.set 8
            local.get 2
            local.get 11
            i32.or
            if  ;; label = @5
              local.get 2
              i32.eqz
              local.get 11
              i32.eqz
              i32.xor
              br_if 1 (;@4;)
              local.get 2
              local.get 11
              call $fn_235
              i32.eqz
              local.set 8
            end
            local.get 14
            br_if 0 (;@4;)
            local.get 19
            local.set 7
            local.get 8
            br_if 1 (;@3;)
          end
          local.get 0
          local.get 13
          i32.store offset=8
          local.get 0
          local.get 12
          i32.store
          local.get 0
          local.get 6
          i32.store offset=4
          i32.const 1
          local.set 7
          i32.const 0
          local.set 9
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 11
            i32.eqz
            br_if 0 (;@4;)
            local.get 11
            i32.load8_u
            i32.eqz
            br_if 0 (;@4;)
            local.get 15
            local.get 11
            local.get 1
            call $fn_5032
            br 1 (;@3;)
          end
          local.get 15
          local.get 1
          call $fn_2445
        end
        local.get 10
        i32.load8_u offset=8
        if  ;; label = @3
          local.get 10
          i32.load
          call $fn_214
        end
        local.get 9
        i32.eqz
        br_if 1 (;@1;)
        local.get 7
        local.set 19
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 18
        i32.ne
        br_if 0 (;@2;)
      end
      i32.const 0
      local.set 7
    end
    local.get 10
    i32.const 80
    i32.add
    global.set 0
    local.get 7
    i32.const 1
    i32.and)
  ;; Function 1994
  ;; Public source: icu::Locale::getLanguage() const | third_party/externals/icu/source/common/locid.cpp | match: exact
  (func $fn_1994 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 126303
    local.set 1
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load8_u offset=4
            br_table 3 (;@1;) 2 (;@2;) 0 (;@4;) 1 (;@3;)
          end
          local.get 0
          i32.const 5
          i32.add
          return
        end
        call $fn_225
        unreachable
      end
      local.get 0
      i32.const 5
      i32.add
      local.set 1
    end
    local.get 1)
  ;; Function 1995
  (func $fn_1995 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 4
    global.set 0
    i32.const 1856864
    call $fn_409
    local.get 4
    block (result i32)  ;; label = @1
      i32.const 1856692
      i32.load
      local.tee 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 48
        i32.sub
        local.tee 2
        global.set 0
        i32.const 1871756
        i32.load
        local.set 1
        local.get 2
        i32.const 48
        i32.add
        global.set 0
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.const 8
                i32.add
                i32.const 79487
                local.get 1
                select
                local.tee 1
                i32.eqz
                br_if 0 (;@6;)
                block (result i32)  ;; label = @7
                  local.get 1
                  i32.load8_u
                  local.tee 2
                  i32.const 67
                  i32.ne
                  if  ;; label = @8
                    i32.const 67
                    local.get 2
                    i32.sub
                    br 1 (;@7;)
                  end
                  i32.const 0
                  local.get 1
                  i32.load8_u offset=1
                  i32.sub
                end
                i32.eqz
                br_if 0 (;@6;)
                i32.const 70755
                local.get 1
                call $fn_235
                br_if 1 (;@5;)
              end
              i32.const 76202
              call $fn_988
              local.tee 1
              br_if 0 (;@5;)
              i32.const 72505
              call $fn_988
              local.tee 1
              br_if 0 (;@5;)
              i32.const 77503
              call $fn_988
              local.tee 1
              i32.eqz
              br_if 1 (;@4;)
            end
            block (result i32)  ;; label = @5
              local.get 1
              i32.load8_u
              local.tee 2
              i32.const 67
              i32.ne
              if  ;; label = @6
                i32.const 67
                local.get 2
                i32.sub
                br 1 (;@5;)
              end
              i32.const 0
              local.get 1
              i32.load8_u offset=1
              i32.sub
            end
            i32.eqz
            br_if 0 (;@4;)
            i32.const 70755
            local.get 1
            call $fn_235
            br_if 1 (;@3;)
          end
          i32.const 70749
          local.set 1
        end
        i32.const 1856692
        local.get 1
        i32.store
      end
      i32.const 1856676
      i32.load
      local.tee 3
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.get 1
        call $fn_218
        i32.const 11
        i32.add
        call $fn_228
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
        drop
        local.get 2
        local.get 1
        call $fn_443
        local.tee 2
        i32.const 46
        call $via_make_webgl_gr_context_353
        local.tee 3
        if  ;; label = @3
          local.get 3
          i32.const 0
          i32.store8
        end
        local.get 2
        i32.const 64
        call $via_make_webgl_gr_context_353
        local.tee 3
        if  ;; label = @3
          local.get 3
          i32.const 0
          i32.store8
        end
        block  ;; label = @3
          block (result i32)  ;; label = @4
            local.get 2
            i32.load8_u
            local.tee 3
            i32.const 67
            i32.ne
            if  ;; label = @5
              i32.const 67
              local.get 3
              i32.sub
              br 1 (;@4;)
            end
            local.get 2
            i32.load8_u offset=1
          end
          if  ;; label = @4
            i32.const 70755
            local.get 2
            call $fn_235
            br_if 1 (;@3;)
          end
          local.get 2
          i32.const 70749
          i64.load align=1
          i64.store align=1
          local.get 2
          i32.const 70757
          i32.load align=1
          i32.store offset=8 align=1
        end
        block  ;; label = @3
          local.get 1
          i32.const 64
          call $fn_986
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          i32.const 70581
          local.get 1
          i32.const 52626
          call $fn_235
          select
          local.set 1
          local.get 2
          i32.const 95
          call $via_make_webgl_gr_context_353
          local.set 5
          local.get 2
          call $fn_218
          local.get 2
          i32.add
          local.set 3
          block  ;; label = @4
            local.get 5
            i32.eqz
            if  ;; label = @5
              local.get 3
              i32.const 70220
              i32.load16_u align=1
              i32.store16 align=1
              local.get 3
              i32.const 70222
              i32.load8_u
              i32.store8 offset=2
              br 1 (;@4;)
            end
            local.get 3
            i32.const 95
            i32.store16 align=1
          end
          local.get 1
          i32.const 46
          call $via_make_webgl_gr_context_353
          local.tee 5
          if  ;; label = @4
            local.get 2
            call $fn_218
            local.get 2
            call $fn_218
            local.get 2
            i32.add
            local.set 3
            block  ;; label = @5
              local.get 5
              local.get 1
              i32.sub
              local.tee 6
              local.tee 5
              i32.eqz
              br_if 0 (;@5;)
              loop  ;; label = @6
                local.get 1
                i32.load8_u
                local.tee 7
                i32.eqz
                br_if 1 (;@5;)
                local.get 3
                local.get 7
                i32.store8
                local.get 3
                i32.const 1
                i32.add
                local.set 3
                local.get 1
                i32.const 1
                i32.add
                local.set 1
                local.get 5
                i32.const 1
                i32.sub
                local.tee 5
                br_if 0 (;@6;)
              end
            end
            local.get 3
            i32.const 0
            i32.store8
            local.get 2
            i32.add
            local.get 6
            i32.add
            i32.const 0
            i32.store8
            br 1 (;@3;)
          end
          local.get 2
          local.get 1
          call $fn_2146
          drop
        end
        i32.const 1856676
        i32.load
        local.tee 3
        i32.eqz
        if  ;; label = @3
          i32.const 1856680
          i32.const 1
          i32.store8
          i32.const 1856676
          local.get 2
          i32.store
          i32.const 24
          i32.const 3760
          call $fn_490
          i32.const 1856676
          i32.load
          br 2 (;@1;)
        end
        local.get 2
        call $fn_214
      end
      local.get 3
    end
    local.tee 1
    i32.store offset=40
    local.get 4
    local.get 1
    call $fn_218
    i32.store offset=44
    local.get 4
    local.get 4
    i64.load offset=40 align=4
    i64.store offset=16
    local.get 4
    i32.const 48
    i32.add
    local.get 4
    i32.const 16
    i32.add
    local.get 0
    call $fn_3207
    block  ;; label = @1
      local.get 0
      i32.load
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        i32.const 1856848
        i32.load
        local.set 1
        br 1 (;@1;)
      end
      block  ;; label = @2
        i32.const 1856852
        i32.load
        local.tee 1
        if (result i32)  ;; label = @3
          local.get 1
        else
          i32.const 1856852
          i32.const 3819
          i32.const 3818
          i32.const 0
          i32.const 4
          local.get 0
          call $fn_450
          local.tee 1
          i32.store
          local.get 0
          i32.load
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            i32.const 1856848
            i32.load
            local.set 1
            br 3 (;@1;)
          end
          local.get 1
          i32.load offset=20
          drop
          local.get 1
          i32.const 3865
          i32.store offset=20
          i32.const 6
          i32.const 3866
          call $fn_490
          i32.const 1856852
          i32.load
        end
        local.get 4
        i32.load offset=48
        call $fn_483
        local.tee 1
        br_if 0 (;@2;)
        i32.const 36
        call $fn_228
        local.tee 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 7
          i32.store
          i32.const 1856848
          i32.load
          local.set 1
          br 2 (;@1;)
        end
        local.get 1
        i32.const 0
        i32.store8 offset=4
        local.get 1
        i32.const 1809768
        i32.store
        local.get 1
        i32.const 4
        i32.add
        local.set 3
        block  ;; label = @3
          local.get 4
          i32.load offset=48
          local.tee 2
          i32.eqz
          if  ;; label = @4
            i32.const 1856864
            call $fn_409
            i32.const 1856888
            i32.atomic.load
            drop
            i32.const 1856848
            i32.load
            local.tee 2
            i32.eqz
            if  ;; label = @5
              local.get 4
              i32.const 0
              i32.store offset=104
              local.get 4
              i32.const 104
              i32.add
              call $fn_1995
              local.set 2
            end
            local.get 1
            local.get 2
            i32.eq
            br_if 1 (;@3;)
            local.get 2
            i32.const 4
            i32.add
            local.set 5
            block  ;; label = @5
              local.get 3
              i32.load8_u
              i32.const 2
              i32.ne
              br_if 0 (;@5;)
              local.get 1
              i32.load offset=28
              local.tee 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.load offset=8
              call $fn_222
              local.get 2
              i32.load offset=4
              call $fn_222
              local.get 2
              call $fn_222
            end
            local.get 3
            i32.const 0
            i32.store8
            local.get 3
            local.get 5
            call $fn_1478
            br 1 (;@3;)
          end
          local.get 4
          local.get 4
          i32.const 104
          i32.add
          local.get 2
          call $fn_283
          i64.load align=4
          i64.store offset=8
          local.get 1
          local.get 4
          i32.const 8
          i32.add
          i32.const 0
          call $fn_3220
        end
        i32.const 126303
        local.set 2
        i32.const 1856852
        i32.load
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 3
                i32.load8_u
                br_table 3 (;@3;) 2 (;@4;) 0 (;@6;) 1 (;@5;)
              end
              local.get 1
              i32.load offset=28
              i32.load offset=4
              local.tee 2
              i32.const 126303
              local.get 2
              select
              local.set 2
              br 2 (;@3;)
            end
            call $fn_225
            unreachable
          end
          local.get 1
          i32.const 19
          i32.add
          local.set 2
        end
        local.get 2
        local.get 1
        local.get 0
        call $fn_621
        local.get 0
        i32.load
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        i32.const 1856848
        i32.load
        local.set 1
        br 1 (;@1;)
      end
      i32.const 1856848
      local.get 1
      i32.store
    end
    local.get 4
    i32.load8_u offset=56
    if  ;; label = @1
      local.get 4
      i32.load offset=48
      call $fn_214
    end
    i32.const 1856888
    i32.atomic.load
    drop
    local.get 4
    i32.const 112
    i32.add
    global.set 0
    local.get 1)
  ;; Function 1996
  ;; Public source: icu::StringEnumeration::~StringEnumeration() | third_party/externals/icu/source/common/ustrenum.cpp | match: exact
  ;; Initial table slot: 3852
  (func $fn_1996 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1809672
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=100
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.const 68
      i32.add
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      call $fn_214
    end
    local.get 0
    i32.const 4
    i32.add
    call $fn_268
    drop
    local.get 0)
  ;; Function 1997
  (func $fn_1997 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    i32.const -1
    local.set 3
    block  ;; label = @1
      local.get 0
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      block (result i32)  ;; label = @2
        i32.const 4
        local.get 0
        i32.const 76
        i32.lt_u
        br_if 0 (;@2;)
        drop
        local.get 0
        i32.const 4096
        i32.lt_u
        br_if 1 (;@1;)
        local.get 0
        i32.const 4123
        i32.lt_u
        if  ;; label = @3
          i32.const -4096
          local.set 2
          i32.const 158
          br 1 (;@2;)
        end
        local.get 0
        i32.const 8192
        i32.lt_u
        br_if 1 (;@1;)
        local.get 0
        i32.const 8192
        i32.eq
        if  ;; label = @3
          i32.const -8192
          local.set 2
          i32.const 214
          br 1 (;@2;)
        end
        local.get 0
        i32.const 12288
        i32.lt_u
        br_if 1 (;@1;)
        local.get 0
        i32.const 12288
        i32.eq
        if  ;; label = @3
          i32.const -12288
          local.set 2
          i32.const 218
          br 1 (;@2;)
        end
        local.get 0
        i32.const 16384
        i32.lt_u
        br_if 1 (;@1;)
        local.get 0
        i32.const 16398
        i32.lt_u
        if  ;; label = @3
          i32.const -16384
          local.set 2
          i32.const 222
          br 1 (;@2;)
        end
        local.get 0
        i32.const 2147483646
        i32.and
        i32.const 28672
        i32.ne
        br_if 1 (;@1;)
        i32.const -28672
        local.set 2
        i32.const 252
      end
      local.get 0
      local.get 2
      i32.add
      i32.const 1
      i32.shl
      i32.add
      i32.const 2
      i32.shl
      i32.const 552848
      i32.add
      i32.load
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 2
      i32.shl
      i32.const 552848
      i32.add
      i32.load
      local.get 1
      call $fn_3225
      local.set 3
    end
    local.get 3)
  ;; Function 1998
  ;; Public source: res_getArrayItem | third_party/externals/icu/source/common/uresdata.cpp | match: exact
  (func $fn_1998 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    i32.const -1
    local.set 4
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      i32.const 268435455
      i32.and
      local.set 3
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.const 28
          i32.shr_u
          i32.const 8
          i32.sub
          br_table 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        local.get 3
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        local.get 0
        i32.load offset=4
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.tee 0
        i32.load
        i32.ge_s
        br_if 1 (;@1;)
        local.get 0
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.load offset=4
        return
      end
      local.get 2
      local.get 0
      i32.load offset=8
      local.get 3
      i32.const 1
      i32.shl
      i32.add
      local.tee 1
      i32.load16_u
      i32.ge_u
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.const 1
      i32.shl
      i32.add
      i32.load16_u offset=2
      local.tee 2
      local.get 0
      i32.load offset=32
      local.tee 1
      i32.ge_s
      if (result i32)  ;; label = @2
        local.get 0
        i32.load offset=28
        local.get 2
        local.get 1
        i32.sub
        i32.add
      else
        local.get 2
      end
      i32.const 1610612736
      i32.or
      local.set 4
    end
    local.get 4)
  ;; Function 1999
  ;; Public source: res_getTableItemByIndex | third_party/externals/icu/source/common/uresdata.cpp | match: exact
  (func $fn_1999 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    i32.const -1
    local.set 5
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      i32.const 268435455
      i32.and
      local.set 4
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.const 28
            i32.shr_u
            i32.const 2
            i32.sub
            br_table 0 (;@4;) 3 (;@1;) 2 (;@2;) 1 (;@3;) 3 (;@1;)
          end
          local.get 4
          i32.eqz
          br_if 2 (;@1;)
          local.get 2
          local.get 0
          i32.load offset=4
          local.tee 6
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          local.tee 4
          i32.load16_u
          local.tee 1
          i32.ge_u
          br_if 2 (;@1;)
          local.get 4
          i32.const 2
          i32.add
          local.tee 5
          local.get 1
          i32.const 1
          i32.shl
          i32.add
          local.get 1
          i32.const -1
          i32.xor
          i32.const 1
          i32.and
          i32.const 1
          i32.shl
          i32.add
          local.get 3
          if  ;; label = @4
            local.get 3
            block (result i32)  ;; label = @5
              local.get 0
              i32.load offset=20
              local.tee 3
              local.get 5
              local.get 2
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u
              local.tee 1
              i32.gt_s
              if  ;; label = @6
                local.get 1
                local.get 6
                i32.add
                br 1 (;@5;)
              end
              local.get 0
              i32.load offset=12
              local.get 1
              i32.add
              local.get 3
              i32.sub
            end
            i32.store
          end
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          i32.load
          return
        end
        local.get 2
        local.get 0
        i32.load offset=8
        local.get 4
        i32.const 1
        i32.shl
        i32.add
        local.tee 1
        i32.load16_u
        local.tee 4
        i32.ge_u
        br_if 1 (;@1;)
        local.get 1
        i32.const 2
        i32.add
        local.set 1
        local.get 3
        if  ;; label = @3
          local.get 3
          block (result i32)  ;; label = @4
            local.get 0
            i32.load offset=20
            local.tee 6
            local.get 1
            local.get 2
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            local.tee 5
            i32.gt_s
            if  ;; label = @5
              local.get 0
              i32.load offset=4
              local.get 5
              i32.add
              br 1 (;@4;)
            end
            local.get 0
            i32.load offset=12
            local.get 5
            i32.add
            local.get 6
            i32.sub
          end
          i32.store
        end
        local.get 1
        local.get 2
        i32.const 1
        i32.shl
        i32.add
        local.get 4
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
        local.tee 2
        local.get 0
        i32.load offset=32
        local.tee 1
        i32.ge_s
        if (result i32)  ;; label = @3
          local.get 0
          i32.load offset=28
          local.get 2
          local.get 1
          i32.sub
          i32.add
        else
          local.get 2
        end
        i32.const 1610612736
        i32.or
        return
      end
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.load offset=4
      local.tee 6
      local.get 4
      i32.const 2
      i32.shl
      i32.add
      local.tee 1
      i32.load
      local.tee 4
      i32.ge_s
      br_if 0 (;@1;)
      local.get 1
      i32.const 4
      i32.add
      local.set 1
      local.get 3
      if  ;; label = @2
        local.get 3
        block (result i32)  ;; label = @3
          local.get 1
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 5
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            local.get 5
            local.get 6
            i32.add
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=12
          local.get 5
          i32.const 2147483647
          i32.and
          i32.add
        end
        i32.store
      end
      local.get 1
      local.get 4
      i32.const 2
      i32.shl
      i32.add
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      i32.load
      local.set 5
    end
    local.get 5)

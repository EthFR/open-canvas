  ;; Function 7100
  ;; Public source: std::__2::__function::__func<skia::textlayout::TextLine::paint(skia::textlayout::ParagraphPainter*, float, float)::$_2, std::__2::allocator<skia::textlayout::TextLine::paint(skia::textlayout::ParagraphPainter*, float, float)::$_2>, bool (skia::textlayout::Run const*, float, skia::textlayout::SkRange<unsigned long>, float*)>::__clone() const | modules/skparagraph/src/TextLine.cpp | match: likely
  ;; Initial table slot: 6066
  (func $fn_7100 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 20
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1831272
    i32.store
    local.get 1
    local.get 0
    v128.load offset=4 align=4
    v128.store offset=4 align=4
    local.get 1)
  ;; Function 7101
  ;; Public source: std::__2::__function::__func<skia::textlayout::TextLine::paint(skia::textlayout::ParagraphPainter*, float, float)::$_1::operator()(skia::textlayout::Run const*, float, skia::textlayout::SkRange<unsigned long>, float*) const::'lambda'(skia::textlayout::SkRange<unsigned long>, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&), std::__2::allocator<skia::textlayout::TextLine::paint(skia::textlayout::ParagraphPainter*, float, float)::$_1::operator()(skia::textlayout::Run const*, float, skia::textlayout::SkRange<unsigned long>, float*) const::'lambda'(skia::textlayout::SkRange<unsigned long>, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&)>, void (skia::textlayout::SkRange<unsigned long>, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&)>::operator()(skia::textlayout::SkRange<unsigned long>&&, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&) | modules/skparagraph/src/TextLine.cpp | match: likely
  ;; Initial table slot: 6064
  (func $fn_7101 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    f32.load offset=12
    local.set 10
    local.get 0
    f32.load offset=8
    local.set 11
    local.get 0
    i32.load offset=4
    local.set 7
    local.get 0
    i32.load offset=16
    local.set 0
    local.get 1
    local.get 1
    i64.load offset=8 align=4
    i64.store
    global.get 0
    i32.const 96
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.load offset=212
        local.tee 6
        local.get 2
        i32.load offset=208
        local.tee 5
        i32.ne
        if  ;; label = @3
          local.get 6
          local.get 5
          i32.sub
          local.tee 6
          i32.const 24
          i32.div_s
          i32.const 178956971
          i32.ge_u
          br_if 1 (;@2;)
          local.get 0
          f32.load offset=112
          f32.const 0x1p-1 (;=0.5;)
          f32.mul
          local.get 0
          f32.load offset=104
          f32.sub
          local.get 2
          f32.load offset=60
          f32.add
          f64.promote_f32
          f64.const 0x1p-1 (;=0.5;)
          f64.add
          f64.floor
          local.get 6
          call $allocate_or_abort_207
          local.set 2
          local.get 6
          if  ;; label = @4
            local.get 2
            local.get 5
            local.get 6
            memory.copy
          end
          f32.demote_f64
          local.set 14
          local.get 2
          local.get 6
          i32.add
          local.set 9
          local.get 2
          local.set 6
          loop  ;; label = @4
            local.get 4
            local.get 6
            i64.load offset=16
            i64.store offset=88
            local.get 4
            local.get 6
            v128.load align=8
            v128.store offset=72 align=8
            i32.const 1
            local.set 5
            block  ;; label = @5
              local.get 4
              f32.load offset=76
              f32.const 0x0p+0 (;=0;)
              f32.ne
              br_if 0 (;@5;)
              local.get 4
              f32.load offset=80
              f32.const 0x0p+0 (;=0;)
              f32.ne
              br_if 0 (;@5;)
              local.get 4
              f64.load offset=88
              f64.const 0x0p+0 (;=0;)
              f64.ne
              local.set 5
            end
            local.get 5
            if  ;; label = @5
              local.get 4
              i32.const 16
              i32.add
              local.tee 5
              i32.const 0
              i32.store offset=36
              local.get 5
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store align=4
              local.get 5
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=16 align=4
              local.get 5
              i32.const 0
              i32.store8 offset=32
              local.get 3
              i32.load
              local.get 5
              local.get 3
              i32.load offset=4
              local.get 3
              i32.load offset=8
              call $fn_3007
              local.get 3
              i32.load8_u offset=36
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 7
                local.get 7
                i32.load
                i32.load offset=40
                call_indirect (type 0)
                local.get 4
                local.get 3
                v128.load offset=16 align=4
                v128.store align=8
                local.get 0
                f32.load offset=76
                local.set 12
                local.get 0
                f32.load offset=140
                local.set 15
                local.get 0
                f32.load offset=136
                local.get 0
                f32.load offset=132
                local.set 17
                local.get 0
                f32.load offset=84
                local.set 13
                local.get 4
                local.get 11
                local.get 4
                f32.load offset=8
                f32.add
                local.get 0
                f32.load offset=88
                local.get 0
                f32.load offset=80
                f32.add
                local.tee 18
                f32.add
                f32.store offset=8
                local.get 4
                local.get 11
                local.get 4
                f32.load
                f32.add
                local.get 18
                f32.add
                f32.store
                local.get 4
                local.get 10
                local.get 4
                f32.load offset=4
                f32.add
                local.get 13
                f32.const 0x0p+0 (;=0;)
                f32.add
                local.tee 13
                f32.add
                f32.store offset=4
                f64.promote_f32
                local.get 17
                f64.promote_f32
                f64.sub
                local.get 15
                f64.promote_f32
                f64.add
                call $fn_429
                local.set 19
                local.get 4
                local.get 10
                local.get 4
                f32.load offset=12
                f32.const 0x0p+0 (;=0;)
                local.get 19
                f32.demote_f64
                local.get 12
                f32.sub
                local.tee 12
                local.get 12
                f32.const 0x0p+0 (;=0;)
                f32.lt
                select
                f32.add
                f32.add
                local.get 13
                f32.add
                f32.store offset=12
                local.get 7
                local.get 4
                local.get 7
                i32.load
                i32.load offset=32
                call_indirect (type 2)
              end
              local.get 4
              local.get 5
              call $fn_2568
              local.get 7
              local.get 4
              local.get 11
              local.get 0
              f32.load offset=88
              local.get 0
              f32.load offset=80
              f32.add
              f32.add
              local.get 4
              f32.load offset=76
              f32.add
              local.get 3
              f32.load offset=12
              f32.add
              local.get 10
              local.get 0
              f32.load offset=84
              f32.const 0x0p+0 (;=0;)
              f32.add
              f32.add
              local.get 4
              f32.load offset=80
              f32.add
              local.get 14
              f32.add
              local.get 4
              i32.load offset=72
              local.get 4
              f64.load offset=88
              f32.demote_f64
              local.get 7
              i32.load
              i32.load offset=12
              call_indirect (type 153)
              local.get 3
              i32.load8_u offset=36
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 7
                local.get 7
                i32.load
                i32.load offset=44
                call_indirect (type 0)
              end
              block  ;; label = @6
                local.get 4
                i32.load
                local.tee 8
                i32.eqz
                br_if 0 (;@6;)
                local.get 8
                i32.const -1
                i32.atomic.rmw.add
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 8
                call $fn_756
                call $free_if_nonzero_208
              end
              local.get 5
              call $fn_1536
            end
            local.get 6
            i32.const 24
            i32.add
            local.tee 6
            local.get 9
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 2
          call $free
        end
        local.get 4
        i32.const 96
        i32.add
        global.set 0
        br 1 (;@1;)
      end
      call $fn_225
      unreachable
    end
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 7102
  ;; Public source: std::__2::__function::__func<skia::textlayout::TextLine::paint(skia::textlayout::ParagraphPainter*, float, float)::$_1::operator()(skia::textlayout::Run const*, float, skia::textlayout::SkRange<unsigned long>, float*) const::'lambda'(skia::textlayout::SkRange<unsigned long>, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&), std::__2::allocator<skia::textlayout::TextLine::paint(skia::textlayout::ParagraphPainter*, float, float)::$_1::operator()(skia::textlayout::Run const*, float, skia::textlayout::SkRange<unsigned long>, float*) const::'lambda'(skia::textlayout::SkRange<unsigned long>, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&)>, void (skia::textlayout::SkRange<unsigned long>, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&)>::__clone(std::__2::__function::__base<void (skia::textlayout::SkRange<unsigned long>, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&)>*) const | modules/skparagraph/src/TextLine.cpp | match: likely
  ;; Initial table slot: 6061
  (func $fn_7102 (type 2) (param i32 i32)
    local.get 1
    i32.const 1831236
    i32.store
    local.get 1
    local.get 0
    v128.load offset=4 align=4
    v128.store offset=4 align=4)
  ;; Function 7103
  ;; Public source: portable::bilinear_px(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 409
  (func $fn_7103 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load offset=128 align=1
    v128.store offset=256 align=4
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 12
    v128.load align=1
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    f32x4.add
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7104
  ;; Public source: std::__2::__function::__func<skia::textlayout::TextLine::paint(skia::textlayout::ParagraphPainter*, float, float)::$_1::operator()(skia::textlayout::Run const*, float, skia::textlayout::SkRange<unsigned long>, float*) const::'lambda'(skia::textlayout::SkRange<unsigned long>, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&), std::__2::allocator<skia::textlayout::TextLine::paint(skia::textlayout::ParagraphPainter*, float, float)::$_1::operator()(skia::textlayout::Run const*, float, skia::textlayout::SkRange<unsigned long>, float*) const::'lambda'(skia::textlayout::SkRange<unsigned long>, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&)>, void (skia::textlayout::SkRange<unsigned long>, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&)>::__clone() const | modules/skparagraph/src/TextLine.cpp | match: likely
  ;; Initial table slot: 6060
  (func $fn_7104 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 20
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1831236
    i32.store
    local.get 1
    local.get 0
    v128.load offset=4 align=4
    v128.store offset=4 align=4
    local.get 1)
  ;; Function 7105
  ;; Public source: std::__2::__function::__func<skia::textlayout::TextLine::paint(skia::textlayout::ParagraphPainter*, float, float)::$_1, std::__2::allocator<skia::textlayout::TextLine::paint(skia::textlayout::ParagraphPainter*, float, float)::$_1>, bool (skia::textlayout::Run const*, float, skia::textlayout::SkRange<unsigned long>, float*)>::operator()(skia::textlayout::Run const*&&, float&&, skia::textlayout::SkRange<unsigned long>&&, float*&&) | modules/skparagraph/src/TextLine.cpp | match: likely
  ;; Initial table slot: 6058
  (func $fn_7105 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 f32 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 5
    global.set 0
    local.get 4
    i32.load
    local.get 2
    f32.load
    local.set 6
    local.get 1
    i32.load
    local.set 2
    local.get 0
    i32.load offset=16
    local.set 1
    local.get 5
    local.get 3
    i64.load align=4
    i64.store offset=40
    local.get 0
    i32.load offset=4
    local.set 3
    local.get 0
    i64.load offset=8 align=4
    local.set 7
    i32.const 20
    call $allocate_or_abort_207
    local.tee 0
    local.get 1
    i32.store offset=16
    local.get 0
    local.get 7
    i64.store offset=8 align=4
    local.get 0
    local.get 3
    i32.store offset=4
    local.get 0
    i32.const 1831236
    i32.store
    local.get 5
    local.get 0
    i32.store offset=32
    local.get 5
    local.get 5
    i64.load offset=40
    i64.store offset=8
    local.get 1
    i32.const 1
    local.get 2
    local.get 6
    local.get 5
    i32.const 8
    i32.add
    i32.const 5
    local.get 5
    i32.const 16
    i32.add
    call $fn_1182
    f32.store
    local.get 0
    local.get 0
    i32.load
    i32.load offset=20
    call_indirect (type 0)
    local.get 5
    i32.const 48
    i32.add
    global.set 0
    i32.const 1)
  ;; Function 7106
  ;; Public source: std::__2::__function::__func<skia::textlayout::TextLine::paint(skia::textlayout::ParagraphPainter*, float, float)::$_1, std::__2::allocator<skia::textlayout::TextLine::paint(skia::textlayout::ParagraphPainter*, float, float)::$_1>, bool (skia::textlayout::Run const*, float, skia::textlayout::SkRange<unsigned long>, float*)>::__clone(std::__2::__function::__base<bool (skia::textlayout::Run const*, float, skia::textlayout::SkRange<unsigned long>, float*)>*) const | modules/skparagraph/src/TextLine.cpp | match: likely
  ;; Initial table slot: 6055
  (func $fn_7106 (type 2) (param i32 i32)
    local.get 1
    i32.const 1831200
    i32.store
    local.get 1
    local.get 0
    v128.load offset=4 align=4
    v128.store offset=4 align=4)
  ;; Function 7107
  ;; Public source: std::__2::__function::__func<skia::textlayout::TextLine::paint(skia::textlayout::ParagraphPainter*, float, float)::$_1, std::__2::allocator<skia::textlayout::TextLine::paint(skia::textlayout::ParagraphPainter*, float, float)::$_1>, bool (skia::textlayout::Run const*, float, skia::textlayout::SkRange<unsigned long>, float*)>::__clone() const | modules/skparagraph/src/TextLine.cpp | match: likely
  ;; Initial table slot: 6054
  (func $fn_7107 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 20
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1831200
    i32.store
    local.get 1
    local.get 0
    v128.load offset=4 align=4
    v128.store offset=4 align=4
    local.get 1)
  ;; Function 7108
  ;; Public source: std::__2::__function::__func<skia::textlayout::TextLine::paint(skia::textlayout::ParagraphPainter*, float, float)::$_0::operator()(skia::textlayout::Run const*, float, skia::textlayout::SkRange<unsigned long>, float*) const::'lambda'(skia::textlayout::SkRange<unsigned long>, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&), std::__2::allocator<skia::textlayout::TextLine::paint(skia::textlayout::ParagraphPainter*, float, float)::$_0::operator()(skia::textlayout::Run const*, float, skia::textlayout::SkRange<unsigned long>, float*) const::'lambda'(skia::textlayout::SkRange<unsigned long>, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&)>, void (skia::textlayout::SkRange<unsigned long>, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&)>::operator()(skia::textlayout::SkRange<unsigned long>&&, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&) | modules/skparagraph/src/TextLine.cpp | match: likely
  ;; Initial table slot: 6052
  (func $fn_7108 (type 6) (param i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 1
    global.set 0
    block  ;; label = @1
      local.get 2
      i32.load8_u offset=88
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.set 4
      local.get 1
      local.get 0
      v128.load64_zero offset=8 align=4
      local.get 0
      i32.load offset=16
      local.tee 0
      v128.load64_zero offset=80 align=4
      local.get 0
      i32.const 88
      i32.add
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.load32_lane 0
      f32x4.add
      f32x4.add
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      i8x16.shuffle 0 1 2 3 4 5 6 7 0 1 2 3 4 5 6 7
      local.get 3
      v128.load offset=16 align=4
      f32x4.add
      v128.store offset=64
      local.get 1
      i32.const 0
      i32.store8 offset=8
      local.get 1
      i32.const 255
      i32.store8 offset=60
      local.get 2
      i32.load8_u offset=144
      local.tee 0
      i32.const 255
      i32.ne
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.const 8
        i32.add
        i32.store offset=84
        local.get 1
        i32.const 1831064
        i64.load
        i64.store offset=88
        local.get 1
        i32.const 84
        i32.add
        local.get 2
        i32.const 92
        i32.add
        local.get 1
        i32.const 88
        i32.add
        local.get 0
        i32.const 2
        i32.shl
        i32.add
        i32.load
        call_indirect (type 2)
        local.get 1
        local.get 0
        i32.store8 offset=60
      end
      local.get 4
      local.get 1
      i32.const -64
      i32.sub
      local.get 1
      i32.const 8
      i32.add
      local.tee 2
      local.get 4
      i32.load
      i32.load offset=16
      call_indirect (type 4)
      local.get 1
      i32.load8_u offset=60
      local.tee 0
      i32.const 255
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      i32.const 1831048
      i64.load
      i64.store offset=88
      local.get 1
      i32.const 84
      i32.add
      local.get 2
      local.get 1
      i32.const 88
      i32.add
      local.get 0
      i32.const 2
      i32.shl
      i32.add
      i32.load
      call_indirect (type 2)
    end
    local.get 1
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 7109
  ;; Public source: std::__2::__function::__func<skia::textlayout::TextLine::paint(skia::textlayout::ParagraphPainter*, float, float)::$_0::operator()(skia::textlayout::Run const*, float, skia::textlayout::SkRange<unsigned long>, float*) const::'lambda'(skia::textlayout::SkRange<unsigned long>, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&), std::__2::allocator<skia::textlayout::TextLine::paint(skia::textlayout::ParagraphPainter*, float, float)::$_0::operator()(skia::textlayout::Run const*, float, skia::textlayout::SkRange<unsigned long>, float*) const::'lambda'(skia::textlayout::SkRange<unsigned long>, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&)>, void (skia::textlayout::SkRange<unsigned long>, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&)>::__clone(std::__2::__function::__base<void (skia::textlayout::SkRange<unsigned long>, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&)>*) const | modules/skparagraph/src/TextLine.cpp | match: likely
  ;; Initial table slot: 6049
  (func $fn_7109 (type 2) (param i32 i32)
    local.get 1
    i32.const 1831164
    i32.store
    local.get 1
    local.get 0
    v128.load offset=4 align=4
    v128.store offset=4 align=4)
  ;; Function 7110
  ;; Public source: std::__2::__function::__func<skia::textlayout::TextLine::paint(skia::textlayout::ParagraphPainter*, float, float)::$_0::operator()(skia::textlayout::Run const*, float, skia::textlayout::SkRange<unsigned long>, float*) const::'lambda'(skia::textlayout::SkRange<unsigned long>, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&), std::__2::allocator<skia::textlayout::TextLine::paint(skia::textlayout::ParagraphPainter*, float, float)::$_0::operator()(skia::textlayout::Run const*, float, skia::textlayout::SkRange<unsigned long>, float*) const::'lambda'(skia::textlayout::SkRange<unsigned long>, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&)>, void (skia::textlayout::SkRange<unsigned long>, skia::textlayout::TextStyle const&, skia::textlayout::TextLine::ClipContext const&)>::__clone() const | modules/skparagraph/src/TextLine.cpp | match: likely
  ;; Initial table slot: 6048
  (func $fn_7110 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 20
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1831164
    i32.store
    local.get 1
    local.get 0
    v128.load offset=4 align=4
    v128.store offset=4 align=4
    local.get 1)
  ;; Function 7111
  ;; Public source: std::__2::__function::__func<skia::textlayout::TextLine::paint(skia::textlayout::ParagraphPainter*, float, float)::$_0, std::__2::allocator<skia::textlayout::TextLine::paint(skia::textlayout::ParagraphPainter*, float, float)::$_0>, bool (skia::textlayout::Run const*, float, skia::textlayout::SkRange<unsigned long>, float*)>::operator()(skia::textlayout::Run const*&&, float&&, skia::textlayout::SkRange<unsigned long>&&, float*&&) | modules/skparagraph/src/TextLine.cpp | match: likely
  ;; Initial table slot: 6045
  (func $fn_7111 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 f32 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 5
    global.set 0
    local.get 4
    i32.load
    local.get 2
    f32.load
    local.set 6
    local.get 1
    i32.load
    local.set 2
    local.get 0
    i32.load offset=16
    local.set 1
    local.get 5
    local.get 3
    i64.load align=4
    i64.store offset=40
    local.get 0
    i32.load offset=4
    local.set 3
    local.get 0
    i64.load offset=8 align=4
    local.set 7
    i32.const 20
    call $allocate_or_abort_207
    local.tee 0
    local.get 1
    i32.store offset=16
    local.get 0
    local.get 7
    i64.store offset=8 align=4
    local.get 0
    local.get 3
    i32.store offset=4
    local.get 0
    i32.const 1831164
    i32.store
    local.get 5
    local.get 0
    i32.store offset=32
    local.get 5
    local.get 5
    i64.load offset=40
    i64.store offset=8
    local.get 1
    i32.const 1
    local.get 2
    local.get 6
    local.get 5
    i32.const 8
    i32.add
    i32.const 4
    local.get 5
    i32.const 16
    i32.add
    call $fn_1182
    f32.store
    local.get 0
    local.get 0
    i32.load
    i32.load offset=20
    call_indirect (type 0)
    local.get 5
    i32.const 48
    i32.add
    global.set 0
    i32.const 1)
  ;; Function 7112
  ;; Public source: std::__2::__function::__func<skia::textlayout::TextLine::paint(skia::textlayout::ParagraphPainter*, float, float)::$_0, std::__2::allocator<skia::textlayout::TextLine::paint(skia::textlayout::ParagraphPainter*, float, float)::$_0>, bool (skia::textlayout::Run const*, float, skia::textlayout::SkRange<unsigned long>, float*)>::__clone(std::__2::__function::__base<bool (skia::textlayout::Run const*, float, skia::textlayout::SkRange<unsigned long>, float*)>*) const | modules/skparagraph/src/TextLine.cpp | match: likely
  ;; Initial table slot: 6042
  (func $fn_7112 (type 2) (param i32 i32)
    local.get 1
    i32.const 1831128
    i32.store
    local.get 1
    local.get 0
    v128.load offset=4 align=4
    v128.store offset=4 align=4)
  ;; Function 7113
  ;; Public source: std::__2::__function::__func<skia::textlayout::TextLine::paint(skia::textlayout::ParagraphPainter*, float, float)::$_0, std::__2::allocator<skia::textlayout::TextLine::paint(skia::textlayout::ParagraphPainter*, float, float)::$_0>, bool (skia::textlayout::Run const*, float, skia::textlayout::SkRange<unsigned long>, float*)>::__clone() const | modules/skparagraph/src/TextLine.cpp | match: likely
  ;; Initial table slot: 6041
  (func $fn_7113 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 20
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1831128
    i32.store
    local.get 1
    local.get 0
    v128.load offset=4 align=4
    v128.store offset=4 align=4
    local.get 1)
  ;; Function 7114
  ;; Public source: portable::bilinear_nx(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 408
  (func $fn_7114 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 12
    v128.load offset=128 align=1
    f32x4.sub
    v128.store offset=256 align=4
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 12
    v128.load align=1
    v128.const i32x4 0xbf000000 0xbf000000 0xbf000000 0xbf000000
    f32x4.add
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7115
  ;; Public source: skia::textlayout::TextLine::ShapeString(skia::textlayout::ParagraphImpl*, skia::textlayout::SkRange<unsigned long>, SkString const&, skia::textlayout::Cluster const*)::ShapeHandler::commitRunBuffer(SkShaper::RunHandler::RunInfo const&) | modules/skparagraph/src/TextLine.cpp | match: exact
  ;; Initial table slot: 6037
  (func $fn_7115 (type 2) (param i32 i32)
    local.get 0
    i32.load offset=4
    local.get 0
    i32.const 8
    i32.add
    call $fn_4374
    local.get 0
    i32.load offset=4
    local.tee 0
    local.get 1
    f32.load offset=16
    f32.store offset=48
    local.get 0
    i32.const 1
    i32.store8 offset=180
    local.get 0
    i32.const -1
    i32.store offset=40
    local.get 0
    local.get 0
    f32.load offset=104
    local.get 0
    f32.load offset=100
    f32.sub
    local.get 0
    f32.load offset=112
    f32.add
    f32.store offset=52)
  ;; Function 7116
  ;; Initial table slot: 6036
  (func $fn_7116 (type 4) (param i32 i32 i32)
    (local i32 i32)
    i32.const 192
    call $allocate_or_abort_207
    i32.const 0
    local.get 2
    i32.const 0
    local.get 1
    f32.load offset=20
    local.get 1
    i32.load8_u offset=24
    local.get 1
    f32.load offset=28
    i32.const 0
    f32.const 0x0p+0 (;=0;)
    call $fn_1662
    local.set 4
    local.get 1
    i32.load offset=4
    local.set 3
    local.get 1
    local.get 4
    i32.store offset=4
    local.get 0
    local.get 3
    if (result i32)  ;; label = @1
      local.get 3
      i32.const 188
      i32.add
      call $fn_209
      drop
      local.get 3
      i32.load8_u offset=88
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 3
        i32.load offset=80
        call $free_if_nonzero_208
      end
      block  ;; label = @2
        local.get 3
        i32.load offset=76
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        call $free_if_nonzero_208
      end
      block  ;; label = @2
        local.get 3
        i32.load offset=20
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
      local.get 3
      call $free
      local.get 1
      i32.load offset=4
    else
      local.get 4
    end
    local.get 1
    i32.const 8
    i32.add
    local.get 2
    i32.load offset=24
    call $fn_4375)
  ;; Function 7117
  ;; Initial table slot: 6032
  (func $fn_7117 (type 0) (param i32)
    local.get 0
    call $fn_3000
    call $free)
  ;; Function 7118
  ;; Public source: decltype(auto) std::__2::__variant_detail::__visitation::__base::__dispatcher<1ul, 1ul>::__dispatch[abi:nn190106]<void std::__2::__variant_detail::__assignment<std::__2::__variant_detail::__traits<SkPaint, int>>::__generic_assign[abi:nn190106]<std::__2::__variant_detail::__move_assignment<std::__2::__variant_detail::__traits<SkPaint, int>, (std::__2::__variant_detail::_Trait)1>>(std::__2::__variant_detail::__move_assignment<std::__2::__variant_detail::__traits<SkPaint, int>, (std::__2::__variant_detail::_Trait)1>&&)::'lambda'(std::__2::__variant_detail::__move_assignment<std::__2::__variant_detail::__traits<SkPaint, int>, (std::__2::__variant_detail::_Trait)1>&, auto&&)&&, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPaint, int>&, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPaint, int>&&>(std::__2::__variant_detail::__move_assignment<std::__2::__variant_detail::__traits<SkPaint, int>, (std::__2::__variant_detail::_Trait)1>, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPaint, int>&, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPaint, int>&&) | modules/skparagraph/src/TextLine.cpp | match: exact
  ;; Initial table slot: 6030
  (func $fn_7118 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 0
      i32.load8_u offset=52
      local.tee 4
      i32.const 255
      i32.ne
      if  ;; label = @2
        local.get 4
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 1
          local.get 2
          i32.load
          i32.store
          br 2 (;@1;)
        end
        local.get 3
        i32.const 1831048
        i64.load
        i64.store offset=8
        local.get 3
        i32.const 7
        i32.add
        local.get 0
        local.get 3
        i32.const 8
        i32.add
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        i32.load
        call_indirect (type 2)
      end
      local.get 2
      i32.load
      local.set 1
      local.get 0
      i32.const 1
      i32.store8 offset=52
      local.get 0
      local.get 1
      i32.store
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 7119
  ;; Public source: decltype(auto) std::__2::__variant_detail::__visitation::__base::__dispatcher<0ul, 0ul>::__dispatch[abi:nn190106]<void std::__2::__variant_detail::__assignment<std::__2::__variant_detail::__traits<SkPaint, int>>::__generic_assign[abi:nn190106]<std::__2::__variant_detail::__move_assignment<std::__2::__variant_detail::__traits<SkPaint, int>, (std::__2::__variant_detail::_Trait)1>>(std::__2::__variant_detail::__move_assignment<std::__2::__variant_detail::__traits<SkPaint, int>, (std::__2::__variant_detail::_Trait)1>&&)::'lambda'(std::__2::__variant_detail::__move_assignment<std::__2::__variant_detail::__traits<SkPaint, int>, (std::__2::__variant_detail::_Trait)1>&, auto&&)&&, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPaint, int>&, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPaint, int>&&>(std::__2::__variant_detail::__move_assignment<std::__2::__variant_detail::__traits<SkPaint, int>, (std::__2::__variant_detail::_Trait)1>, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPaint, int>&, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPaint, int>&&) | modules/skparagraph/src/TextLine.cpp | match: close
  ;; Initial table slot: 6029
  (func $fn_7119 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 0
      i32.load8_u offset=52
      local.tee 4
      i32.const 255
      i32.ne
      if  ;; label = @2
        local.get 4
        i32.eqz
        if  ;; label = @3
          local.get 1
          local.get 2
          call $fn_911
          br 2 (;@1;)
        end
        local.get 3
        i32.const 1831048
        i64.load
        i64.store offset=8
        local.get 3
        i32.const 7
        i32.add
        local.get 0
        local.get 3
        i32.const 8
        i32.add
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        i32.load
        call_indirect (type 2)
      end
      local.get 0
      i32.const 255
      i32.store8 offset=52
      local.get 0
      local.get 2
      call $fn_643
      drop
      local.get 0
      i32.const 0
      i32.store8 offset=52
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 7120
  ;; Public source: decltype(auto) std::__2::__variant_detail::__visitation::__base::__dispatcher<0ul>::__dispatch[abi:nn190106]<void std::__2::__variant_detail::__ctor<std::__2::__variant_detail::__traits<SkPaint, int>>::__generic_construct[abi:nn190106]<std::__2::__variant_detail::__move_constructor<std::__2::__variant_detail::__traits<SkPaint, int>, (std::__2::__variant_detail::_Trait)1>>(std::__2::__variant_detail::__ctor<std::__2::__variant_detail::__traits<SkPaint, int>>&, std::__2::__variant_detail::__move_constructor<std::__2::__variant_detail::__traits<SkPaint, int>, (std::__2::__variant_detail::_Trait)1>&&)::'lambda'(std::__2::__variant_detail::__move_constructor<std::__2::__variant_detail::__traits<SkPaint, int>, (std::__2::__variant_detail::_Trait)1>&&)&&, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPaint, int>&&>(std::__2::__variant_detail::__move_constructor<std::__2::__variant_detail::__traits<SkPaint, int>, (std::__2::__variant_detail::_Trait)1>, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPaint, int>&&) | modules/skparagraph/src/TextLine.cpp | match: exact
  ;; Initial table slot: 6027
  (func $fn_7120 (type 2) (param i32 i32)
    local.get 0
    i32.load
    local.get 1
    call $fn_643
    drop)
  ;; Function 7121
  ;; Public source: portable::bilinear_setup(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 407
  (func $fn_7121 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 5
    v128.store offset=64 align=4
    local.get 12
    local.get 4
    v128.store align=4
    local.get 12
    local.get 5
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    f32x4.add
    local.tee 8
    local.get 8
    f32x4.floor
    f32x4.sub
    v128.store offset=192 align=4
    local.get 12
    local.get 4
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    f32x4.add
    local.tee 8
    local.get 8
    f32x4.floor
    f32x4.sub
    v128.store offset=128 align=4
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7122
  ;; Public source: portable::bicubic_clamp_8888(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 406
  (func $fn_7122 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128)
    global.get 0
    i32.const -64
    i32.add
    local.tee 13
    global.set 0
    local.get 13
    local.get 0
    i32.load offset=4
    local.tee 12
    v128.load32_splat offset=16
    local.tee 7
    local.get 5
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    f32x4.add
    local.tee 6
    local.get 6
    f32x4.floor
    f32x4.sub
    local.tee 6
    local.get 12
    v128.load32_splat offset=32
    local.tee 19
    local.get 6
    local.get 12
    v128.load32_splat offset=48
    local.tee 20
    local.get 6
    local.get 12
    v128.load32_splat offset=64
    local.tee 21
    f32x4.mul
    f32x4.add
    f32x4.mul
    f32x4.add
    f32x4.mul
    f32x4.add
    v128.store
    local.get 13
    local.get 12
    v128.load32_splat offset=20
    local.tee 15
    local.get 6
    local.get 12
    v128.load32_splat offset=36
    local.tee 16
    local.get 6
    local.get 12
    v128.load32_splat offset=52
    local.tee 22
    local.get 6
    local.get 12
    v128.load32_splat offset=68
    local.tee 17
    f32x4.mul
    f32x4.add
    f32x4.mul
    f32x4.add
    f32x4.mul
    f32x4.add
    v128.store offset=16
    local.get 13
    local.get 12
    v128.load32_splat offset=24
    local.tee 23
    local.get 6
    local.get 12
    v128.load32_splat offset=40
    local.tee 18
    local.get 6
    local.get 12
    v128.load32_splat offset=56
    local.tee 24
    local.get 6
    local.get 12
    v128.load32_splat offset=72
    local.tee 25
    f32x4.mul
    f32x4.add
    f32x4.mul
    f32x4.add
    f32x4.mul
    f32x4.add
    v128.store offset=32
    local.get 13
    local.get 12
    v128.load32_splat offset=28
    local.tee 26
    local.get 6
    local.get 12
    v128.load32_splat offset=44
    local.tee 27
    local.get 6
    local.get 12
    v128.load32_splat offset=60
    local.tee 28
    local.get 6
    local.get 12
    v128.load32_splat offset=76
    local.tee 29
    f32x4.mul
    f32x4.add
    f32x4.mul
    f32x4.add
    f32x4.mul
    f32x4.add
    v128.store offset=48
    local.get 7
    local.get 4
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    f32x4.add
    local.tee 6
    local.get 6
    f32x4.floor
    f32x4.sub
    local.tee 6
    local.get 19
    local.get 6
    local.get 20
    local.get 6
    local.get 21
    f32x4.mul
    f32x4.add
    f32x4.mul
    f32x4.add
    f32x4.mul
    f32x4.add
    local.set 30
    local.get 15
    local.get 6
    local.get 16
    local.get 6
    local.get 22
    local.get 6
    local.get 17
    f32x4.mul
    f32x4.add
    f32x4.mul
    f32x4.add
    f32x4.mul
    f32x4.add
    local.set 31
    local.get 23
    local.get 6
    local.get 18
    local.get 6
    local.get 24
    local.get 6
    local.get 25
    f32x4.mul
    f32x4.add
    f32x4.mul
    f32x4.add
    f32x4.mul
    f32x4.add
    local.set 32
    local.get 26
    local.get 6
    local.get 27
    local.get 6
    local.get 28
    local.get 6
    local.get 29
    f32x4.mul
    f32x4.add
    f32x4.mul
    f32x4.add
    f32x4.mul
    f32x4.add
    local.set 26
    local.get 12
    v128.load32_splat offset=8
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    i32x4.add
    local.get 6
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    local.tee 6
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    local.get 4
    v128.const i32x4 0xbfc00000 0xbfc00000 0xbfc00000 0xbfc00000
    f32x4.add
    local.tee 4
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.add
    local.tee 19
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.add
    local.tee 20
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.add
    local.tee 7
    local.get 7
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    f32x4.lt
    v128.bitselect
    f32x4.pmin
    local.get 12
    i32.load8_u offset=80
    i32x4.splat
    local.tee 7
    i32x4.sub
    i32x4.trunc_sat_f32x4_s
    local.set 27
    local.get 6
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    local.get 20
    local.get 20
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    f32x4.lt
    v128.bitselect
    f32x4.pmin
    local.get 7
    i32x4.sub
    i32x4.trunc_sat_f32x4_s
    local.set 28
    local.get 6
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    local.get 19
    local.get 19
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    f32x4.lt
    v128.bitselect
    f32x4.pmin
    local.get 7
    i32x4.sub
    i32x4.trunc_sat_f32x4_s
    local.set 29
    local.get 6
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    local.get 4
    local.get 4
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    f32x4.lt
    v128.bitselect
    f32x4.pmin
    local.get 7
    i32x4.sub
    i32x4.trunc_sat_f32x4_s
    local.set 33
    local.get 5
    v128.const i32x4 0xbfc00000 0xbfc00000 0xbfc00000 0xbfc00000
    f32x4.add
    local.set 4
    local.get 12
    v128.load32_splat offset=12
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    i32x4.add
    local.get 6
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    local.set 25
    local.get 12
    v128.load32_splat offset=4
    local.set 34
    local.get 12
    i32.load
    local.set 12
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.tee 5
    local.set 6
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.set 19
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.set 20
    loop  ;; label = @1
      local.get 6
      local.get 30
      local.get 13
      local.get 14
      i32.const 4
      i32.shl
      i32.add
      v128.load
      local.tee 6
      f32x4.mul
      local.tee 21
      local.get 12
      local.get 34
      v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
      local.get 4
      local.get 4
      v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
      f32x4.lt
      v128.bitselect
      local.tee 15
      local.get 25
      local.get 15
      local.get 25
      f32x4.lt
      v128.bitselect
      local.get 7
      i32x4.sub
      i32x4.trunc_sat_f32x4_s
      i32x4.mul
      local.tee 15
      local.get 33
      i32x4.add
      local.tee 16
      i32x4.extract_lane 3
      i32.const 2
      i32.shl
      i32.add
      local.get 12
      local.get 16
      i32x4.extract_lane 2
      i32.const 2
      i32.shl
      i32.add
      local.get 12
      local.get 16
      i32x4.extract_lane 1
      i32.const 2
      i32.shl
      i32.add
      local.get 12
      local.get 16
      i32x4.extract_lane 0
      i32.const 2
      i32.shl
      i32.add
      v128.load32_zero
      v128.load32_lane 1
      v128.load32_lane 2
      v128.load32_lane 3
      local.tee 16
      i32.const 24
      i32x4.shr_u
      f32x4.convert_i32x4_u
      v128.const i32x4 0x3b808081 0x3b808081 0x3b808081 0x3b808081
      f32x4.mul
      f32x4.mul
      f32x4.add
      local.get 31
      local.get 6
      f32x4.mul
      local.tee 22
      local.get 12
      local.get 15
      local.get 29
      i32x4.add
      local.tee 17
      i32x4.extract_lane 3
      i32.const 2
      i32.shl
      i32.add
      local.get 12
      local.get 17
      i32x4.extract_lane 2
      i32.const 2
      i32.shl
      i32.add
      local.get 12
      local.get 17
      i32x4.extract_lane 1
      i32.const 2
      i32.shl
      i32.add
      local.get 12
      local.get 17
      i32x4.extract_lane 0
      i32.const 2
      i32.shl
      i32.add
      v128.load32_zero
      v128.load32_lane 1
      v128.load32_lane 2
      v128.load32_lane 3
      local.tee 17
      i32.const 24
      i32x4.shr_u
      f32x4.convert_i32x4_u
      v128.const i32x4 0x3b808081 0x3b808081 0x3b808081 0x3b808081
      f32x4.mul
      f32x4.mul
      f32x4.add
      local.get 32
      local.get 6
      f32x4.mul
      local.tee 23
      local.get 12
      local.get 15
      local.get 28
      i32x4.add
      local.tee 18
      i32x4.extract_lane 3
      i32.const 2
      i32.shl
      i32.add
      local.get 12
      local.get 18
      i32x4.extract_lane 2
      i32.const 2
      i32.shl
      i32.add
      local.get 12
      local.get 18
      i32x4.extract_lane 1
      i32.const 2
      i32.shl
      i32.add
      local.get 12
      local.get 18
      i32x4.extract_lane 0
      i32.const 2
      i32.shl
      i32.add
      v128.load32_zero
      v128.load32_lane 1
      v128.load32_lane 2
      v128.load32_lane 3
      local.tee 18
      i32.const 24
      i32x4.shr_u
      f32x4.convert_i32x4_u
      v128.const i32x4 0x3b808081 0x3b808081 0x3b808081 0x3b808081
      f32x4.mul
      f32x4.mul
      f32x4.add
      local.get 26
      local.get 6
      f32x4.mul
      local.tee 24
      local.get 12
      local.get 15
      local.get 27
      i32x4.add
      local.tee 6
      i32x4.extract_lane 3
      i32.const 2
      i32.shl
      i32.add
      local.get 12
      local.get 6
      i32x4.extract_lane 2
      i32.const 2
      i32.shl
      i32.add
      local.get 12
      local.get 6
      i32x4.extract_lane 1
      i32.const 2
      i32.shl
      i32.add
      local.get 12
      local.get 6
      i32x4.extract_lane 0
      i32.const 2
      i32.shl
      i32.add
      v128.load32_zero
      v128.load32_lane 1
      v128.load32_lane 2
      v128.load32_lane 3
      local.tee 15
      i32.const 24
      i32x4.shr_u
      f32x4.convert_i32x4_u
      v128.const i32x4 0x3b808081 0x3b808081 0x3b808081 0x3b808081
      f32x4.mul
      f32x4.mul
      f32x4.add
      local.set 6
      local.get 5
      local.get 21
      local.get 16
      v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
      v128.and
      f32x4.convert_i32x4_u
      v128.const i32x4 0x3b808081 0x3b808081 0x3b808081 0x3b808081
      f32x4.mul
      f32x4.mul
      f32x4.add
      local.get 22
      local.get 17
      v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
      v128.and
      f32x4.convert_i32x4_u
      v128.const i32x4 0x3b808081 0x3b808081 0x3b808081 0x3b808081
      f32x4.mul
      f32x4.mul
      f32x4.add
      local.get 23
      local.get 18
      v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
      v128.and
      f32x4.convert_i32x4_u
      v128.const i32x4 0x3b808081 0x3b808081 0x3b808081 0x3b808081
      f32x4.mul
      f32x4.mul
      f32x4.add
      local.get 24
      local.get 15
      v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
      v128.and
      f32x4.convert_i32x4_u
      v128.const i32x4 0x3b808081 0x3b808081 0x3b808081 0x3b808081
      f32x4.mul
      f32x4.mul
      f32x4.add
      local.set 5
      local.get 19
      local.get 21
      local.get 16
      i32.const 16
      i32x4.shr_u
      v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
      v128.and
      f32x4.convert_i32x4_u
      v128.const i32x4 0x3b808081 0x3b808081 0x3b808081 0x3b808081
      f32x4.mul
      f32x4.mul
      f32x4.add
      local.get 22
      local.get 17
      i32.const 16
      i32x4.shr_u
      v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
      v128.and
      f32x4.convert_i32x4_u
      v128.const i32x4 0x3b808081 0x3b808081 0x3b808081 0x3b808081
      f32x4.mul
      f32x4.mul
      f32x4.add
      local.get 23
      local.get 18
      i32.const 16
      i32x4.shr_u
      v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
      v128.and
      f32x4.convert_i32x4_u
      v128.const i32x4 0x3b808081 0x3b808081 0x3b808081 0x3b808081
      f32x4.mul
      f32x4.mul
      f32x4.add
      local.get 24
      local.get 15
      i32.const 16
      i32x4.shr_u
      v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
      v128.and
      f32x4.convert_i32x4_u
      v128.const i32x4 0x3b808081 0x3b808081 0x3b808081 0x3b808081
      f32x4.mul
      f32x4.mul
      f32x4.add
      local.set 19
      local.get 20
      local.get 21
      local.get 16
      i32.const 8
      i32x4.shr_u
      v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
      v128.and
      f32x4.convert_i32x4_u
      v128.const i32x4 0x3b808081 0x3b808081 0x3b808081 0x3b808081
      f32x4.mul
      f32x4.mul
      f32x4.add
      local.get 22
      local.get 17
      i32.const 8
      i32x4.shr_u
      v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
      v128.and
      f32x4.convert_i32x4_u
      v128.const i32x4 0x3b808081 0x3b808081 0x3b808081 0x3b808081
      f32x4.mul
      f32x4.mul
      f32x4.add
      local.get 23
      local.get 18
      i32.const 8
      i32x4.shr_u
      v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
      v128.and
      f32x4.convert_i32x4_u
      v128.const i32x4 0x3b808081 0x3b808081 0x3b808081 0x3b808081
      f32x4.mul
      f32x4.mul
      f32x4.add
      local.get 24
      local.get 15
      i32.const 8
      i32x4.shr_u
      v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
      v128.and
      f32x4.convert_i32x4_u
      v128.const i32x4 0x3b808081 0x3b808081 0x3b808081 0x3b808081
      f32x4.mul
      f32x4.mul
      f32x4.add
      local.set 20
      local.get 4
      v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
      f32x4.add
      local.set 4
      local.get 14
      i32.const 1
      i32.add
      local.tee 14
      i32.const 4
      i32.ne
      br_if 0 (;@1;)
    end
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 5
    local.get 20
    local.get 19
    local.get 6
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7)
    local.get 13
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 7123
  ;; Initial table slot: 404
  (func $fn_7123 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    f32x4.neg
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7124
  ;; Public source: skia::textlayout::CanvasParagraphPainter::restore() | modules/skparagraph/src/ParagraphPainterImpl.cpp | match: exact
  ;; Initial table slot: 6026
  (func $fn_7124 (type 0) (param i32)
    local.get 0
    i32.load offset=4
    call $fn_908)
  ;; Function 7125
  ;; Public source: skia::textlayout::CanvasParagraphPainter::save() | modules/skparagraph/src/ParagraphPainterImpl.cpp | match: exact
  ;; Initial table slot: 6025
  (func $fn_7125 (type 0) (param i32)
    local.get 0
    i32.load offset=4
    local.tee 0
    local.get 0
    i32.load offset=2620
    i32.const 1
    i32.add
    i32.store offset=2620
    local.get 0
    i32.load offset=2596
    local.tee 0
    local.get 0
    i32.load offset=76
    i32.const 1
    i32.add
    i32.store offset=76)
  ;; Function 7126
  ;; Public source: skia::textlayout::CanvasParagraphPainter::translate(float, float) | modules/skparagraph/src/ParagraphPainterImpl.cpp | match: exact
  ;; Initial table slot: 6024
  (func $fn_7126 (type 31) (param i32 f32 f32)
    local.get 0
    i32.load offset=4
    local.get 1
    local.get 2
    call $fn_783)
  ;; Function 7127
  ;; Public source: skia::textlayout::CanvasParagraphPainter::clipRect(SkRect const&) | modules/skparagraph/src/ParagraphPainterImpl.cpp | match: exact
  ;; Initial table slot: 6023
  (func $fn_7127 (type 2) (param i32 i32)
    local.get 0
    i32.load offset=4
    local.get 1
    i32.const 1
    i32.const 0
    call $fn_1342)
  ;; Function 7128
  ;; Public source: skia::textlayout::CanvasParagraphPainter::drawLine(float, float, float, float, skia::textlayout::ParagraphPainter::DecorationStyle const&) | modules/skparagraph/src/ParagraphPainterImpl.cpp | match: exact
  ;; Initial table slot: 6022
  (func $fn_7128 (type 69) (param i32 f32 f32 f32 f32 i32)
    local.get 0
    i32.load offset=4
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    i32.const 20
    i32.add
    call $canvas_dispatch_line_5131)
  ;; Function 7129
  ;; Public source: skia::textlayout::CanvasParagraphPainter::drawPath(SkPath const&, skia::textlayout::ParagraphPainter::DecorationStyle const&) | modules/skparagraph/src/ParagraphPainterImpl.cpp | match: exact
  ;; Initial table slot: 6021
  (func $fn_7129 (type 4) (param i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 0
    local.get 1
    local.get 2
    i32.const 20
    i32.add
    local.get 0
    i32.load
    i32.load offset=116
    call_indirect (type 4))
  ;; Function 7130
  ;; Public source: skia::textlayout::CanvasParagraphPainter::drawFilledRect(SkRect const&, skia::textlayout::ParagraphPainter::DecorationStyle const&) | modules/skparagraph/src/ParagraphPainterImpl.cpp | match: exact
  ;; Initial table slot: 6020
  (func $fn_7130 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 3
    global.set 0
    local.get 3
    i32.const 12
    i32.add
    local.get 2
    i32.const 20
    i32.add
    call $fn_286
    local.tee 2
    local.get 2
    i32.load offset=48
    i32.const -193
    i32.and
    i32.store offset=48
    local.get 0
    i32.load offset=4
    local.get 1
    local.get 2
    call $canvas_sort_rect_and_dispatch_559
    local.get 2
    call $fn_249
    drop
    local.get 3
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 7131
  ;; Public source: skia::textlayout::CanvasParagraphPainter::drawRect(SkRect const&, std::__2::variant<SkPaint, int> const&) | modules/skparagraph/src/ParagraphPainterImpl.cpp | match: exact
  ;; Initial table slot: 6019
  (func $fn_7131 (type 4) (param i32 i32 i32)
    local.get 2
    i32.load8_u offset=52
    if  ;; label = @1
      call $fn_237
      unreachable
    end
    local.get 0
    i32.load offset=4
    local.get 1
    local.get 2
    call $canvas_sort_rect_and_dispatch_559)
  ;; Function 7132
  ;; Public source: skia::textlayout::CanvasParagraphPainter::drawTextShadow(sk_sp<SkTextBlob> const&, float, float, unsigned int, float) | modules/skparagraph/src/ParagraphPainterImpl.cpp | match: likely
  ;; Initial table slot: 6018
  (func $fn_7132 (type 153) (param i32 i32 f32 f32 i32 f32)
    (local i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 6
    global.set 0
    local.get 6
    i32.const 12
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
    local.get 7
    local.get 4
    call $via_paint_set_color_int_625
    block  ;; label = @1
      local.get 5
      f32.const 0x0p+0 (;=0;)
      f32.eq
      br_if 0 (;@1;)
      local.get 6
      i32.const 8
      i32.add
      i32.const 0
      local.get 5
      i32.const 0
      call $via_mask_filter_make_blur_1742
      local.get 6
      i32.load offset=8
      local.tee 4
      if  ;; label = @2
        local.get 4
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 6
      local.get 4
      i32.store offset=4
      local.get 7
      local.get 6
      i32.const 4
      i32.add
      call $fn_602
      block  ;; label = @2
        local.get 6
        i32.load offset=4
        local.tee 4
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
      local.get 6
      i32.load offset=8
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 4
      local.get 4
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=4
    local.get 1
    i32.load
    local.get 2
    local.get 3
    local.get 7
    call $fn_2018
    local.get 7
    call $fn_249
    drop
    local.get 6
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 7133
  ;; Public source: skia::textlayout::CanvasParagraphPainter::drawTextBlob(sk_sp<SkTextBlob> const&, float, float, std::__2::variant<SkPaint, int> const&) | modules/skparagraph/src/ParagraphPainterImpl.cpp | match: exact
  ;; Initial table slot: 6017
  (func $fn_7133 (type 50) (param i32 i32 f32 f32 i32)
    local.get 4
    i32.load8_u offset=52
    if  ;; label = @1
      call $fn_237
      unreachable
    end
    local.get 0
    i32.load offset=4
    local.get 1
    i32.load
    local.get 2
    local.get 3
    local.get 4
    call $fn_2018)
  ;; Function 7134
  ;; Initial table slot: 403
  (func $fn_7134 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 0
    i32.load offset=4
    local.tee 1
    v128.load32_splat
    local.get 5
    local.get 1
    v128.load32_splat offset=4
    f32x4.mul
    f32x4.floor
    f32x4.mul
    f32x4.sub
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7135
  ;; Initial table slot: 402
  (func $fn_7135 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 0
    i32.load offset=4
    local.tee 1
    v128.load32_splat offset=8
    local.get 1
    v128.load32_splat offset=4
    local.tee 4
    local.get 5
    local.get 1
    v128.load32_splat
    local.tee 12
    local.get 5
    local.get 4
    f32x4.mul
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    f32x4.mul
    f32x4.floor
    local.tee 4
    local.get 4
    f32x4.add
    f32x4.mul
    f32x4.sub
    local.tee 4
    f32x4.mul
    f32x4.floor
    local.tee 5
    i32x4.trunc_sat_f32x4_s
    i32x4.mul
    local.get 4
    local.get 4
    local.get 12
    f32x4.sub
    local.get 5
    local.get 5
    f32x4.add
    f32x4.mul
    f32x4.sub
    i32x4.add
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7136
  ;; Initial table slot: 6013
  (func $fn_7136 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    i32.load offset=56
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 2
    local.get 4
    i32.store offset=76
    local.get 2
    i32.const -64
    i32.sub
    local.get 2
    i32.load offset=76
    i32.load offset=4
    local.tee 4
    i32.const -64
    i32.sub
    i64.load align=4
    i64.store
    local.get 2
    local.get 4
    v128.load offset=48 align=4
    v128.store offset=48 align=8
    local.get 2
    local.get 4
    v128.load offset=32 align=4
    v128.store offset=32 align=8
    local.get 2
    i32.const 32
    i32.add
    i32.const 0
    local.get 3
    i32.load
    i32.sub
    f32.convert_i32_s
    i32.const 0
    local.get 3
    i32.load offset=4
    i32.sub
    f32.convert_i32_s
    call $fn_397
    local.get 1
    i32.load offset=12
    i32.const 16
    i32.eq
    local.set 6
    local.get 4
    i32.load offset=28
    local.tee 5
    if  ;; label = @1
      local.get 5
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 2
    local.get 5
    i32.store offset=28
    local.get 3
    i32.load
    local.set 5
    local.get 3
    i32.load offset=8
    local.set 7
    local.get 2
    local.get 3
    i32.load offset=12
    local.get 3
    i32.load offset=4
    i32.sub
    i32.store offset=24
    local.get 2
    local.get 7
    local.get 5
    i32.sub
    i32.store offset=20
    local.get 4
    i32.load8_u offset=124
    local.set 3
    local.get 2
    i32.const 16
    i32.add
    local.set 5
    local.get 1
    i32.load offset=8
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 5
    local.get 1
    i32.store
    local.get 2
    local.get 4
    v128.load offset=128 align=4
    v128.store align=8
    local.get 0
    local.get 2
    i32.const 28
    i32.add
    local.get 2
    i32.const 20
    i32.add
    local.get 2
    i32.const 32
    i32.add
    local.get 4
    i32.const 72
    i32.add
    i32.const 0
    local.get 3
    select
    local.get 6
    local.get 5
    local.get 2
    call $via_images_deferred_from_picture_4378
    block  ;; label = @1
      local.get 2
      i32.load offset=16
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      call $free
    end
    block  ;; label = @1
      local.get 2
      i32.load offset=28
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
    block  ;; label = @1
      local.get 2
      i32.load offset=76
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const 8
      i32.add
      call $fn_339
      drop
      local.get 0
      i32.load offset=4
      local.set 1
      local.get 0
      i32.const 0
      i32.store offset=4
      local.get 1
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 0
      call $free
    end
    local.get 2
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 7137
  ;; Initial table slot: 6010
  (func $fn_7137 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1830816
    i32.store
    local.get 0
    i32.load8_u offset=124
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 0
      i32.const 72
      i32.add
      call $fn_249
      drop
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=28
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
    i32.const 943316
    i32.store
    local.get 0
    i32.const 4
    i32.add
    call $fn_211
    drop
    local.get 0
    call $free)
  ;; Function 7138
  ;; Initial table slot: 401
  (func $fn_7138 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 0
    i32.load offset=4
    local.tee 1
    v128.load32_splat
    local.get 4
    local.get 1
    v128.load32_splat offset=4
    f32x4.mul
    f32x4.floor
    f32x4.mul
    f32x4.sub
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7139
  ;; Initial table slot: 6009
  (func $fn_7139 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1830816
    i32.store
    local.get 0
    i32.load8_u offset=124
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 0
      i32.const 72
      i32.add
      call $fn_249
      drop
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=28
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
    i32.const 943316
    i32.store
    local.get 0
    i32.const 4
    i32.add
    call $fn_211
    drop
    local.get 0)
  ;; Function 7140
  ;; Initial table slot: 6011
  (func $fn_7140 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64 v128)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 2
    local.set 5
    local.get 0
    i32.const 128
    i32.add
    local.set 8
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=12
        local.tee 6
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=16
        local.tee 7
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 6
        i32.const 536870911
        i32.gt_u
        br_if 0 (;@2;)
        local.get 7
        i32.const 536870911
        i32.gt_u
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=4
        local.tee 7
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=8
        i32.eqz
        br_if 0 (;@2;)
        i32.const 1
        local.get 3
        i32.const -1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.get 7
        i32.const 30
        i32.ge_u
        if  ;; label = @3
          unreachable
        end
        local.get 3
        i64.extend_i32_u
        local.tee 11
        local.get 7
        i32.const 2
        i32.shl
        i32.const 129996
        i32.add
        i64.load32_s
        local.get 6
        i64.extend_i32_u
        i64.mul
        i64.lt_u
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=4
        local.tee 6
        i32.const 30
        i32.ge_u
        if  ;; label = @3
          unreachable
        end
        local.get 3
        local.get 3
        i32.const -1
        local.get 6
        i32.const 2
        i32.shl
        i32.const 129760
        i32.add
        i32.load
        i32.shl
        i32.and
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        i64.load32_s offset=16
        local.get 11
        i64.mul
        i64.const 2147483648
        i64.lt_u
        local.set 9
      end
      local.get 9
    end
    if  ;; label = @1
      block (result i32)  ;; label = @2
        local.get 2
        i32.const 0
        i32.store offset=8
        local.get 2
        i64.const 0
        i64.store align=4
        local.get 2
        i64.const 0
        i64.store offset=16 align=4
        local.get 2
        i32.const 0
        i32.store offset=12
        local.get 2
        i64.const 0
        i64.store offset=24 align=4
        i32.const 0
        local.get 2
        local.get 1
        local.get 5
        local.get 3
        i32.const 0
        i32.const 0
        call $fn_714
        i32.eqz
        br_if 0 (;@2;)
        drop
        i32.const 2692
        call $allocate_or_abort_207
        local.set 1
        local.get 8
        if  ;; label = @3
          global.get 0
          i32.const 16
          i32.sub
          local.tee 3
          global.set 0
          local.get 1
          i32.const 942264
          i32.store
          local.get 1
          i32.const 2564
          i32.add
          i32.const 80
          local.get 1
          i32.const 4
          i32.add
          i32.const 2560
          i32.const 1
          call $fn_1799
          drop
          local.get 1
          i32.const 0
          i32.store offset=2600
          local.get 8
          v128.load align=4
          local.set 12
          local.get 1
          i32.const 0
          i32.store offset=2624
          local.get 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=2632 align=4
          local.get 1
          i32.const -1
          i32.store offset=2648
          local.get 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=2652 align=4
          local.get 1
          local.get 1
          i32.const 2668
          i32.add
          i32.store offset=2676
          local.get 1
          i32.const 0
          i32.store offset=2688
          local.get 1
          i64.const 17179869184
          i64.store offset=2680 align=4
          local.get 1
          local.get 12
          v128.store offset=2604 align=4
          local.get 3
          i32.const 1264
          call $allocate_or_abort_207
          local.get 2
          local.get 1
          i32.const 2604
          i32.add
          call $fn_5223
          i32.store offset=12
          local.get 1
          local.get 3
          i32.const 12
          i32.add
          call $fn_2023
          block  ;; label = @4
            local.get 3
            i32.load offset=12
            local.tee 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 5
            local.get 5
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 3
          i32.const 16
          i32.add
          global.set 0
          local.get 1
          br 1 (;@2;)
        end
        local.get 1
        local.get 2
        call $fn_2107
      end
      local.set 10
      local.get 2
      call $fn_246
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0
    local.get 10
    local.tee 1
    if  ;; label = @1
      local.get 4
      i32.const 0
      call $fn_537
      local.get 1
      local.get 4
      i32.const 1
      call $fn_907
      local.get 1
      local.get 0
      i32.load offset=28
      local.get 0
      i32.const 32
      i32.add
      local.get 0
      i32.const 72
      i32.add
      i32.const 0
      local.get 0
      i32.load8_u offset=124
      select
      call $fn_1112
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 1
    i32.const 0
    i32.ne)
  ;; Function 7141
  ;; Initial table slot: 6004
  (func $fn_7141 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.const 1830772
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=32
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
      i32.load offset=4
      local.tee 2
      if  ;; label = @2
        local.get 1
        i32.load offset=12
        local.get 1
        i32.load offset=8
        local.get 2
        call_indirect (type 2)
      end
      local.get 1
      call $free
    end
    local.get 0
    i32.load offset=28
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=28
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.const 943316
    i32.store
    local.get 0
    i32.const 4
    i32.add
    call $fn_211
    drop
    local.get 0
    call $free)
  ;; Function 7142
  ;; Initial table slot: 6003
  (func $fn_7142 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 1830772
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=32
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
      i32.load offset=4
      local.tee 2
      if  ;; label = @2
        local.get 1
        i32.load offset=12
        local.get 1
        i32.load offset=8
        local.get 2
        call_indirect (type 2)
      end
      local.get 1
      call $free
    end
    local.get 0
    i32.load offset=28
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=28
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.const 943316
    i32.store
    local.get 0
    i32.const 4
    i32.add
    call $fn_211
    drop
    local.get 0)
  ;; Function 7143
  ;; Initial table slot: 6008
  (func $fn_7143 (type 3) (param i32 i32) (result i32)
    (local i32 i64)
    local.get 0
    i32.load offset=28
    local.set 0
    i32.const 6
    local.set 2
    block  ;; label = @1
      local.get 1
      i64.load offset=116 align=4
      local.tee 3
      i32.wrap_i64
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 3
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=152
      local.get 0
      i32.const 1
      i32.store8 offset=152
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store8 offset=1180
        local.get 0
        i32.const -1
        i32.store offset=1172
        i32.const 7
        local.set 2
        local.get 0
        local.get 0
        i32.load
        i32.load offset=48
        call_indirect (type 1)
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 1
      local.get 0
      i32.load
      i32.load offset=40
      call_indirect (type 3)
      local.set 2
    end
    local.get 2
    i32.const 3
    i32.lt_u)
  ;; Function 7144
  ;; Initial table slot: 6007
  (func $fn_7144 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=28
    local.set 0
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      local.get 2
      local.get 0
      i32.load
      i32.load offset=36
      call_indirect (type 5)
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 1
      call $fn_5101
      local.set 3
    end
    local.get 3)
  ;; Function 7145
  ;; Initial table slot: 6006
  (func $fn_7145 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    local.get 0
    local.set 4
    global.get 0
    i32.const 112
    i32.sub
    local.tee 9
    global.set 0
    local.get 9
    local.get 3
    i32.store offset=16
    local.get 9
    local.get 2
    i32.store offset=12
    local.get 9
    i32.const 20
    i32.add
    local.set 2
    local.get 1
    i32.load
    local.tee 0
    if  ;; label = @1
      local.get 0
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 2
    local.get 0
    i32.store
    local.get 2
    local.get 1
    i64.load offset=4 align=4
    i64.store offset=4 align=4
    local.get 2
    local.get 9
    local.get 1
    i64.load offset=12 align=4
    i64.store offset=32 align=4
    local.get 4
    i32.load offset=28
    i32.load offset=156
    local.set 0
    local.get 9
    i32.const 80
    i32.add
    local.tee 11
    i64.const 0
    i64.store align=4
    local.get 11
    i64.const 0
    i64.store offset=12 align=4
    local.get 11
    i32.const 0
    i32.store offset=8
    local.get 11
    i64.const 0
    i64.store offset=20 align=4
    local.get 11
    i32.const 0
    i32.store offset=28
    local.get 9
    i32.const 12
    i32.add
    local.set 1
    block (result i32)  ;; label = @1
      local.get 0
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 2
        i32.load
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 9
        i32.const 60
        i32.add
        local.tee 7
        local.get 1
        i32.store
        local.get 7
        local.get 2
        i64.load offset=4 align=4
        i64.store offset=4 align=4
        local.get 7
        local.get 9
        i64.load offset=32 align=4
        i64.store offset=12 align=4
        local.get 0
        i32.const 5
        i32.ge_s
        if  ;; label = @3
          local.get 9
          i32.const 40
          i32.add
          local.tee 1
          local.get 7
          call $via_images_deferred_from_encoded_data_4386
          local.get 7
          local.get 1
          call $fn_390
          local.get 7
          local.get 9
          i64.load offset=52 align=4
          i64.store offset=12 align=4
          local.get 1
          call $fn_211
          drop
        end
        local.get 11
        local.get 7
        call $fn_2110
        local.set 1
        local.get 7
        call $fn_211
        drop
        i32.const 0
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
        drop
        local.get 11
        i32.const 8
        i32.add
        local.set 2
        local.get 11
        local.set 1
      end
      i32.const 0
      local.get 4
      i32.load offset=28
      local.get 2
      local.get 1
      i32.load
      local.get 1
      i32.load offset=4
      i32.const 0
      call $fn_3009
      i32.const 2
      i32.gt_u
      br_if 0 (;@1;)
      drop
      i32.const 1
      local.get 9
      i32.const 12
      i32.add
      local.tee 2
      local.get 1
      i32.eq
      br_if 0 (;@1;)
      drop
      global.get 0
      i32.const 176
      i32.sub
      local.tee 5
      global.set 0
      block  ;; label = @2
        local.get 1
        i32.load offset=12
        local.get 2
        i32.load offset=12
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=24
        local.tee 13
        local.get 1
        i32.load offset=20
        local.tee 10
        local.get 0
        i32.const 4
        i32.gt_s
        local.tee 4
        select
        local.tee 7
        local.get 2
        i32.load offset=20
        i32.ne
        br_if 0 (;@2;)
        local.get 10
        local.get 13
        local.get 4
        select
        local.tee 4
        local.get 2
        i32.load offset=24
        i32.ne
        br_if 0 (;@2;)
        i32.const 1
        local.set 8
        local.get 7
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load
        local.tee 10
        local.get 1
        i32.load
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.const 1
          i32.eq
          local.set 8
          br 1 (;@2;)
        end
        local.get 2
        i32.load offset=4
        local.set 8
        block  ;; label = @3
          local.get 2
          i32.const 8
          i32.add
          local.tee 12
          i32.load offset=12
          local.tee 7
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 12
          i32.load offset=16
          local.tee 4
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 7
          i32.const 536870911
          i32.gt_u
          br_if 0 (;@3;)
          local.get 4
          i32.const 536870911
          i32.gt_u
          br_if 0 (;@3;)
          local.get 12
          i32.load offset=4
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 12
          i32.load offset=8
          i32.eqz
          br_if 0 (;@3;)
          local.get 8
          i32.const -1
          i32.ne
          if  ;; label = @4
            local.get 4
            i32.const 30
            i32.ge_u
            if  ;; label = @5
              unreachable
            end
            local.get 8
            i64.extend_i32_u
            local.tee 14
            local.get 4
            i32.const 2
            i32.shl
            i32.const 129996
            i32.add
            i64.load32_s
            local.get 7
            i64.extend_i32_u
            i64.mul
            i64.lt_u
            br_if 1 (;@3;)
            local.get 12
            i32.load offset=4
            local.tee 4
            i32.const 30
            i32.ge_u
            if  ;; label = @5
              unreachable
            end
            i32.const -1
            local.get 4
            i32.const 2
            i32.shl
            i32.const 129760
            i32.add
            i32.load
            i32.shl
            local.get 8
            i32.and
            local.get 8
            i32.ne
            br_if 1 (;@3;)
            local.get 12
            i64.load32_s offset=16
            local.get 14
            i64.mul
            i64.const 2147483647
            i64.gt_u
            br_if 1 (;@3;)
          end
          local.get 10
          i32.eqz
          br_if 0 (;@3;)
          i32.const 92
          call $allocate_or_abort_207
          local.set 6
          call $fn_1811
          local.set 7
          global.get 0
          i32.const 16
          i32.sub
          local.tee 13
          global.set 0
          local.get 13
          i32.const 0
          i32.store offset=12
          local.get 6
          i32.const 1
          i32.store offset=4
          local.get 6
          i32.const 939308
          i32.store
          local.get 6
          i64.const 1056964608
          i64.store offset=16 align=4
          local.get 6
          i64.const 0
          i64.store offset=8 align=4
          local.get 6
          local.get 12
          i32.load offset=12
          i32.store offset=24
          local.get 12
          i32.load offset=16
          local.set 4
          local.get 6
          i32.const 0
          i32.store offset=32
          local.get 6
          local.get 4
          i32.store offset=28
          local.get 6
          i32.const 0
          i32.store offset=44
          local.get 6
          i64.const 0
          i64.store offset=36 align=4
          local.get 6
          i32.const 939204
          i32.store
          local.get 13
          i32.load offset=12
          local.set 4
          local.get 13
          i32.const 0
          i32.store offset=12
          local.get 6
          local.get 4
          i32.store offset=48
          block  ;; label = @4
            local.get 13
            i32.load offset=12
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
          local.get 6
          i32.const 939072
          i32.store
          local.get 6
          i32.const 52
          i32.add
          local.tee 4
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
          local.get 6
          local.get 7
          i32.store offset=84
          local.get 4
          local.get 12
          local.get 10
          local.get 8
          i32.const 0
          i32.const 0
          call $fn_714
          drop
          local.get 4
          i32.load
          local.tee 8
          if  ;; label = @4
            local.get 8
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 6
          i32.load offset=48
          local.set 4
          local.get 6
          local.get 8
          i32.store offset=48
          local.get 4
          if  ;; label = @4
            local.get 4
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 4
              local.get 4
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 6
            i32.load offset=48
            local.set 8
          end
          local.get 8
          if  ;; label = @4
            local.get 8
            i64.const 0
            i64.store offset=24 align=4
            local.get 8
            i32.const 1
            i32.store8 offset=20
          end
          local.get 6
          i32.const 0
          i32.store8 offset=88
          local.get 13
          i32.const 16
          i32.add
          global.set 0
        end
        local.get 5
        local.get 6
        i32.store offset=172
        block  ;; label = @3
          local.get 5
          i32.load offset=172
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.const 140
          i32.add
          local.tee 10
          i32.const 0
          i32.store offset=8
          local.get 10
          i64.const 0
          i64.store align=4
          local.get 10
          i64.const 0
          i64.store offset=16 align=4
          local.get 10
          i32.const 0
          i32.store offset=12
          local.get 10
          i64.const 0
          i64.store offset=24 align=4
          local.get 10
          local.get 1
          call $fn_3284
          local.get 2
          i32.load offset=24
          local.set 7
          local.get 2
          i32.load offset=20
          local.set 1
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
                              i32.const 1
                              i32.sub
                              br_table 8 (;@5;) 0 (;@13;) 1 (;@12;) 2 (;@11;) 3 (;@10;) 4 (;@9;) 5 (;@8;) 6 (;@7;) 7 (;@6;)
                            end
                            local.get 5
                            i32.const 128
                            i32.store offset=132
                            local.get 5
                            i64.const 4575657221408423936
                            i64.store offset=124 align=4
                            local.get 5
                            v128.const i32x4 0x00000000 0x3f800000 0x00000000 0x00000000
                            v128.store offset=108 align=4
                            local.get 5
                            i64.const 3212836864
                            i64.store offset=96
                            local.get 5
                            local.get 1
                            f32.convert_i32_s
                            f32.store offset=104
                            br 8 (;@4;)
                          end
                          local.get 5
                          i64.const 550821167104
                          i64.store offset=128
                          local.get 5
                          i64.const 0
                          i64.store offset=120
                          local.get 5
                          i64.const -4647714815446351872
                          i64.store offset=108 align=4
                          local.get 5
                          i64.const 3212836864
                          i64.store offset=96
                          local.get 5
                          local.get 7
                          f32.convert_i32_s
                          f32.store offset=116
                          local.get 5
                          local.get 1
                          f32.convert_i32_s
                          f32.store offset=104
                          br 7 (;@4;)
                        end
                        local.get 5
                        i64.const 550821167104
                        i64.store offset=128
                        local.get 5
                        i64.const 0
                        i64.store offset=120
                        local.get 5
                        i32.const -1082130432
                        i32.store offset=112
                        local.get 5
                        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                        v128.store offset=96
                        local.get 5
                        local.get 7
                        f32.convert_i32_s
                        f32.store offset=116
                        br 6 (;@4;)
                      end
                      local.get 5
                      v128.const i32x4 0x00000000 0x3f800000 0x00000000 0x3f800000
                      v128.store offset=96
                      local.get 5
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      v128.store offset=112
                      local.get 5
                      i64.const 550821167104
                      i64.store offset=128
                      br 5 (;@4;)
                    end
                    local.get 5
                    i32.const 1065353216
                    i32.store offset=108
                    local.get 5
                    i64.const -4647714815446351872
                    i64.store offset=96
                    local.get 5
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    v128.store offset=112
                    local.get 5
                    i64.const 550821167104
                    i64.store offset=128
                    local.get 5
                    local.get 1
                    f32.convert_i32_s
                    f32.store offset=104
                    br 4 (;@4;)
                  end
                  local.get 5
                  i64.const 550821167104
                  i64.store offset=128
                  local.get 5
                  i64.const 0
                  i64.store offset=120
                  local.get 5
                  i64.const 3212836864
                  i64.store offset=108 align=4
                  local.get 5
                  i64.const -4647714815446351872
                  i64.store offset=96
                  local.get 5
                  local.get 7
                  f32.convert_i32_s
                  f32.store offset=116
                  local.get 5
                  local.get 1
                  f32.convert_i32_s
                  f32.store offset=104
                  br 3 (;@4;)
                end
                local.get 5
                i64.const 550821167104
                i64.store offset=128
                local.get 5
                i64.const 0
                i64.store offset=120
                local.get 5
                i32.const 0
                i32.store offset=112
                local.get 5
                v128.const i32x4 0x00000000 0x3f800000 0x00000000 0xbf800000
                v128.store offset=96
                local.get 5
                local.get 7
                f32.convert_i32_s
                f32.store offset=116
                br 2 (;@4;)
              end
              local.get 5
              i32.const 43
              i32.store offset=4
              local.get 5
              i32.const 56711
              i32.store
              i32.const 122075
              local.get 5
              call $fn_231
              unreachable
            end
            local.get 5
            i32.const 908668
            i64.load align=4
            i64.store offset=128
            local.get 5
            i32.const 908652
            v128.load align=4
            v128.store offset=112
            local.get 5
            i32.const 908636
            v128.load align=4
            v128.store offset=96
          end
          local.get 5
          i32.const 44
          i32.add
          local.tee 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=4
          local.get 1
          i32.const 0
          i32.store offset=48
          local.get 1
          i64.const 4647714815446351872
          i64.store offset=40 align=4
          local.get 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=16 align=4
          local.get 1
          i64.const 4575657221408423936
          i64.store offset=32 align=4
          local.get 1
          i32.const 1
          call $fn_519
          local.get 5
          i32.load offset=172
          call $via_surface_get_canvas_860
          local.get 5
          i32.const 96
          i32.add
          call $canvas_concat_matrix_469
          local.get 5
          i32.load offset=172
          call $via_surface_get_canvas_860
          local.get 5
          i32.const 40
          i32.add
          local.get 10
          call $fn_873
          local.get 5
          i64.const 0
          i64.store offset=32
          local.get 5
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=16 align=8
          local.get 5
          i32.load offset=40
          f32.const 0x0p+0 (;=0;)
          f32.const 0x0p+0 (;=0;)
          local.get 5
          i32.const 16
          i32.add
          local.get 1
          call $fn_624
          block  ;; label = @4
            local.get 5
            i32.load offset=40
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
          local.get 1
          call $fn_249
          drop
          local.get 10
          call $fn_246
          local.get 5
          i32.load offset=172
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
        local.get 4
        i32.const 0
        i32.ne
        local.set 8
      end
      local.get 5
      i32.const 176
      i32.add
      global.set 0
      local.get 8
    end
    local.set 0
    local.get 11
    call $fn_790
    call $fn_211
    drop
    local.get 9
    i32.const 112
    i32.add
    global.set 0
    local.get 0)
  ;; Function 7146
  ;; Initial table slot: 6005
  (func $fn_7146 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=32
      local.tee 2
      i32.eqz
      if  ;; label = @2
        local.get 4
        i32.const 12
        i32.add
        local.get 1
        i32.load offset=28
        local.tee 2
        local.get 2
        i32.load
        i32.load offset=116
        call_indirect (type 2)
        local.get 4
        i32.load offset=12
        local.set 2
        local.get 4
        i32.const 0
        i32.store offset=12
        local.get 1
        i32.load offset=32
        local.set 3
        local.get 1
        local.get 2
        i32.store offset=32
        local.get 3
        if  ;; label = @3
          local.get 3
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 3
            i32.load offset=4
            local.tee 2
            if  ;; label = @5
              local.get 3
              i32.load offset=12
              local.get 3
              i32.load offset=8
              local.get 2
              call_indirect (type 2)
            end
            local.get 3
            call $free
          end
          block  ;; label = @4
            local.get 4
            i32.load offset=12
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 3
            i32.load offset=4
            local.tee 2
            if  ;; label = @5
              local.get 3
              i32.load offset=12
              local.get 3
              i32.load offset=8
              local.get 2
              call_indirect (type 2)
            end
            local.get 3
            call $free
          end
          local.get 1
          i32.load offset=32
          local.set 2
        end
        local.get 2
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 2
      i32.const 1
      i32.atomic.rmw.add
      drop
      local.get 2
      local.set 5
    end
    local.get 0
    local.get 5
    i32.store
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 7147
  ;; Public source: SkCodec::onStartIncrementalDecode(SkImageInfo const&, void*, unsigned long, SkCodec::Options const&) | src/codec/SkBmpBaseCodec.cpp (shared by several files) | match: exact
  ;; Initial table slot: 5442
  (func $fn_7147 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    i32.const 9)
  ;; Function 7148
  ;; Initial table slot: 400
  (func $fn_7148 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 1
    v128.load32_splat offset=8
    local.get 1
    v128.load32_splat offset=4
    local.tee 12
    local.get 4
    local.get 1
    v128.load32_splat
    local.tee 13
    local.get 4
    local.get 12
    f32x4.mul
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    f32x4.mul
    f32x4.floor
    local.tee 4
    local.get 4
    f32x4.add
    f32x4.mul
    f32x4.sub
    local.tee 4
    f32x4.mul
    f32x4.floor
    local.tee 12
    i32x4.trunc_sat_f32x4_s
    i32x4.mul
    local.get 4
    local.get 4
    local.get 13
    f32x4.sub
    local.get 12
    local.get 12
    f32x4.add
    f32x4.mul
    f32x4.sub
    i32x4.add
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7149
  ;; Public source: SkCodec::onStartScanlineDecode(SkImageInfo const&, SkCodec::Options const&) | src/codec/SkCodec.cpp (shared by several files) | match: exact
  ;; Initial table slot: 5440
  (func $fn_7149 (type 5) (param i32 i32 i32) (result i32)
    i32.const 9)
  ;; Function 7150
  ;; Public source: SkCodec::onGetScaledDimensions(float) const | src/codec/SkBmpBaseCodec.cpp (shared by several files) | match: exact
  ;; Initial table slot: 5424
  (func $fn_7150 (type 34) (param i32 i32 f32)
    local.get 0
    local.get 1
    i32.load offset=4
    i32.store
    local.get 0
    local.get 1
    i32.load offset=8
    i32.store offset=4)
  ;; Function 7151
  ;; Initial table slot: 5447
  (func $fn_7151 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=148
      local.tee 3
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 2
      i32.const 12
      i32.add
      local.get 3
      local.get 3
      i32.load
      i32.load offset=52
      call_indirect (type 2)
      local.get 2
      i32.load offset=12
      local.tee 3
      if  ;; label = @2
        local.get 0
        local.get 3
        i32.store
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      i32.load offset=148
      local.tee 0
      local.get 0
      i32.load
      i32.load offset=56
      call_indirect (type 1)
      local.tee 0
      local.get 0
      i32.load
      i32.load offset=40
      call_indirect (type 1)
      if (result i32)  ;; label = @2
        local.get 2
        i32.const 8
        i32.add
        local.get 0
        local.get 0
        local.get 0
        i32.load
        i32.load offset=44
        call_indirect (type 1)
        call $fn_3336
        local.get 2
        i32.load offset=8
      else
        i32.const 0
      end
      i32.store
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
      local.get 2
      i32.load offset=12
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.tee 1
      if  ;; label = @2
        local.get 0
        i32.load offset=12
        local.get 0
        i32.load offset=8
        local.get 1
        call_indirect (type 2)
      end
      local.get 0
      call $free
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 7152
  ;; Public source: SkCodec::onOutputScanline(int) const | src/codec/SkCodec.cpp | match: exact
  ;; Initial table slot: 5432
  (func $fn_7152 (type 3) (param i32 i32) (result i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          i32.load offset=52
          call_indirect (type 1)
          br_table 2 (;@1;) 0 (;@3;) 1 (;@2;)
        end
        local.get 0
        i32.load offset=8
        local.get 1
        i32.const -1
        i32.xor
        i32.add
        return
      end
      i32.const 0
      local.set 1
    end
    local.get 1)
  ;; Function 7153
  ;; Public source: SkCodec::allocateFromBudget(unsigned long) | src/codec/SkCodec.cpp | match: exact
  ;; Initial table slot: 5802
  (func $fn_7153 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 1
    local.get 0
    i32.load offset=1176
    local.tee 2
    i32.le_u
    if  ;; label = @1
      local.get 0
      local.get 2
      local.get 1
      i32.sub
      i32.store offset=1176
    end
    local.get 1
    local.get 2
    i32.le_u)
  ;; Function 7154
  ;; Public source: portable::gauss_a_to_rgba(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 399
  (func $fn_7154 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 7
    local.get 7
    local.get 7
    local.get 7
    v128.const i32x4 0xc011102d 0xc011102d 0xc011102d 0xc011102d
    f32x4.mul
    v128.const i32x4 0x40397812 0x40397812 0x40397812 0x40397812
    f32x4.add
    f32x4.mul
    v128.const i32x4 0x3e5a9420 0x3e5a9420 0x3e5a9420 0x3e5a9420
    f32x4.add
    f32x4.mul
    v128.const i32x4 0x3e1e9d04 0x3e1e9d04 0x3e1e9d04 0x3e1e9d04
    f32x4.add
    f32x4.mul
    v128.const i32x4 0x39a11800 0x39a11800 0x39a11800 0x39a11800
    f32x4.add
    local.tee 4
    local.get 4
    local.get 4
    local.get 4
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7155
  ;; Public source: SkCodec::rewindStream() | src/codec/SkCodec.cpp | match: exact
  ;; Initial table slot: 5430
  (func $fn_7155 (type 1) (param i32) (result i32)
    block (result i32)  ;; label = @1
      local.get 0
      i32.load offset=148
      local.tee 0
      if  ;; label = @2
        i32.const 0
        local.get 0
        local.get 0
        i32.load
        i32.load offset=20
        call_indirect (type 1)
        i32.eqz
        br_if 1 (;@1;)
        drop
      end
      i32.const 1
    end)
  ;; Function 7156
  ;; Public source: SkCodec::conversionSupported(SkImageInfo const&, bool, bool) | src/codec/SkCodec.cpp | match: exact
  ;; Initial table slot: 5433
  (func $fn_7156 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32)
    i32.const 0
    local.set 3
    block  ;; label = @1
      local.get 1
      i32.load offset=8
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 4
      i32.const 1
      i32.ne
      i32.or
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1
      local.set 3
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.load offset=4
              i32.const 1
              i32.sub
              br_table 2 (;@3;) 0 (;@5;) 3 (;@2;) 4 (;@1;) 3 (;@2;) 4 (;@1;) 3 (;@2;) 3 (;@2;) 3 (;@2;) 3 (;@2;) 0 (;@5;) 3 (;@2;) 3 (;@2;) 1 (;@4;) 3 (;@2;) 4 (;@1;) 3 (;@2;)
            end
            local.get 2
            return
          end
          local.get 2
          local.get 0
          i32.load offset=12
          i32.eqz
          i32.and
          return
        end
        local.get 0
        i32.load offset=12
        i32.const 2
        i32.eq
        return
      end
      i32.const 0
      local.set 3
    end
    local.get 3)
  ;; Function 7157
  ;; Public source: portable::css_hwb_to_srgb(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 398
  (func $fn_7157 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 5
    v128.const i32x4 0x3c23d70a 0x3c23d70a 0x3c23d70a 0x3c23d70a
    f32x4.mul
    local.tee 5
    local.get 5
    local.get 6
    v128.const i32x4 0x3c23d70a 0x3c23d70a 0x3c23d70a 0x3c23d70a
    f32x4.mul
    local.tee 13
    f32x4.add
    local.tee 14
    f32x4.div
    local.tee 6
    local.get 5
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 5
    f32x4.sub
    local.get 13
    f32x4.sub
    local.tee 13
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    v128.const i32x4 0x41100000 0x41100000 0x41100000 0x41100000
    local.get 4
    local.get 4
    v128.const i32x4 0x3b360b61 0x3b360b61 0x3b360b61 0x3b360b61
    f32x4.mul
    f32x4.floor
    v128.const i32x4 0xc3b40000 0xc3b40000 0xc3b40000 0xc3b40000
    f32x4.mul
    f32x4.add
    v128.const i32x4 0x3d088889 0x3d088889 0x3d088889 0x3d088889
    f32x4.mul
    local.tee 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.add
    local.tee 12
    local.get 12
    v128.const i32x4 0x3daaaaab 0x3daaaaab 0x3daaaaab 0x3daaaaab
    f32x4.mul
    f32x4.floor
    v128.const i32x4 0x41400000 0x41400000 0x41400000 0x41400000
    f32x4.mul
    f32x4.sub
    local.tee 12
    f32x4.sub
    local.get 12
    v128.const i32x4 0xc0400000 0xc0400000 0xc0400000 0xc0400000
    f32x4.add
    f32x4.pmin
    f32x4.pmin
    local.tee 12
    f32x4.mul
    f32x4.sub
    local.get 12
    v128.const i32x4 0xbf800000 0xbf800000 0xbf800000 0xbf800000
    f32x4.lt
    v128.bitselect
    f32x4.mul
    f32x4.add
    local.get 14
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.ge
    local.tee 14
    v128.bitselect
    local.get 6
    local.get 5
    local.get 13
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    v128.const i32x4 0x41100000 0x41100000 0x41100000 0x41100000
    local.get 4
    v128.const i32x4 0x41000000 0x41000000 0x41000000 0x41000000
    f32x4.add
    local.tee 12
    local.get 12
    v128.const i32x4 0x3daaaaab 0x3daaaaab 0x3daaaaab 0x3daaaaab
    f32x4.mul
    f32x4.floor
    v128.const i32x4 0x41400000 0x41400000 0x41400000 0x41400000
    f32x4.mul
    f32x4.sub
    local.tee 12
    f32x4.sub
    local.get 12
    v128.const i32x4 0xc0400000 0xc0400000 0xc0400000 0xc0400000
    f32x4.add
    f32x4.pmin
    f32x4.pmin
    local.tee 12
    f32x4.mul
    f32x4.sub
    local.get 12
    v128.const i32x4 0xbf800000 0xbf800000 0xbf800000 0xbf800000
    f32x4.lt
    v128.bitselect
    f32x4.mul
    f32x4.add
    local.get 14
    v128.bitselect
    local.get 6
    local.get 5
    local.get 13
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    v128.const i32x4 0x41100000 0x41100000 0x41100000 0x41100000
    local.get 4
    v128.const i32x4 0x40800000 0x40800000 0x40800000 0x40800000
    f32x4.add
    local.tee 4
    local.get 4
    v128.const i32x4 0x3daaaaab 0x3daaaaab 0x3daaaaab 0x3daaaaab
    f32x4.mul
    f32x4.floor
    v128.const i32x4 0x41400000 0x41400000 0x41400000 0x41400000
    f32x4.mul
    f32x4.sub
    local.tee 4
    f32x4.sub
    local.get 4
    v128.const i32x4 0xc0400000 0xc0400000 0xc0400000 0xc0400000
    f32x4.add
    f32x4.pmin
    f32x4.pmin
    local.tee 4
    f32x4.mul
    f32x4.sub
    local.get 4
    v128.const i32x4 0xbf800000 0xbf800000 0xbf800000 0xbf800000
    f32x4.lt
    v128.bitselect
    f32x4.mul
    f32x4.add
    local.get 14
    v128.bitselect
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7158
  ;; Initial table slot: 5986
  (func $fn_7158 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load offset=1188)
  ;; Function 7159
  ;; Public source: SkWbmpCodec::~SkWbmpCodec() | match: likely
  ;; Initial table slot: 5977
  (func $fn_7159 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=1192
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=1192
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load offset=1188
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=1188
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 0
    call $fn_774
    call $free)
  ;; Function 7160
  ;; Public source: SkWbmpCodec::~SkWbmpCodec() | src/codec/SkWbmpCodec.cpp | match: exact
  ;; Initial table slot: 5976
  (func $fn_7160 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=1192
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=1192
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load offset=1188
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=1188
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 0
    call $fn_774)
  ;; Function 7161
  ;; Initial table slot: 5999
  (func $fn_7161 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    local.get 2
    i32.const 12
    i32.add
    local.get 1
    select
    local.set 3
    global.get 0
    i32.const 160
    i32.sub
    local.tee 1
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.eqz
        if  ;; label = @3
          local.get 3
          i32.const 6
          i32.store
          br 1 (;@2;)
        end
        local.get 0
        local.get 1
        i32.const 152
        i32.add
        call $fn_3011
        if  ;; label = @3
          local.get 3
          i32.const 0
          i32.store
          local.get 1
          i32.const 12
          i32.add
          local.tee 3
          local.get 1
          i32.load offset=152
          local.get 1
          i32.load offset=156
          i32.const 0
          i32.const 0
          i32.const 1
          i32.const 0
          i32.const 1
          call $via_image_encode_to_bytes_680
          i32.const 1196
          call $allocate_or_abort_207
          local.get 3
          i32.const 0
          local.get 0
          i32.const 1
          call $fn_1445
          local.tee 0
          i32.const 1830516
          i32.store
          local.get 0
          i64.const 0
          i64.store offset=1188 align=4
          local.get 0
          local.get 0
          i32.load offset=4
          i32.const 7
          i32.add
          i32.const 3
          i32.shr_s
          i32.store offset=1184
          local.get 3
          call $via_image_encode_to_bytes_466
          drop
          br 2 (;@1;)
        end
        local.get 3
        i32.const 7
        i32.store
        local.get 0
        local.get 0
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      i32.const 0
      local.set 0
    end
    local.get 1
    i32.const 160
    i32.add
    global.set 0
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 7162
  ;; Initial table slot: 6000
  (func $fn_7162 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 4
    i32.add
    local.get 0
    local.get 1
    i32.const 0
    call $fn_1360
    local.tee 0
    i32.const 0
    call $fn_3011
    local.get 0
    i32.const 908796
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.tee 3
      if  ;; label = @2
        local.get 0
        i32.load offset=12
        local.get 0
        i32.load offset=8
        local.get 3
        call_indirect (type 2)
      end
      local.get 0
      call $free
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 7163
  ;; Public source: SkWbmpCodec::onStartScanlineDecode(SkImageInfo const&, SkCodec::Options const&) | src/codec/SkWbmpCodec.cpp | match: exact
  ;; Initial table slot: 5983
  (func $fn_7163 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    i32.const 9
    local.set 3
    block  ;; label = @1
      local.get 2
      i32.load offset=4
      br_if 0 (;@1;)
      i32.const 0
      local.set 3
      local.get 0
      i32.const 4
      i32.add
      i32.const 0
      local.get 1
      local.get 2
      i32.const 0
      call $fn_1915
      local.set 2
      local.get 0
      i32.load offset=1188
      local.set 1
      local.get 0
      local.get 2
      i32.store offset=1188
      local.get 1
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=1184
      local.tee 1
      if  ;; label = @2
        local.get 1
        i32.const 1
        call $fn_277
        local.set 3
      end
      local.get 0
      i32.load offset=1192
      local.set 1
      local.get 0
      local.get 3
      i32.store offset=1192
      i32.const 0
      local.set 3
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      call $free_if_nonzero_208
    end
    local.get 3)
  ;; Function 7164
  ;; Public source: SkWbmpCodec::onSkipScanlines(int) | src/codec/SkWbmpCodec.cpp | match: exact
  ;; Initial table slot: 5984
  (func $fn_7164 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=148
    local.tee 2
    i32.const 0
    local.get 0
    i32.load offset=1184
    local.get 1
    i32.mul
    local.tee 0
    local.get 2
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    local.get 0
    i32.eq)
  ;; Function 7165
  ;; Public source: SkWbmpCodec::onGetScanlines(void*, int, unsigned long) | src/codec/SkWbmpCodec.cpp | match: exact
  ;; Initial table slot: 5985
  (func $fn_7165 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        i32.load offset=148
        local.tee 5
        local.get 0
        i32.load offset=1192
        local.get 0
        i32.load offset=1184
        local.get 5
        i32.load
        i32.load offset=8
        call_indirect (type 5)
        local.get 0
        i32.load offset=1184
        i32.ne
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=1188
        local.get 1
        local.get 0
        i32.load offset=1192
        call $fn_1447
        local.get 1
        local.get 3
        i32.add
        local.set 1
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 2
      local.set 4
    end
    local.get 4
    local.get 2
    local.get 2
    local.get 4
    i32.gt_s
    select)
  ;; Function 7166
  ;; Public source: SkWbmpCodec::onGetPixels(SkImageInfo const&, void*, unsigned long, SkCodec::Options const&, int*) | src/codec/SkWbmpCodec.cpp | match: exact
  ;; Initial table slot: 5979
  (func $fn_7166 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    i32.const 9
    local.set 6
    block  ;; label = @1
      local.get 4
      i32.load offset=4
      br_if 0 (;@1;)
      i32.const 0
      local.set 6
      local.get 0
      i32.const 4
      i32.add
      i32.const 0
      local.get 1
      local.get 4
      i32.const 0
      call $fn_1915
      local.set 7
      local.get 1
      i32.load offset=16
      local.set 1
      i32.const 0
      local.set 4
      local.get 0
      i32.load offset=1184
      local.tee 8
      if  ;; label = @2
        local.get 8
        i32.const 1
        call $fn_277
        local.set 4
      end
      block  ;; label = @2
        local.get 1
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 0
          i32.load offset=148
          local.tee 8
          local.get 4
          local.get 0
          i32.load offset=1184
          local.get 8
          i32.load
          i32.load offset=8
          call_indirect (type 5)
          local.get 0
          i32.load offset=1184
          i32.ne
          if  ;; label = @4
            local.get 5
            local.get 6
            i32.store
            i32.const 1
            local.set 6
            br 2 (;@2;)
          end
          local.get 7
          local.get 2
          local.get 4
          call $fn_1447
          local.get 2
          local.get 3
          i32.add
          local.set 2
          local.get 6
          i32.const 1
          i32.add
          local.tee 6
          local.get 1
          i32.ne
          br_if 0 (;@3;)
        end
        i32.const 0
        local.set 6
      end
      local.get 4
      if  ;; label = @2
        local.get 4
        call $free_if_nonzero_208
      end
      local.get 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 7
      local.get 7
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 6)
  ;; Function 7167
  ;; Public source: SkWbmpCodec::conversionSupported(SkImageInfo const&, bool, bool) | src/codec/SkWbmpCodec.cpp | match: exact
  ;; Initial table slot: 5981
  (func $fn_7167 (type 8) (param i32 i32 i32 i32) (result i32)
    i32.const 0
    local.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=4
          i32.const 2
          i32.sub
          i32.const 31
          i32.rotl
          br_table 1 (;@2;) 1 (;@2;) 1 (;@2;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 1 (;@2;) 0 (;@3;) 2 (;@1;)
        end
        local.get 1
        i32.load
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 1
      i32.load offset=8
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 1
      i32.const 1
      i32.ne
      i32.or
      local.set 0
    end
    local.get 0)
  ;; Function 7168
  ;; Public source: portable::css_hsl_to_srgb(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 397
  (func $fn_7168 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 6
    v128.const i32x4 0x3c23d70a 0x3c23d70a 0x3c23d70a 0x3c23d70a
    f32x4.mul
    local.tee 6
    local.get 5
    v128.const i32x4 0x3c23d70a 0x3c23d70a 0x3c23d70a 0x3c23d70a
    f32x4.mul
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 6
    f32x4.sub
    local.get 6
    f32x4.pmin
    f32x4.mul
    local.tee 5
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    v128.const i32x4 0x41100000 0x41100000 0x41100000 0x41100000
    local.get 4
    local.get 4
    v128.const i32x4 0x3b360b61 0x3b360b61 0x3b360b61 0x3b360b61
    f32x4.mul
    f32x4.floor
    v128.const i32x4 0xc3b40000 0xc3b40000 0xc3b40000 0xc3b40000
    f32x4.mul
    f32x4.add
    v128.const i32x4 0x3d088889 0x3d088889 0x3d088889 0x3d088889
    f32x4.mul
    local.tee 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.add
    local.tee 12
    local.get 12
    v128.const i32x4 0x3daaaaab 0x3daaaaab 0x3daaaaab 0x3daaaaab
    f32x4.mul
    f32x4.floor
    v128.const i32x4 0x41400000 0x41400000 0x41400000 0x41400000
    f32x4.mul
    f32x4.sub
    local.tee 12
    f32x4.sub
    local.get 12
    v128.const i32x4 0xc0400000 0xc0400000 0xc0400000 0xc0400000
    f32x4.add
    f32x4.pmin
    f32x4.pmin
    v128.const i32x4 0xbf800000 0xbf800000 0xbf800000 0xbf800000
    f32x4.pmax
    f32x4.mul
    f32x4.sub
    local.get 6
    local.get 5
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    v128.const i32x4 0x41100000 0x41100000 0x41100000 0x41100000
    local.get 4
    v128.const i32x4 0x41000000 0x41000000 0x41000000 0x41000000
    f32x4.add
    local.tee 12
    local.get 12
    v128.const i32x4 0x3daaaaab 0x3daaaaab 0x3daaaaab 0x3daaaaab
    f32x4.mul
    f32x4.floor
    v128.const i32x4 0x41400000 0x41400000 0x41400000 0x41400000
    f32x4.mul
    f32x4.sub
    local.tee 12
    f32x4.sub
    local.get 12
    v128.const i32x4 0xc0400000 0xc0400000 0xc0400000 0xc0400000
    f32x4.add
    f32x4.pmin
    f32x4.pmin
    v128.const i32x4 0xbf800000 0xbf800000 0xbf800000 0xbf800000
    f32x4.pmax
    f32x4.mul
    f32x4.sub
    local.get 6
    local.get 5
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    v128.const i32x4 0x41100000 0x41100000 0x41100000 0x41100000
    local.get 4
    v128.const i32x4 0x40800000 0x40800000 0x40800000 0x40800000
    f32x4.add
    local.tee 4
    local.get 4
    v128.const i32x4 0x3daaaaab 0x3daaaaab 0x3daaaaab 0x3daaaaab
    f32x4.mul
    f32x4.floor
    v128.const i32x4 0x41400000 0x41400000 0x41400000 0x41400000
    f32x4.mul
    f32x4.sub
    local.tee 4
    f32x4.sub
    local.get 4
    v128.const i32x4 0xc0400000 0xc0400000 0xc0400000 0xc0400000
    f32x4.add
    f32x4.pmin
    f32x4.pmin
    v128.const i32x4 0xbf800000 0xbf800000 0xbf800000 0xbf800000
    f32x4.pmax
    f32x4.mul
    f32x4.sub
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7169
  ;; Public source: SkWbmpCodec::onRewind() | src/codec/SkWbmpCodec.cpp | match: exact
  ;; Initial table slot: 5980
  (func $fn_7169 (type 1) (param i32) (result i32)
    (local i32)
    block (result i32)  ;; label = @1
      local.get 0
      i32.load offset=148
      local.tee 1
      if  ;; label = @2
        i32.const 0
        local.get 1
        local.get 1
        i32.load
        i32.load offset=20
        call_indirect (type 1)
        i32.eqz
        br_if 1 (;@1;)
        drop
      end
      i32.const 1
    end
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=148
      i32.const 0
      call $fn_3011
    else
      i32.const 0
    end)
  ;; Function 7170
  ;; Public source: GrMockOpsRenderPass::onBindTextures(GrGeometryProcessor const&, GrSurfaceProxy const* const*, GrPipeline const&) | src/gpu/ganesh/mock/GrMockGpu.cpp | match: likely
  ;; Initial table slot: 5967
  (func $fn_7170 (type 8) (param i32 i32 i32 i32) (result i32)
    i32.const 1)
  ;; Function 7171
  ;; Public source: SkIcoCodec::~SkIcoCodec() | match: likely
  ;; Initial table slot: 5961
  (func $fn_7171 (type 0) (param i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=1184
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=1184
    local.get 0
    i32.const 1830388
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      i32.load offset=4
      local.tee 2
      if  ;; label = @2
        local.get 1
        i32.load
        local.tee 3
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        local.set 4
        loop  ;; label = @3
          local.get 3
          i32.load
          local.set 2
          local.get 3
          i32.const 0
          i32.store
          local.get 2
          if  ;; label = @4
            local.get 2
            local.get 2
            i32.load
            i32.load offset=4
            call_indirect (type 0)
          end
          local.get 3
          i32.const 4
          i32.add
          local.tee 3
          local.get 4
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 1
      i32.load8_u offset=8
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 1
        i32.load
        call $free_if_nonzero_208
      end
      local.get 1
      call $free
    end
    local.get 0
    call $fn_774
    call $free)
  ;; Function 7172
  ;; Public source: SkIcoCodec::~SkIcoCodec() | src/codec/SkIcoCodec.cpp | match: exact
  ;; Initial table slot: 5960
  (func $fn_7172 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=1184
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=1184
    local.get 0
    i32.const 1830388
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      i32.load offset=4
      local.tee 2
      if  ;; label = @2
        local.get 1
        i32.load
        local.tee 3
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        local.set 4
        loop  ;; label = @3
          local.get 3
          i32.load
          local.set 2
          local.get 3
          i32.const 0
          i32.store
          local.get 2
          if  ;; label = @4
            local.get 2
            local.get 2
            i32.load
            i32.load offset=4
            call_indirect (type 0)
          end
          local.get 3
          i32.const 4
          i32.add
          local.tee 3
          local.get 4
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 1
      i32.load8_u offset=8
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 1
        i32.load
        call $free_if_nonzero_208
      end
      local.get 1
      call $free
    end
    local.get 0
    call $fn_774)
  ;; Function 7173
  ;; Initial table slot: 5995
  (func $fn_7173 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 v128 v128 v128 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block (result i32)  ;; label = @1
      local.get 1
      local.get 2
      i32.const 12
      i32.add
      local.get 1
      select
      local.set 12
      i32.const 0
      local.set 1
      global.get 0
      i32.const 176
      i32.sub
      local.tee 5
      global.set 0
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.eqz
          if  ;; label = @4
            local.get 12
            i32.const 6
            i32.store
            br 1 (;@3;)
          end
          block  ;; label = @4
            local.get 0
            local.get 0
            i32.load
            i32.load offset=48
            call_indirect (type 1)
            if  ;; label = @5
              local.get 5
              i32.const 8
              i32.add
              local.get 0
              local.get 0
              i32.load
              i32.load offset=48
              call_indirect (type 1)
              local.get 0
              local.get 0
              i32.load
              i32.load offset=44
              call_indirect (type 1)
              i32.const 14
              i32.const 0
              call $fn_687
              local.get 5
              i32.load offset=8
              local.set 10
              br 1 (;@4;)
            end
            local.get 5
            i32.const 8
            i32.add
            local.get 0
            call $fn_5303
            local.get 5
            i32.load offset=8
            local.set 10
            local.get 0
            local.get 0
            i32.load
            i32.load offset=4
            call_indirect (type 0)
            i32.const 0
            local.set 0
          end
          i32.const 6
          local.set 1
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 10
                  i32.load offset=16
                  i32.const 6
                  i32.lt_u
                  if  ;; label = @8
                    i32.const 1
                    local.set 1
                    br 1 (;@7;)
                  end
                  local.get 10
                  i32.load offset=12
                  i32.load16_u offset=4 align=1
                  local.tee 7
                  i32.eqz
                  br_if 0 (;@7;)
                  i32.const 0
                  local.set 1
                  local.get 7
                  i32.const 3
                  i32.shl
                  i32.const 0
                  call $fn_313
                  local.tee 14
                  br_if 1 (;@6;)
                  i32.const 8
                  local.set 1
                end
                local.get 12
                local.get 1
                i32.store
                i32.const 0
                local.set 1
                br 1 (;@5;)
              end
              local.get 10
              i32.load offset=16
              local.set 3
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      loop  ;; label = @10
                        local.get 3
                        local.get 1
                        i32.const 1
                        i32.add
                        local.tee 4
                        i32.const 4
                        i32.shl
                        i32.const 6
                        i32.or
                        i32.lt_u
                        br_if 1 (;@9;)
                        local.get 14
                        local.get 1
                        i32.const 3
                        i32.shl
                        i32.add
                        local.get 10
                        i32.load offset=12
                        local.get 1
                        i32.const 4
                        i32.shl
                        i32.add
                        i64.load offset=14 align=1
                        i64.const 32
                        i64.rotl
                        i64.store align=4
                        local.get 4
                        local.tee 1
                        local.get 7
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.get 12
                      i32.const 6
                      i32.store
                      local.get 7
                      i32.const 1
                      i32.ne
                      if  ;; label = @10
                        i32.const 64
                        local.get 7
                        i32.const 2
                        i32.sub
                        i32.clz
                        i32.const 1
                        i32.shl
                        i32.sub
                        local.get 14
                        local.get 7
                        call $fn_4387
                      end
                      i32.const 12
                      call $allocate_or_abort_207
                      local.tee 11
                      i32.const 0
                      i32.store offset=4
                      local.get 5
                      i64.const 1073741823
                      i64.store offset=16
                      local.get 5
                      i32.const 4
                      i32.store offset=8
                      local.get 5
                      i32.const 168
                      i32.add
                      local.get 5
                      i32.const 8
                      i32.add
                      local.get 7
                      f64.const 0x1p+0 (;=1;)
                      call $fn_220
                      local.get 5
                      i32.load offset=172
                      local.set 1
                      local.get 5
                      i32.load offset=168
                      local.set 4
                      i32.const 0
                      call $free_if_nonzero_208
                      local.get 11
                      local.get 4
                      i32.store
                      local.get 11
                      local.get 1
                      i32.const 1
                      i32.shr_u
                      i32.const 1
                      i32.or
                      i32.store offset=8
                      local.get 7
                      i32.const 4
                      i32.shl
                      i32.const 6
                      i32.or
                      local.set 8
                      i32.const 0
                      local.set 1
                      loop  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 14
                            local.get 1
                            i32.const 3
                            i32.shl
                            i32.add
                            local.tee 3
                            i32.load
                            local.tee 4
                            local.get 8
                            i32.lt_u
                            br_if 0 (;@12;)
                            local.get 4
                            local.get 10
                            i32.load offset=16
                            local.tee 6
                            i32.ge_u
                            br_if 1 (;@11;)
                            local.get 6
                            local.get 3
                            i32.load offset=4
                            local.tee 3
                            local.get 4
                            i32.add
                            local.tee 8
                            i32.lt_u
                            if  ;; label = @13
                              local.get 12
                              i32.const 1
                              i32.store
                              br 2 (;@11;)
                            end
                            local.get 5
                            i32.const 8
                            i32.add
                            local.tee 6
                            local.get 10
                            local.get 4
                            local.get 3
                            call $fn_5236
                            block (result i32)  ;; label = @13
                              block  ;; label = @14
                                local.get 5
                                i32.load offset=8
                                local.tee 4
                                br_if 0 (;@14;)
                                local.get 6
                                call $fn_717
                                local.get 5
                                i32.load offset=8
                                local.tee 4
                                br_if 0 (;@14;)
                                i32.const 0
                                local.set 4
                                i32.const 1
                                br 1 (;@13;)
                              end
                              local.get 4
                              i32.const 1
                              i32.atomic.rmw.add
                              drop
                              i32.const 0
                            end
                            local.set 15
                            local.get 5
                            local.get 4
                            i32.store offset=164
                            local.get 5
                            i32.const 164
                            i32.add
                            call $via_images_deferred_from_encoded_data_1223
                            local.set 6
                            block  ;; label = @13
                              local.get 5
                              i32.load offset=164
                              local.tee 3
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 3
                              i32.const -1
                              i32.atomic.rmw.add
                              i32.const 1
                              i32.ne
                              br_if 0 (;@13;)
                              local.get 3
                              i32.load offset=4
                              local.tee 9
                              if  ;; label = @14
                                local.get 3
                                i32.load offset=12
                                local.get 3
                                i32.load offset=8
                                local.get 9
                                call_indirect (type 2)
                              end
                              local.get 3
                              call $free
                            end
                            local.get 5
                            i32.const 0
                            i32.store offset=8
                            block  ;; label = @13
                              block  ;; label = @14
                                block (result i32)  ;; label = @15
                                  local.get 4
                                  i32.load offset=12
                                  local.set 3
                                  local.get 4
                                  i32.load offset=16
                                  i32.const 8
                                  i32.ge_u
                                  if (result i32)  ;; label = @16
                                    local.get 3
                                    i64.load align=1
                                    i64.const 727905341920923785
                                    i64.eq
                                  else
                                    i32.const 0
                                  end
                                  if  ;; label = @16
                                    global.get 0
                                    i32.const 16
                                    i32.sub
                                    local.tee 3
                                    global.set 0
                                    call $fn_4385
                                    local.tee 9
                                    i32.load offset=4
                                    local.set 13
                                    local.get 3
                                    local.get 9
                                    i32.load
                                    local.tee 9
                                    i32.store offset=8
                                    local.get 3
                                    local.get 13
                                    local.get 9
                                    i32.sub
                                    i32.const 4
                                    i32.shr_s
                                    i32.store offset=12
                                    local.get 3
                                    local.get 3
                                    i64.load offset=8 align=4
                                    i64.store
                                    local.get 6
                                    local.get 3
                                    local.get 5
                                    i32.const 168
                                    i32.add
                                    call $via_images_deferred_from_encoded_data_4384
                                    local.set 6
                                    local.get 3
                                    i32.const 16
                                    i32.add
                                    global.set 0
                                    local.get 5
                                    i32.load offset=8
                                    local.set 3
                                    local.get 5
                                    local.get 6
                                    i32.store offset=8
                                    local.get 3
                                    if (result i32)  ;; label = @17
                                      local.get 3
                                      local.get 3
                                      i32.load
                                      i32.load offset=4
                                      call_indirect (type 0)
                                      local.get 5
                                      i32.load offset=8
                                    else
                                      local.get 6
                                    end
                                    br_if 2 (;@14;)
                                    local.get 5
                                    i32.const 3
                                    i32.store offset=160
                                    local.get 5
                                    i32.const 57178
                                    i32.store offset=156
                                    local.get 5
                                    local.get 5
                                    i64.load offset=156 align=4
                                    i64.store
                                    block (result i32)  ;; label = @17
                                      call $fn_4385
                                      local.tee 6
                                      i32.load
                                      local.tee 3
                                      local.get 6
                                      i32.load offset=4
                                      local.tee 6
                                      i32.ne
                                      if  ;; label = @18
                                        local.get 5
                                        i64.load align=4
                                        local.tee 16
                                        i64.const 32
                                        i64.shr_u
                                        local.tee 17
                                        i32.wrap_i64
                                        local.set 9
                                        local.get 16
                                        i32.wrap_i64
                                        local.set 13
                                        loop  ;; label = @19
                                          block  ;; label = @20
                                            local.get 3
                                            i64.load align=4
                                            local.tee 16
                                            i64.const 32
                                            i64.shr_u
                                            local.get 17
                                            i64.ne
                                            br_if 0 (;@20;)
                                            local.get 16
                                            i32.wrap_i64
                                            local.get 13
                                            local.get 9
                                            call $fn_219
                                            br_if 0 (;@20;)
                                            i32.const 1
                                            br 3 (;@17;)
                                          end
                                          local.get 3
                                          i32.const 16
                                          i32.add
                                          local.tee 3
                                          local.get 6
                                          i32.ne
                                          br_if 0 (;@19;)
                                        end
                                      end
                                      i32.const 0
                                    end
                                    br_if 2 (;@14;)
                                    local.get 15
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 4
                                      i32.const 1
                                      i32.atomic.rmw.add
                                      drop
                                    end
                                    local.get 5
                                    local.get 4
                                    i32.store offset=152
                                    local.get 5
                                    i32.const 152
                                    i32.add
                                    local.tee 3
                                    call $via_images_deferred_from_encoded_data_1223
                                    local.get 3
                                    call $via_image_encode_to_bytes_833
                                    local.get 5
                                    i32.const 168
                                    i32.add
                                    i32.const 0
                                    call $fn_4451
                                    br 1 (;@15;)
                                  end
                                  global.get 0
                                  i32.const 16
                                  i32.sub
                                  local.tee 9
                                  global.set 0
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      local.get 6
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 5
                                        i32.const 6
                                        i32.store offset=168
                                        br 1 (;@17;)
                                      end
                                      local.get 9
                                      i32.const 0
                                      i32.store offset=12
                                      local.get 5
                                      local.get 6
                                      i32.const 1
                                      local.get 9
                                      i32.const 12
                                      i32.add
                                      call $fn_3012
                                      local.tee 13
                                      i32.store offset=168
                                      local.get 9
                                      i32.load offset=12
                                      local.set 3
                                      block  ;; label = @18
                                        local.get 13
                                        if  ;; label = @19
                                          local.get 3
                                          i32.eqz
                                          br_if 1 (;@18;)
                                          local.get 3
                                          local.get 3
                                          i32.load
                                          i32.load offset=4
                                          call_indirect (type 0)
                                          br 2 (;@17;)
                                        end
                                        local.get 3
                                        br_if 2 (;@16;)
                                      end
                                      local.get 6
                                      local.get 6
                                      i32.load
                                      i32.load offset=4
                                      call_indirect (type 0)
                                    end
                                    i32.const 0
                                    local.set 3
                                  end
                                  local.get 9
                                  i32.const 16
                                  i32.add
                                  global.set 0
                                  local.get 3
                                end
                                local.set 3
                                local.get 5
                                i32.load offset=8
                                local.set 6
                                local.get 5
                                local.get 3
                                i32.store offset=8
                                local.get 6
                                i32.eqz
                                br_if 1 (;@13;)
                                local.get 6
                                local.get 6
                                i32.load
                                i32.load offset=4
                                call_indirect (type 0)
                              end
                              local.get 5
                              i32.load offset=8
                              local.set 3
                            end
                            block  ;; label = @13
                              local.get 3
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 11
                              local.get 5
                              i32.const 8
                              i32.add
                              call $fn_311
                              drop
                              local.get 5
                              i32.load offset=8
                              local.set 3
                              local.get 5
                              i32.const 0
                              i32.store offset=8
                              local.get 3
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 3
                              local.get 3
                              i32.load
                              i32.load offset=4
                              call_indirect (type 0)
                            end
                            local.get 15
                            br_if 0 (;@12;)
                            local.get 4
                            i32.const -1
                            i32.atomic.rmw.add
                            i32.const 1
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 4
                            i32.load offset=4
                            local.tee 3
                            if  ;; label = @13
                              local.get 4
                              i32.load offset=12
                              local.get 4
                              i32.load offset=8
                              local.get 3
                              call_indirect (type 2)
                            end
                            local.get 4
                            call $free
                          end
                          local.get 1
                          i32.const 1
                          i32.add
                          local.tee 1
                          local.get 7
                          i32.ne
                          br_if 1 (;@10;)
                        end
                      end
                      local.get 11
                      i32.load offset=4
                      local.tee 8
                      if  ;; label = @10
                        local.get 8
                        i32.const 0
                        i32.le_s
                        if  ;; label = @11
                          i32.const 0
                          local.set 3
                          br 4 (;@7;)
                        end
                        i32.const 0
                        local.set 1
                        i32.const 0
                        local.set 3
                        i32.const 0
                        local.set 4
                        loop  ;; label = @11
                          local.get 5
                          i32.const 8
                          i32.add
                          local.tee 7
                          local.get 11
                          i32.load
                          local.get 1
                          i32.const 2
                          i32.shl
                          i32.add
                          i32.load
                          i32.const 4
                          i32.add
                          call $via_images_deferred_from_encoded_data_3079
                          local.get 7
                          i32.load offset=4
                          local.tee 8
                          i32.const 30
                          i32.ge_u
                          if  ;; label = @12
                            unreachable
                          end
                          local.get 7
                          local.get 5
                          i64.load32_s offset=20
                          local.get 8
                          i32.const 2
                          i32.shl
                          i32.const 129996
                          i32.add
                          i64.load32_s
                          i64.mul
                          local.tee 16
                          i32.wrap_i64
                          i32.const 0
                          local.get 16
                          i64.const 2147483648
                          i64.lt_u
                          select
                          call $fn_857
                          local.tee 8
                          local.get 4
                          local.get 4
                          local.get 8
                          i32.lt_u
                          local.tee 8
                          select
                          local.set 4
                          local.get 1
                          local.get 3
                          local.get 8
                          select
                          local.set 3
                          local.get 7
                          call $fn_211
                          drop
                          local.get 1
                          i32.const 1
                          i32.add
                          local.tee 1
                          local.get 11
                          i32.load offset=4
                          local.tee 8
                          i32.lt_s
                          br_if 0 (;@11;)
                        end
                        br 3 (;@7;)
                      end
                      local.get 11
                      i32.load8_u offset=8
                      i32.const 1
                      i32.and
                      if  ;; label = @10
                        local.get 11
                        i32.load
                        call $free_if_nonzero_208
                      end
                      local.get 11
                      call $free
                      br 1 (;@8;)
                    end
                    local.get 12
                    i32.const 1
                    i32.store
                  end
                  i32.const 0
                  local.set 1
                  br 1 (;@6;)
                end
                local.get 3
                local.get 8
                i32.ge_s
                br_if 4 (;@2;)
                local.get 11
                i32.load
                local.get 3
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.tee 4
                i32.load8_u offset=21
                local.set 9
                local.get 4
                i32.load8_u offset=20
                local.set 15
                local.get 4
                v128.load offset=4 align=4
                local.set 18
                local.get 5
                i32.const 8
                i32.add
                local.tee 8
                local.tee 1
                local.get 4
                i32.load offset=24
                local.tee 7
                if (result i32)  ;; label = @7
                  i32.const 968
                  call $allocate_or_abort_207
                  local.set 3
                  local.get 7
                  i32.load offset=956
                  local.tee 6
                  if  ;; label = @8
                    local.get 6
                    i32.const 1
                    i32.atomic.rmw.add
                    drop
                  end
                  local.get 3
                  local.get 7
                  i32.const 956
                  memory.copy
                  local.get 3
                  local.get 6
                  i32.store offset=956
                  local.get 7
                  i32.load offset=960
                  local.set 6
                  local.get 7
                  i32.load offset=964
                  local.tee 7
                  if  ;; label = @8
                    local.get 7
                    i32.const 1
                    i32.atomic.rmw.add offset=4
                    drop
                  end
                  local.get 3
                  local.get 7
                  i32.store offset=964
                  local.get 3
                  local.get 6
                  i32.store offset=960
                  local.get 3
                else
                  i32.const 0
                end
                i32.store offset=20
                local.get 1
                local.get 9
                i32.store8 offset=17
                local.get 1
                local.get 15
                i32.store8 offset=16
                local.get 1
                local.get 18
                v128.store align=4
                local.get 4
                i64.load offset=73 align=1
                local.set 16
                local.get 4
                v128.load offset=60 align=4
                local.set 18
                local.get 4
                v128.load offset=44 align=4
                local.set 19
                local.get 4
                v128.load offset=28 align=4
                local.set 20
                local.get 1
                i32.const 0
                i32.store8 offset=136
                local.get 1
                i32.const 0
                i32.store8 offset=80
                local.get 1
                local.get 20
                v128.store offset=24 align=4
                local.get 1
                local.get 19
                v128.store offset=40 align=4
                local.get 1
                local.get 18
                v128.store offset=56 align=4
                local.get 1
                local.get 16
                i64.store offset=69 align=1
                local.get 4
                i32.load8_u offset=140
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 4
                  f32.load offset=84
                  local.set 21
                  local.get 1
                  i32.const 0
                  i32.store8 offset=132
                  local.get 1
                  i32.const 0
                  i32.store8 offset=84
                  local.get 1
                  local.get 21
                  f32.store offset=80
                  local.get 4
                  i32.load8_u offset=136
                  i32.const 1
                  i32.eq
                  if  ;; label = @8
                    local.get 1
                    local.get 4
                    v128.load offset=88 align=4
                    v128.store offset=84 align=4
                    local.get 1
                    local.get 4
                    i32.load offset=120
                    i32.store offset=116
                    local.get 1
                    local.get 4
                    v128.load offset=104 align=4
                    v128.store offset=100 align=4
                    local.get 1
                    i32.const 0
                    i32.store offset=128
                    local.get 1
                    i64.const 0
                    i64.store offset=120 align=4
                    local.get 1
                    i32.const 120
                    i32.add
                    local.get 4
                    i32.load offset=124
                    local.tee 3
                    local.get 4
                    i32.load offset=128
                    local.tee 4
                    local.get 4
                    local.get 3
                    i32.sub
                    i32.const 40
                    i32.div_s
                    call $via_image_encode_to_bytes_3082
                    local.get 1
                    i32.const 1
                    i32.store8 offset=132
                  end
                  local.get 1
                  i32.const 1
                  i32.store8 offset=136
                end
                local.get 12
                i32.const 0
                i32.store
                i32.const 1192
                call $allocate_or_abort_207
                local.get 8
                i32.const 0
                local.get 0
                i32.const 1
                call $fn_1445
                local.tee 1
                i32.const 0
                i32.store offset=1188
                local.get 1
                local.get 11
                i32.store offset=1184
                local.get 1
                i32.const 1830388
                i32.store
                local.get 8
                call $via_image_encode_to_bytes_466
                drop
                i32.const 0
                local.set 0
              end
              local.get 14
              call $free_if_nonzero_208
              local.get 10
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 10
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 10
            i32.load offset=4
            local.tee 4
            if  ;; label = @5
              local.get 10
              i32.load offset=12
              local.get 10
              i32.load offset=8
              local.get 4
              call_indirect (type 2)
            end
            local.get 10
            call $free
          end
          local.get 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          local.get 0
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 5
        i32.const 176
        i32.add
        global.set 0
        local.get 1
        br 1 (;@1;)
      end
      unreachable
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 7174
  ;; Public source: SkIcoCodec::IsIco(void const*, unsigned long) | src/codec/SkIcoCodec.cpp | match: exact
  ;; Initial table slot: 5996
  (func $fn_7174 (type 3) (param i32 i32) (result i32)
    local.get 1
    i32.const 4
    i32.lt_u
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    i32.load align=1
    i32.const 65536
    i32.eq
    if  ;; label = @1
      i32.const 1
      return
    end
    local.get 0
    i32.load align=1
    i32.const 131072
    i32.eq)
  ;; Function 7175
  ;; Public source: SkIcoCodec::getSampler(bool) | src/codec/SkIcoCodec.cpp | match: exact
  ;; Initial table slot: 5975
  (func $fn_7175 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load offset=1188
    local.tee 0
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    local.get 1
    local.get 0
    i32.load
    i32.load offset=112
    call_indirect (type 3))
  ;; Function 7176
  ;; Public source: SkIcoCodec::onGetScanlineOrder() const | src/codec/SkIcoCodec.cpp | match: exact
  ;; Initial table slot: 5966
  (func $fn_7176 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=1188
    local.tee 0
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    local.get 0
    i32.load
    i32.load offset=52
    call_indirect (type 1))
  ;; Function 7177
  ;; Public source: SkIcoCodec::onIncrementalDecode(int*) | src/codec/SkIcoCodec.cpp | match: exact
  ;; Initial table slot: 5972
  (func $fn_7177 (type 3) (param i32 i32) (result i32)
    (local i32)
    i32.const 5
    local.set 2
    local.get 0
    i32.load offset=1188
    local.tee 0
    i32.load8_u offset=1180
    i32.const 1
    i32.eq
    if (result i32)  ;; label = @1
      local.get 0
      local.get 1
      local.get 0
      i32.load
      i32.load offset=100
      call_indirect (type 3)
    else
      i32.const 5
    end)
  ;; Function 7178
  ;; Public source: portable::css_hcl_to_lab(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 396
  (func $fn_7178 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 6
    local.get 5
    v128.const i32x4 0x3e800000 0x3e800000 0x3e800000 0x3e800000
    local.get 4
    v128.const i32x4 0x3c8efa35 0x3c8efa35 0x3c8efa35 0x3c8efa35
    f32x4.mul
    v128.const i32x4 0x3e22f983 0x3e22f983 0x3e22f983 0x3e22f983
    f32x4.mul
    local.tee 4
    local.get 4
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    f32x4.add
    f32x4.floor
    f32x4.sub
    f32x4.abs
    f32x4.sub
    local.tee 6
    local.get 6
    local.get 6
    f32x4.mul
    local.tee 6
    local.get 6
    v128.const i32x4 0x4294e0b6 0x4294e0b6 0x4294e0b6 0x4294e0b6
    f32x4.mul
    v128.const i32x4 0xc224ad6f 0xc224ad6f 0xc224ad6f 0xc224ad6f
    f32x4.add
    f32x4.mul
    v128.const i32x4 0x40c908ac 0x40c908ac 0x40c908ac 0x40c908ac
    f32x4.add
    f32x4.mul
    f32x4.mul
    local.get 5
    v128.const i32x4 0x3e800000 0x3e800000 0x3e800000 0x3e800000
    v128.const i32x4 0x3e800000 0x3e800000 0x3e800000 0x3e800000
    local.get 4
    f32x4.sub
    local.tee 4
    local.get 4
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    f32x4.add
    f32x4.floor
    f32x4.sub
    f32x4.abs
    f32x4.sub
    local.tee 4
    local.get 4
    local.get 4
    f32x4.mul
    local.tee 4
    local.get 4
    v128.const i32x4 0x4294e0b6 0x4294e0b6 0x4294e0b6 0x4294e0b6
    f32x4.mul
    v128.const i32x4 0xc224ad6f 0xc224ad6f 0xc224ad6f 0xc224ad6f
    f32x4.add
    f32x4.mul
    v128.const i32x4 0x40c908ac 0x40c908ac 0x40c908ac 0x40c908ac
    f32x4.add
    f32x4.mul
    f32x4.mul
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7179
  ;; Initial table slot: 5971
  (func $fn_7179 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64)
    i32.const 4
    local.set 14
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=1184
        local.tee 5
        i32.load offset=4
        local.tee 13
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 1
          i64.load offset=12 align=4
          local.tee 15
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          local.set 10
          local.get 5
          i32.load
          local.set 7
          local.get 15
          i32.wrap_i64
          local.set 6
          loop  ;; label = @4
            block  ;; label = @5
              local.get 6
              local.get 7
              local.get 12
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.tee 5
              i32.load offset=4
              i32.eq
              if  ;; label = @6
                local.get 5
                i32.load offset=8
                local.get 10
                i32.eq
                br_if 1 (;@5;)
              end
              local.get 12
              i32.const 1
              i32.add
              local.tee 12
              local.get 13
              i32.ne
              br_if 1 (;@4;)
              br 3 (;@2;)
            end
          end
          local.get 12
          i32.const 0
          i32.lt_s
          br_if 1 (;@2;)
          local.get 12
          local.get 13
          i32.ge_s
          br_if 2 (;@1;)
          local.get 4
          local.set 6
          global.get 0
          i32.const -64
          i32.add
          local.tee 8
          global.set 0
          local.get 5
          i32.const 0
          i32.store8 offset=1180
          block  ;; label = @4
            local.get 5
            local.get 1
            local.get 5
            i32.load
            i32.load offset=92
            call_indirect (type 3)
            i32.eqz
            if  ;; label = @5
              i32.const 9
              local.set 9
              br 1 (;@4;)
            end
            local.get 1
            i32.load offset=4
            i32.eqz
            if  ;; label = @5
              i32.const 3
              local.set 9
              br 1 (;@4;)
            end
            local.get 2
            i32.eqz
            if  ;; label = @5
              i32.const 5
              local.set 9
              br 1 (;@4;)
            end
            local.get 8
            i32.const 0
            i32.store offset=60
            local.get 8
            i64.const -4294967296
            i64.store offset=52 align=4
            local.get 8
            i64.const 1
            i64.store offset=44 align=4
            local.get 5
            block (result i32)  ;; label = @5
              local.get 6
              i32.eqz
              if  ;; label = @6
                local.get 8
                i32.const 44
                i32.add
                local.set 6
                i32.const -1
                br 1 (;@5;)
              end
              local.get 6
              i32.load offset=4
              local.tee 11
              if  ;; label = @6
                i32.const 5
                local.set 9
                local.get 11
                i32.load offset=8
                local.tee 13
                i64.extend_i32_s
                local.get 11
                i32.load
                local.tee 7
                i64.extend_i32_s
                i64.sub
                local.tee 16
                i64.const 0
                i64.le_s
                br_if 2 (;@4;)
                local.get 11
                i32.load offset=12
                local.tee 10
                i64.extend_i32_s
                local.get 11
                i32.load offset=4
                local.tee 11
                i64.extend_i32_s
                i64.sub
                local.tee 15
                i64.const 0
                i64.le_s
                br_if 2 (;@4;)
                local.get 15
                local.get 16
                i64.or
                i64.const 2147483647
                i64.gt_u
                br_if 2 (;@4;)
                local.get 13
                local.get 1
                i64.load offset=12 align=4
                local.tee 17
                i32.wrap_i64
                i32.gt_s
                br_if 2 (;@4;)
                local.get 7
                local.get 11
                i32.or
                i32.const 0
                i32.lt_s
                br_if 2 (;@4;)
                local.get 17
                i64.const 32
                i64.shr_s
                local.tee 16
                i64.const 0
                i64.le_s
                br_if 2 (;@4;)
                local.get 17
                i64.extend32_s
                local.tee 15
                i64.const 0
                i64.le_s
                br_if 2 (;@4;)
                local.get 15
                local.get 16
                i64.or
                i64.const 2147483647
                i64.gt_u
                br_if 2 (;@4;)
                local.get 10
                local.get 17
                i64.const 32
                i64.shr_u
                i32.wrap_i64
                local.tee 7
                i32.gt_s
                br_if 2 (;@4;)
                local.get 7
                local.get 11
                i32.le_s
                br_if 2 (;@4;)
              end
              local.get 6
              i32.load offset=16
              local.tee 7
              i32.const -1
              local.get 7
              select
            end
            i32.store offset=1176
            local.get 8
            i32.const 0
            i32.store offset=32
            local.get 5
            local.get 1
            local.get 2
            local.get 3
            local.get 6
            local.get 8
            i32.const 16
            i32.add
            local.tee 7
            call $fn_3010
            local.set 9
            block  ;; label = @5
              local.get 7
              local.get 8
              i32.load offset=32
              local.tee 10
              i32.eq
              if (result i32)  ;; label = @6
                i32.const 16
              else
                local.get 10
                i32.eqz
                br_if 1 (;@5;)
                i32.const 20
              end
              local.set 7
              local.get 10
              local.get 10
              i32.load
              local.get 7
              i32.add
              i32.load
              call_indirect (type 0)
            end
            local.get 9
            br_if 0 (;@4;)
            local.get 8
            local.get 1
            i64.load offset=12 align=4
            local.tee 15
            i64.store offset=8
            block  ;; label = @5
              local.get 5
              i32.load offset=4
              local.get 15
              i32.wrap_i64
              i32.eq
              if  ;; label = @6
                local.get 5
                i32.load offset=8
                local.get 15
                i64.const 32
                i64.shr_u
                i32.wrap_i64
                i32.eq
                br_if 1 (;@5;)
              end
              i32.const 4
              local.set 9
              local.get 5
              local.get 8
              i32.const 8
              i32.add
              local.get 5
              i32.load
              i32.load offset=24
              call_indirect (type 3)
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 5
            i32.const 160
            i32.add
            local.get 1
            call $fn_360
            local.get 5
            local.get 1
            i64.load offset=12 align=4
            i64.store offset=172 align=4
            local.get 5
            local.get 6
            v128.load align=4
            v128.store offset=180 align=4
            local.get 5
            local.get 6
            i32.load offset=16
            i32.store offset=196
            local.get 5
            i32.const 180
            i32.add
            local.set 7
            local.get 5
            local.get 5
            i32.load
            i32.load offset=84
            call_indirect (type 1)
            local.set 6
            block  ;; label = @5
              local.get 5
              i32.load offset=192
              i32.const -1
              i32.eq
              if  ;; label = @6
                local.get 6
                i32.eqz
                br_if 1 (;@5;)
                local.get 6
                local.get 5
                i32.load offset=188
                local.get 6
                i32.load
                i32.load offset=8
                call_indirect (type 3)
                local.tee 6
                i32.eqz
                br_if 1 (;@5;)
                local.get 6
                i32.load offset=12
                i32.const -1
                i32.eq
                br_if 1 (;@5;)
              end
              local.get 7
              i32.const 1
              i32.store
            end
            local.get 5
            local.get 1
            local.get 2
            local.get 3
            local.get 7
            local.get 5
            i32.load
            i32.load offset=96
            call_indirect (type 10)
            local.tee 9
            br_if 0 (;@4;)
            local.get 5
            i32.const 1
            i32.store8 offset=1180
            i32.const 0
            local.set 9
          end
          local.get 8
          i32.const -64
          i32.sub
          global.set 0
          local.get 9
          if  ;; label = @4
            local.get 12
            i32.const 1
            i32.add
            local.tee 12
            local.get 0
            i32.load offset=1184
            local.tee 5
            i32.load offset=4
            local.tee 13
            i32.ge_s
            br_if 2 (;@2;)
            br 1 (;@3;)
          end
        end
        local.get 0
        local.get 5
        i32.store offset=1188
        i32.const 0
        local.set 14
      end
      local.get 14
      return
    end
    unreachable)
  ;; Function 7180
  ;; Public source: SkIcoCodec::onSupportsIncrementalDecode(SkImageInfo const&) | src/codec/SkIcoCodec.cpp | match: exact
  ;; Initial table slot: 5970
  (func $fn_7180 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64)
    local.get 0
    i32.load offset=1184
    local.tee 3
    i32.load offset=4
    local.tee 5
    i32.const 0
    i32.le_s
    if  ;; label = @1
      i32.const 0
      return
    end
    block  ;; label = @1
      block  ;; label = @2
        loop  ;; label = @3
          local.get 1
          i64.load offset=12 align=4
          local.tee 8
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          local.set 4
          local.get 3
          i32.load
          local.set 6
          local.get 8
          i32.wrap_i64
          local.set 7
          block  ;; label = @4
            loop  ;; label = @5
              local.get 7
              local.get 6
              local.get 2
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.tee 3
              i32.load offset=4
              i32.eq
              if  ;; label = @6
                local.get 3
                i32.load offset=8
                local.get 4
                i32.eq
                br_if 2 (;@4;)
              end
              local.get 2
              i32.const 1
              i32.add
              local.tee 2
              local.get 5
              i32.ne
              br_if 0 (;@5;)
            end
            i32.const 0
            return
          end
          i32.const 0
          local.set 4
          local.get 2
          i32.const 0
          i32.lt_s
          br_if 1 (;@2;)
          local.get 2
          local.get 5
          i32.ge_s
          br_if 2 (;@1;)
          local.get 3
          local.get 1
          local.get 3
          i32.load
          i32.load offset=92
          call_indirect (type 3)
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            local.get 0
            i32.load offset=1184
            local.tee 3
            i32.load offset=4
            local.tee 5
            i32.ge_s
            br_if 2 (;@2;)
            br 1 (;@3;)
          end
        end
        i32.const 1
        local.set 4
      end
      local.get 4
      return
    end
    unreachable)
  ;; Function 7181
  ;; Initial table slot: 5973
  (func $fn_7181 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=1188
      local.tee 0
      i32.load offset=1172
      local.tee 3
      local.get 1
      i32.or
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=176
      local.get 1
      local.get 3
      i32.add
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      local.get 0
      i32.load
      i32.load offset=104
      call_indirect (type 3)
      local.set 2
      local.get 0
      local.get 0
      i32.load offset=1172
      local.get 1
      i32.add
      i32.store offset=1172
    end
    local.get 2)
  ;; Function 7182
  ;; Initial table slot: 5974
  (func $fn_7182 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=1188
    local.set 0
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=1172
      local.tee 5
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=176
      local.get 2
      local.get 5
      i32.add
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      local.get 0
      i32.load
      i32.load offset=108
      call_indirect (type 8)
      local.tee 4
      i32.gt_s
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.const 160
        i32.add
        local.get 1
        local.get 3
        local.get 0
        i32.load offset=180
        local.get 2
        local.get 4
        call $fn_4382
      end
      local.get 0
      local.get 0
      i32.load offset=1172
      local.get 2
      i32.add
      i32.store offset=1172
    end
    local.get 4)
  ;; Function 7183
  ;; Initial table slot: 5969
  (func $fn_7183 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64)
    i32.const 4
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=1184
        local.tee 3
        i32.load offset=4
        local.tee 10
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 1
          i64.load offset=12 align=4
          local.tee 12
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          local.set 7
          local.get 3
          i32.load
          local.set 8
          local.get 12
          i32.wrap_i64
          local.set 4
          loop  ;; label = @4
            block  ;; label = @5
              local.get 4
              local.get 8
              local.get 11
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.tee 3
              i32.load offset=4
              i32.eq
              if  ;; label = @6
                local.get 3
                i32.load offset=8
                local.get 7
                i32.eq
                br_if 1 (;@5;)
              end
              local.get 11
              i32.const 1
              i32.add
              local.tee 11
              local.get 10
              i32.ne
              br_if 1 (;@4;)
              br 3 (;@2;)
            end
          end
          local.get 11
          i32.const 0
          i32.lt_s
          br_if 1 (;@2;)
          local.get 10
          local.get 11
          i32.le_s
          br_if 2 (;@1;)
          global.get 0
          i32.const -64
          i32.add
          local.tee 6
          global.set 0
          local.get 3
          i32.const -1
          i32.store offset=1172
          local.get 6
          i32.const 0
          i32.store offset=60
          local.get 6
          i64.const -4294967296
          i64.store offset=52 align=4
          local.get 6
          i64.const 1
          i64.store offset=44 align=4
          local.get 3
          local.get 2
          local.get 6
          i32.const 44
          i32.add
          local.get 2
          select
          local.tee 5
          i32.load offset=16
          local.tee 4
          i32.const -1
          local.get 4
          select
          i32.store offset=1176
          block  ;; label = @4
            local.get 5
            i32.load offset=4
            local.tee 7
            if  ;; label = @5
              i32.const 6
              local.set 9
              local.get 7
              i32.load offset=8
              local.tee 8
              i64.extend_i32_s
              local.get 7
              i32.load
              local.tee 4
              i64.extend_i32_s
              i64.sub
              local.tee 13
              i64.const 0
              i64.le_s
              br_if 1 (;@4;)
              local.get 7
              i32.load offset=12
              local.tee 10
              i64.extend_i32_s
              local.get 7
              i32.load offset=4
              local.tee 7
              i64.extend_i32_s
              i64.sub
              local.tee 12
              i64.const 0
              i64.le_s
              br_if 1 (;@4;)
              local.get 12
              local.get 13
              i64.or
              i64.const 2147483647
              i64.gt_u
              br_if 1 (;@4;)
              local.get 7
              br_if 1 (;@4;)
              local.get 8
              local.get 1
              i64.load offset=12 align=4
              local.tee 14
              i32.wrap_i64
              i32.gt_s
              br_if 1 (;@4;)
              local.get 4
              local.get 7
              i32.or
              i32.const 0
              i32.lt_s
              br_if 1 (;@4;)
              local.get 14
              i64.const 32
              i64.shr_s
              local.tee 13
              i64.const 0
              i64.le_s
              br_if 1 (;@4;)
              local.get 14
              i64.extend32_s
              local.tee 12
              i64.const 0
              i64.le_s
              br_if 1 (;@4;)
              local.get 12
              local.get 13
              i64.or
              i64.const 2147483647
              i64.gt_u
              br_if 1 (;@4;)
              local.get 10
              local.get 14
              i64.const 32
              i64.shr_u
              i32.wrap_i64
              local.tee 4
              i32.gt_s
              br_if 1 (;@4;)
              local.get 4
              local.get 10
              i32.ne
              br_if 1 (;@4;)
            end
            local.get 5
            i32.load offset=8
            if  ;; label = @5
              i32.const 9
              local.set 9
              br 1 (;@4;)
            end
            local.get 6
            i32.const 0
            i32.store offset=32
            local.get 3
            local.get 1
            i32.const 0
            i32.const 0
            local.get 5
            local.get 6
            i32.const 16
            i32.add
            local.tee 4
            call $fn_3010
            local.set 9
            block  ;; label = @5
              local.get 4
              local.get 6
              i32.load offset=32
              local.tee 8
              i32.eq
              if (result i32)  ;; label = @6
                i32.const 16
              else
                local.get 8
                i32.eqz
                br_if 1 (;@5;)
                i32.const 20
              end
              local.set 4
              local.get 8
              local.get 8
              i32.load
              local.get 4
              i32.add
              i32.load
              call_indirect (type 0)
            end
            local.get 9
            br_if 0 (;@4;)
            local.get 6
            local.get 1
            i64.load offset=12 align=4
            local.tee 12
            i64.store offset=8
            block  ;; label = @5
              local.get 3
              i32.load offset=4
              local.get 12
              i32.wrap_i64
              i32.eq
              if  ;; label = @6
                local.get 3
                i32.load offset=8
                local.get 12
                i64.const 32
                i64.shr_u
                i32.wrap_i64
                i32.eq
                br_if 1 (;@5;)
              end
              local.get 3
              local.get 6
              i32.const 8
              i32.add
              local.get 3
              i32.load
              i32.load offset=24
              call_indirect (type 3)
              br_if 0 (;@5;)
              i32.const 4
              local.set 9
              br 1 (;@4;)
            end
            local.get 3
            local.get 1
            local.get 5
            local.get 3
            i32.load
            i32.load offset=88
            call_indirect (type 5)
            local.tee 9
            br_if 0 (;@4;)
            i32.const 0
            local.set 9
            local.get 3
            i32.const 0
            i32.store offset=1172
            local.get 3
            i32.const 160
            i32.add
            local.get 1
            call $fn_360
            local.get 3
            local.get 1
            i64.load offset=12 align=4
            i64.store offset=172 align=4
            local.get 3
            local.get 5
            v128.load align=4
            v128.store offset=180 align=4
            local.get 3
            local.get 5
            i32.load offset=16
            i32.store offset=196
          end
          local.get 6
          i32.const -64
          i32.sub
          global.set 0
          local.get 9
          local.tee 5
          if  ;; label = @4
            local.get 11
            i32.const 1
            i32.add
            local.tee 11
            local.get 0
            i32.load offset=1184
            local.tee 3
            i32.load offset=4
            local.tee 10
            i32.ge_s
            br_if 2 (;@2;)
            br 1 (;@3;)
          end
        end
        local.get 0
        local.get 3
        i32.store offset=1188
        i32.const 0
        local.set 5
      end
      local.get 5
      return
    end
    unreachable)
  ;; Function 7184
  ;; Public source: SkIcoCodec::onGetPixels(SkImageInfo const&, void*, unsigned long, SkCodec::Options const&, int*) | src/codec/SkIcoCodec.cpp | match: exact
  ;; Initial table slot: 5965
  (func $fn_7184 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64)
    i32.const 9
    local.set 8
    block  ;; label = @1
      block  ;; label = @2
        local.get 4
        i32.load offset=4
        br_if 0 (;@2;)
        i32.const 4
        local.set 8
        local.get 0
        i32.load offset=1184
        local.tee 7
        i32.load offset=4
        local.tee 9
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 1
          i64.load offset=12 align=4
          local.tee 13
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          local.set 10
          local.get 7
          i32.load
          local.set 11
          local.get 13
          i32.wrap_i64
          local.set 12
          loop  ;; label = @4
            block  ;; label = @5
              local.get 12
              local.get 11
              local.get 6
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.tee 7
              i32.load offset=4
              i32.eq
              if  ;; label = @6
                local.get 7
                i32.load offset=8
                local.get 10
                i32.eq
                br_if 1 (;@5;)
              end
              local.get 6
              i32.const 1
              i32.add
              local.tee 6
              local.get 9
              i32.ne
              br_if 1 (;@4;)
              br 3 (;@2;)
            end
          end
          local.get 6
          i32.const 0
          i32.lt_s
          br_if 1 (;@2;)
          local.get 6
          local.get 9
          i32.ge_s
          br_if 2 (;@1;)
          local.get 7
          local.get 1
          local.get 2
          local.get 3
          local.get 4
          call $fn_3009
          local.tee 8
          i32.const 1
          i32.gt_u
          if  ;; label = @4
            local.get 6
            i32.const 1
            i32.add
            local.tee 6
            local.get 0
            i32.load offset=1184
            local.tee 7
            i32.load offset=4
            local.tee 9
            i32.ge_s
            br_if 2 (;@2;)
            br 1 (;@3;)
          end
        end
        local.get 5
        local.get 1
        i32.load offset=16
        i32.store
      end
      local.get 8
      return
    end
    unreachable)
  ;; Function 7185
  ;; Public source: SkIcoCodec::onDimensionsSupported(SkISize const&) | src/codec/SkIcoCodec.cpp | match: exact
  ;; Initial table slot: 5963
  (func $fn_7185 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=1184
    local.tee 0
    i32.load offset=4
    local.tee 2
    i32.const 0
    i32.le_s
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    i32.load
    local.set 0
    local.get 1
    i32.load offset=4
    local.set 3
    local.get 1
    i32.load
    local.set 4
    i32.const 0
    local.set 1
    block  ;; label = @1
      loop  ;; label = @2
        local.get 4
        local.get 0
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 5
        i32.load offset=4
        i32.eq
        if  ;; label = @3
          local.get 5
          i32.load offset=8
          local.get 3
          i32.eq
          br_if 2 (;@1;)
        end
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
      i32.const -1
      local.set 1
    end
    local.get 1
    i32.const 0
    i32.ge_s)
  ;; Function 7186
  ;; Public source: SkIcoCodec::onGetScaledDimensions(float) const | src/codec/SkIcoCodec.cpp | match: exact
  ;; Initial table slot: 5962
  (func $fn_7186 (type 34) (param i32 i32 f32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32)
    block  ;; label = @1
      local.get 1
      i32.load offset=1184
      local.tee 7
      i32.load offset=4
      local.tee 5
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 5
      i32.const 1
      i32.and
      local.get 1
      i32.load offset=8
      local.tee 3
      local.get 1
      i32.load offset=4
      local.tee 1
      i32.mul
      f32.convert_i32_s
      local.get 2
      local.get 1
      f32.convert_i32_s
      f32.mul
      local.get 3
      f32.convert_i32_s
      f32.mul
      local.tee 14
      f32.sub
      f32.const 0x1p+0 (;=1;)
      f32.add
      local.set 2
      local.get 7
      i32.load
      local.set 6
      block  ;; label = @2
        local.get 5
        i32.const 1
        i32.eq
        if  ;; label = @3
          i32.const 0
          local.set 1
          i32.const -1
          local.set 3
          br 1 (;@2;)
        end
        local.get 5
        i32.const 2147483646
        i32.and
        local.set 10
        i32.const 0
        local.set 1
        i32.const -1
        local.set 3
        loop  ;; label = @3
          local.get 6
          local.get 1
          i32.const 1
          i32.or
          local.tee 11
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 4
          i32.load offset=8
          local.get 4
          i32.load offset=4
          i32.mul
          f32.convert_i32_s
          local.get 14
          f32.sub
          local.tee 13
          f32.neg
          local.get 13
          local.get 13
          f32.const 0x0p+0 (;=0;)
          f32.lt
          select
          local.tee 15
          local.get 6
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 4
          i32.load offset=8
          local.get 4
          i32.load offset=4
          i32.mul
          f32.convert_i32_s
          local.get 14
          f32.sub
          local.tee 13
          f32.neg
          local.get 13
          local.get 13
          f32.const 0x0p+0 (;=0;)
          f32.lt
          select
          local.tee 13
          local.get 2
          local.get 2
          local.get 13
          f32.gt
          local.tee 4
          select
          local.tee 2
          local.get 2
          local.get 15
          f32.gt
          local.tee 12
          select
          local.set 2
          local.get 11
          local.get 1
          local.get 3
          local.get 4
          select
          local.get 12
          select
          local.set 3
          local.get 1
          i32.const 2
          i32.add
          local.set 1
          local.get 8
          i32.const 2
          i32.add
          local.tee 8
          local.get 10
          i32.ne
          br_if 0 (;@3;)
        end
      end
      if  ;; label = @2
        local.get 1
        local.get 3
        local.get 2
        local.get 6
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 1
        i32.load offset=8
        local.get 1
        i32.load offset=4
        i32.mul
        f32.convert_i32_s
        local.get 14
        f32.sub
        local.tee 2
        f32.neg
        local.get 2
        local.get 2
        f32.const 0x0p+0 (;=0;)
        f32.lt
        select
        f32.gt
        select
        local.set 3
      end
      local.get 3
      local.get 5
      i32.ge_u
      br_if 0 (;@1;)
      local.get 0
      local.get 7
      i32.load
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.load
      local.tee 1
      i32.load offset=4
      i32.store
      local.get 0
      local.get 1
      i32.load offset=8
      i32.store offset=4
      return
    end
    unreachable)
  ;; Function 7187
  ;; Public source: SkBmpCodec::onGetScanlineOrder() const | src/codec/SkBmpBaseCodec.cpp (shared by several files) | match: exact
  ;; Initial table slot: 5901
  (func $fn_7187 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=1184)
  ;; Function 7188
  ;; Public source: portable::css_oklab_gamut_map_to_linear_srgb(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 395
  (func $fn_7188 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 4
    local.get 4
    f32x4.mul
    f32x4.mul
    local.tee 4
    v128.const i32x4 0x3e6c8362 0x3e6c8362 0x3e6c8362 0x3e6c8362
    f32x4.mul
    local.get 4
    v128.const i32x4 0x408274ab 0x408274ab 0x408274ab 0x408274ab
    f32x4.mul
    local.get 4
    v128.const i32x4 0xc053b18c 0xc053b18c 0xc053b18c 0xc053b18c
    f32x4.mul
    f32x4.add
    f32x4.add
    local.get 4
    v128.const i32x4 0x40270644 0x40270644 0x40270644 0x40270644
    f32x4.mul
    local.get 4
    v128.const i32x4 0xbfa25c2d 0xbfa25c2d 0xbfa25c2d 0xbfa25c2d
    f32x4.mul
    f32x4.add
    local.get 4
    v128.const i32x4 0xbeaec16a 0xbeaec16a 0xbeaec16a 0xbeaec16a
    f32x4.mul
    f32x4.add
    local.get 4
    v128.const i32x4 0x3fda931e 0x3fda931e 0x3fda931e 0x3fda931e
    f32x4.mul
    local.get 4
    v128.const i32x4 0xbb897f53 0xbb897f53 0xbb897f53 0xbb897f53
    f32x4.mul
    local.get 4
    v128.const i32x4 0xbf34133e 0xbf34133e 0xbf34133e 0xbf34133e
    f32x4.mul
    f32x4.add
    f32x4.add
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7189
  ;; Public source: SkBmpCodec::~SkBmpCodec() | src/codec/SkBmpCodec.cpp | match: exact
  ;; Initial table slot: 5958
  (func $fn_7189 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=1192
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=1192
    local.get 0
    i32.const 1830244
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free
    end
    local.get 0
    call $fn_774)
  ;; Function 7190
  ;; Public source: SkBmpDecoder::Decode(std::__2::unique_ptr<SkStream, std::__2::default_delete<SkStream>>, SkCodec::Result*, void*) | src/codec/SkBmpCodec.cpp | match: exact
  ;; Initial table slot: 5997
  (func $fn_7190 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 2
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        i32.const 6
        i32.store
        br 1 (;@1;)
      end
      local.get 3
      i32.const 0
      i32.store offset=12
      local.get 0
      i32.const 0
      local.get 3
      i32.const 12
      i32.add
      call $fn_3012
      local.set 4
      local.get 1
      if  ;; label = @2
        local.get 1
        local.get 4
        i32.store
      end
      local.get 3
      i32.load offset=12
      local.set 2
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          if  ;; label = @4
            local.get 2
            i32.eqz
            br_if 1 (;@3;)
            local.get 2
            local.get 2
            i32.load
            i32.load offset=4
            call_indirect (type 0)
            br 2 (;@2;)
          end
          local.get 2
          br_if 2 (;@1;)
        end
        local.get 0
        local.get 0
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      i32.const 0
      local.set 2
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 7191
  ;; Initial table slot: 5998
  (func $fn_7191 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 1
    i32.const 2
    i32.ge_u
    if (result i32)  ;; label = @1
      local.get 0
      i32.load16_u align=1
      i32.const 19778
      i32.eq
    else
      i32.const 0
    end)
  ;; Function 7192
  ;; Public source: SkBmpCodec::onSkipScanlines(int) | src/codec/SkBmpCodec.cpp | match: exact
  ;; Initial table slot: 5903
  (func $fn_7192 (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 0
    i32.load
    i32.load offset=132
    call_indirect (type 3))
  ;; Function 7193
  ;; Public source: SkBmpCodec::skipRows(int) | src/codec/SkBmpCodec.cpp | match: exact
  ;; Initial table slot: 5906
  (func $fn_7193 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=148
    local.tee 2
    i32.const 0
    local.get 0
    i32.load offset=1188
    local.get 1
    i32.mul
    local.tee 0
    local.get 2
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    local.get 0
    i32.eq)
  ;; Function 7194
  ;; Public source: SkBmpCodec::onGetScanlines(void*, int, unsigned long) | src/codec/SkBmpCodec.cpp | match: likely
  ;; Initial table slot: 5904
  (func $fn_7194 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    i64.load32_u offset=172
    local.set 7
    local.get 5
    i32.const 12
    i32.add
    local.set 4
    local.get 0
    i32.load offset=160
    local.tee 6
    if  ;; label = @1
      local.get 6
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 4
    local.get 6
    i32.store
    local.get 4
    local.get 0
    i64.load offset=164 align=4
    i64.store offset=4 align=4
    local.get 4
    local.get 7
    local.get 2
    i64.extend_i32_u
    i64.const 32
    i64.shl
    i64.or
    i64.store offset=12 align=4
    local.get 0
    local.get 4
    local.get 1
    local.get 3
    local.get 0
    i32.const 180
    i32.add
    local.get 0
    i32.load
    i32.load offset=128
    call_indirect (type 10)
    local.get 4
    call $fn_211
    drop
    local.get 5
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 7195
  ;; Public source: SkBmpCodec::prepareToDecode(SkImageInfo const&, SkCodec::Options const&) | src/codec/SkBmpCodec.cpp | match: exact
  ;; Initial table slot: 5902
  (func $fn_7195 (type 5) (param i32 i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 0
    i32.load
    i32.load offset=124
    call_indirect (type 5))
  ;; Function 7196
  ;; Public source: SkBmpCodec::onRewind() | src/codec/SkBmpCodec.cpp | match: exact
  ;; Initial table slot: 5900
  (func $fn_7196 (type 1) (param i32) (result i32)
    (local i32)
    block (result i32)  ;; label = @1
      local.get 0
      i32.load offset=148
      local.tee 1
      if  ;; label = @2
        i32.const 0
        local.get 1
        local.get 1
        i32.load
        i32.load offset=20
        call_indirect (type 1)
        i32.eqz
        br_if 1 (;@1;)
        drop
      end
      i32.const 1
    end
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=148
      local.get 0
      local.get 0
      i32.load
      i32.load offset=120
      call_indirect (type 1)
      i32.const 0
      call $fn_3012
    else
      i32.const 1
    end
    i32.eqz)
  ;; Function 7197
  ;; Public source: portable::css_oklab_to_linear_srgb(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 394
  (func $fn_7197 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    v128.const i32x4 0xbdb7437b 0xbdb7437b 0xbdb7437b 0xbdb7437b
    f32x4.mul
    f32x4.add
    local.get 6
    v128.const i32x4 0xbfa54f66 0xbfa54f66 0xbfa54f66 0xbfa54f66
    f32x4.mul
    f32x4.add
    local.tee 12
    local.get 12
    local.get 12
    f32x4.mul
    f32x4.mul
    local.tee 12
    v128.const i32x4 0x3e6c8362 0x3e6c8362 0x3e6c8362 0x3e6c8362
    f32x4.mul
    local.get 4
    local.get 5
    v128.const i32x4 0x3ecaecc9 0x3ecaecc9 0x3ecaecc9 0x3ecaecc9
    f32x4.mul
    f32x4.add
    local.get 6
    v128.const i32x4 0x3e5cfba9 0x3e5cfba9 0x3e5cfba9 0x3e5cfba9
    f32x4.mul
    f32x4.add
    local.tee 13
    local.get 13
    local.get 13
    f32x4.mul
    f32x4.mul
    local.tee 13
    v128.const i32x4 0x408274ab 0x408274ab 0x408274ab 0x408274ab
    f32x4.mul
    local.get 4
    local.get 5
    v128.const i32x4 0xbdd8308c 0xbdd8308c 0xbdd8308c 0xbdd8308c
    f32x4.mul
    f32x4.add
    local.get 6
    v128.const i32x4 0xbd82c5fa 0xbd82c5fa 0xbd82c5fa 0xbd82c5fa
    f32x4.mul
    f32x4.add
    local.tee 4
    local.get 4
    local.get 4
    f32x4.mul
    f32x4.mul
    local.tee 4
    v128.const i32x4 0xc053b18c 0xc053b18c 0xc053b18c 0xc053b18c
    f32x4.mul
    f32x4.add
    f32x4.add
    local.get 4
    v128.const i32x4 0x40270644 0x40270644 0x40270644 0x40270644
    f32x4.mul
    local.get 13
    v128.const i32x4 0xbfa25c2d 0xbfa25c2d 0xbfa25c2d 0xbfa25c2d
    f32x4.mul
    f32x4.add
    local.get 12
    v128.const i32x4 0xbeaec16a 0xbeaec16a 0xbeaec16a 0xbeaec16a
    f32x4.mul
    f32x4.add
    local.get 12
    v128.const i32x4 0x3fda931e 0x3fda931e 0x3fda931e 0x3fda931e
    f32x4.mul
    local.get 13
    v128.const i32x4 0xbb897f53 0xbb897f53 0xbb897f53 0xbb897f53
    f32x4.mul
    local.get 4
    v128.const i32x4 0xbf34133e 0xbf34133e 0xbf34133e 0xbf34133e
    f32x4.mul
    f32x4.add
    f32x4.add
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7198
  ;; Public source: SkBmpRLESampler::onSetSampleX(int) | src/codec/SkBmpRLECodec.cpp | match: exact
  ;; Initial table slot: 5957
  (func $fn_7198 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load offset=8
    local.tee 0
    local.get 1
    i32.store offset=5316
    local.get 0
    i32.load offset=4
    local.tee 0
    local.get 1
    i32.lt_s
    if  ;; label = @1
      i32.const 1
      return
    end
    local.get 1
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    local.get 1
    i32.div_s)
  ;; Function 7199
  ;; Public source: SkBmpRLESampler::fillWidth() const | src/codec/SkBmpRLECodec.cpp | match: exact
  ;; Initial table slot: 5955
  (func $fn_7199 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=8
    local.tee 1
    i32.load offset=5316
    local.tee 0
    local.get 1
    i32.load offset=4
    local.tee 1
    i32.gt_s
    if  ;; label = @1
      i32.const 1
      return
    end
    local.get 0
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 1
    local.get 0
    i32.div_s)
